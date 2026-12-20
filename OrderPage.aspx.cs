using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace ECommerce
{
    public partial class OrderPage : System.Web.UI.Page
    {
        DbConnection db = new DbConnection();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int userid = Convert.ToInt32(Session["userid"]);
                int billid = Convert.ToInt32(Session["billid"]);

                string s = "SELECT product_table.pro_name, " +
                           "order_table.quantity, order_table.subtotal " +
                           "FROM order_table " +
                           "INNER JOIN product_table ON order_table.pro_id = product_table.pro_id " +
                           "WHERE order_table.user_id = " + userid +
                           "AND order_table.bill_id="+billid+" AND order_table.order_status = 'pending'";

                DataSet ds = db.fn_adapter(s);

                GridView1.DataSource = ds;
                GridView1.DataBind();

                string total = "SELECT ISNULL(SUM(subtotal), 0) " +
                               "FROM order_table WHERE user_id = " + userid +
                               " AND bill_id="+billid+" AND order_status = 'pending'";

                string amount = db.fn_scalar(total);

                Label1.Text = "Grand Total: ₹" + amount;
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            int userid = Convert.ToInt32(Session["userid"]);

            string checkaccount = "select count(*) from accountdetails_table where user_id=" + userid;

            int accountcount = Convert.ToInt32(db.fn_scalar(checkaccount));

            if (accountcount == 0)
            {
                Response.Redirect("AddAccountDetails.aspx");
            }
            else
            {

                Response.Redirect("UserAccountDetails.aspx");
            }

        }
    }
}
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
    public partial class OrderSuccess : System.Web.UI.Page
    {

        DbConnection db = new DbConnection();

        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                int userid = Convert.ToInt32(Session["userid"]);
                int billid = Convert.ToInt32(Session["billid"]);

                string s1 = "select user_name from user_table where user_id=" + userid;
                Label8.Text = db.fn_scalar(s1);

                string s2 = "select order_id from order_table where user_id=" + userid + " and bill_id=" + billid + " and order_status='paid' order by order_id";

                SqlDataReader dr = db.fn_reader(s2);

                string orderids = "";

                while (dr.Read())
                {
                    orderids = orderids + dr["order_id"].ToString() + ", ";
                }

                dr.Close();

                Label9.Text = orderids.TrimEnd(',', ' ');

                string s3 = "select bill_id from bill_table where user_id=" + userid + " and bill_id=" + billid;
                Label10.Text = db.fn_scalar(s3);

                string s4 = "select total_amount from bill_table where user_id=" + userid + " and bill_id=" + billid;
                Label11.Text = db.fn_scalar(s4);

                string s5 = "select top 1 order_status from order_table where user_id=" + userid + " and bill_id=" + billid;
                Label12.Text = db.fn_scalar(s5);
            }
        }

        

        protected void Button2_Click(object sender, EventArgs e)
        {
            Response.Redirect("MyOrders.aspx");
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("userhomepage.aspx");
        }
    }
}
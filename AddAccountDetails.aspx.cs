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
    public partial class AddAccountDetails : System.Web.UI.Page
    {
        DbConnection db = new DbConnection();

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            int userid = Convert.ToInt32(Session["userid"]);

            string ins = "insert into accountdetails_table(user_id,acc_no,ifsc_code,balance)" + " values(" + userid + ",'" + TextBox1.Text + "','" + TextBox2.Text + "'," + TextBox3.Text + ")";

            int i = db.fn_nonquery(ins);

            if (i == 1)
            {
                Label5.Text = "Account Details Added Successfully";
            }
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            Response.Redirect("UserAccountDetails.aspx");
        }
    }
}
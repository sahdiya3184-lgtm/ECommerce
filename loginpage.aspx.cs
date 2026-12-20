using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ECommerce
{
    public partial class login2 : System.Web.UI.Page
    {
        DbConnection db = new DbConnection();

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string log = "select count(reg_id) from login_table where username='" + TextBox1.Text + "' and password='" + TextBox2.Text + "'";
            string logid = db.fn_scalar(log);
            int cid = Convert.ToInt32(logid);
            if (cid == 1)
            {
                string str1 = "select reg_id from login_table where username='" + TextBox1.Text + "' and password='" + TextBox2.Text + "'";
                string regid = db.fn_scalar(str1);
                Session["userid"] = regid;

                string str2 = "select log_type from login_table where username='" + TextBox1.Text + "' and password='" + TextBox2.Text + "'";
                string logtype = db.fn_scalar(str2);
                if (logtype == "admin")
                {
                    Response.Redirect("adminhomepage.aspx");
                }
                else if (logtype == "user")
                {
                    Response.Redirect("userhomepage.aspx");
                }
            }
            else
            {
                Label3.Text = "Invalid";
            }
        }
    }
    
}
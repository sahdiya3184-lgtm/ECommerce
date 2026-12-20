using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ECommerce
{
    public partial class user2 : System.Web.UI.Page
    {
        DbConnection db = new DbConnection();

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string sel = "select max(reg_id) from login_table";
            string maxid = db.fn_scalar(sel);
            int reg_id = 0;
            if (maxid == "")
            {
                reg_id = 1;
            }
            else
            {
                int newregid = Convert.ToInt32(maxid);
                reg_id = newregid + 1;
            }

            string ins = "insert into user_table values(" + reg_id + ",'" + TextBox1.Text + "','" + TextBox2.Text + "','" + TextBox3.Text + "','" + TextBox4.Text + "')";
            int i = db.fn_nonquery(ins);
            if (i == 1)
            {
                string inse = "insert into login_table values(" + reg_id + ",'" + TextBox5.Text + "','" + TextBox6.Text + "','user','active')";
                int j = db.fn_nonquery(inse);
                if (j == 1)
                {
                    Label7.Text = "Registrated Successfully";
                }
                else
                {
                    Label7.Text = "Invalid Entry";
                }
            }
        }
    }
}
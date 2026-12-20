using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ECommerce
{
    public partial class categorywith2 : System.Web.UI.Page
    {
        DbConnection db = new DbConnection();

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        

        protected void Button1_Click1(object sender, EventArgs e)
        {
            string ph = "~/Pictures/" + FileUpload1.FileName;
            FileUpload1.SaveAs(MapPath(ph));
            Image1.ImageUrl = ph;


            string ins = "insert into category_table values('" + TextBox1.Text + "','" + TextBox2.Text + "','" + ph + "')";
            int i = db.fn_nonquery(ins);
            if (i == 1)
            {

                Label4.Text = "Category added Successfully";
            }
            else
            {
                Label4.Text = "failed";
            }
        }
    }
}
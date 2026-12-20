using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace ECommerce
{
    public partial class productwith2 : System.Web.UI.Page
    {
        DbConnection db = new DbConnection();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string q = "select cate_id, cate_name from category_table";
                DataTable dt = db.fn_DataTable(q);

                DropDownList1.DataSource = dt;
                DropDownList1.DataTextField = "cate_name";
                DropDownList1.DataValueField = "cate_id";
                DropDownList1.DataBind();
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            int cate_id = Convert.ToInt32(DropDownList1.SelectedValue);

            

            string ph = "~/Pictures/" + FileUpload1.FileName;
            FileUpload1.SaveAs(MapPath(ph));
            Image1.ImageUrl = ph;

            string ins = "insert into product_table " + "(cate_id, pro_name, pro_desc, pro_price, stock, pro_image) " + 
                "values('" + cate_id + "','" + TextBox1.Text + "','" + TextBox2.Text + "','" + TextBox3.Text + "','"+ TextBox4.Text + "','" + ph + "')";

            int i = db.fn_nonquery(ins);

            if (i == 1)
            {

                Label7.Text = "Product added Successfully";
            }
            else
            {
                Label7.Text = "failed";
            }
        }
    }
    
}
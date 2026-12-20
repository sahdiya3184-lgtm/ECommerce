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
    public partial class viewproduct : System.Web.UI.Page
    {
        DbConnection db = new DbConnection();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
               
                binddata();

            }
        }

        public void binddata()
        {
            string s = "select cate_id,cate_name from category_table";
            DataSet da = db.fn_adapter(s);
            DropDownList1.DataTextField = "cate_name";
            DropDownList1.DataValueField = "cate_id";
            DropDownList1.DataSource = da;
            DropDownList1.DataBind();
            DropDownList1.Items.Insert(0, "--SELECT--");

            

        }

        public void bindproduct()
        {
            int cateid = Convert.ToInt32(DropDownList1.SelectedValue);
            string s = "select * from product_table where cate_id=" + cateid + "";
            DataSet ds = db.fn_adapter(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        {

            bindproduct();
            
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            string del = "delete from product_table where pro_id=" + getid + "";
            int delid = db.fn_nonquery(del);
            bindproduct();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            bindproduct();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            bindproduct();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            TextBox txtname = (TextBox)GridView1.Rows[i].Cells[2].Controls[0];
            TextBox txtdesc = (TextBox)GridView1.Rows[i].Cells[3].Controls[0];
            
            TextBox txtprice = (TextBox)GridView1.Rows[i].Cells[4].Controls[0];
            TextBox txtstock = (TextBox)GridView1.Rows[i].Cells[5].Controls[0];

            FileUpload fu = (FileUpload)GridView1.Rows[i].FindControl("FileUpload1");
            string photo = GridView1.DataKeys[i].Values["pro_image"].ToString();
            if (fu.HasFile)
            {
                string filename = fu.FileName;
                fu.SaveAs(MapPath("~/Pictures/" + filename));
                photo = "~/Pictures/" + filename;
            }

            string up = "update product_table set pro_name='" + txtname.Text + "',pro_desc='" + txtdesc.Text + "' ,pro_price=" + txtprice.Text + ",stock=" + txtstock.Text + ",pro_image='" + photo + "'where pro_id=" + getid + "";
            int logid = db.fn_nonquery(up);
            bindproduct();
        }
    }
}
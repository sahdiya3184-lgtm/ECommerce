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
    public partial class viewcategory : System.Web.UI.Page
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
            string data = "select * from category_table";

            DataSet ds = db.fn_adapter(data);

            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            string del = "delete from category_table where cate_id=" + getid + "";
            int delid = db.fn_nonquery(del);
            binddata();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            binddata();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            binddata();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            TextBox txtname = (TextBox)GridView1.Rows[i].Cells[2].Controls[0];
            TextBox txtdesc = (TextBox)GridView1.Rows[i].Cells[3].Controls[0];

            FileUpload fu = (FileUpload)GridView1.Rows[i].FindControl("FileUpload1");
            string photo = GridView1.DataKeys[i].Values["cate_image"].ToString();
            if (fu.HasFile)
            {
                string filename = fu.FileName;
                fu.SaveAs(MapPath("~/Pictures/" + filename));
                photo = "~/Pictures/" + filename;
            }

            string up = "update category_table set cate_name='" + txtname.Text + "',cate_desc='" + txtdesc.Text + "',cate_image='" + photo + "' where cate_id=" + getid+"";
            int logid = db.fn_nonquery(up);
            GridView1.EditIndex = -1;
            binddata();
        }
    }
}

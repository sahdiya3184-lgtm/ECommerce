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
    public partial class userhomeMP : System.Web.UI.Page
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
                string s = "select cate_id,cate_name,cate_image from category_table";
                DataSet ds = db.fn_adapter(s);
                DataList1.DataSource = ds;
                DataList1.DataBind();
            }

        protected void ImageButton1_Command(object sender, CommandEventArgs e)
        {
            int cateid = Convert.ToInt32(e.CommandArgument);
            Session["cateid"] = cateid;
            Response.Redirect("viewproductMP.aspx");

        }

        
    }
}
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
    public partial class viewproductMP : System.Web.UI.Page
    {
        DbConnection db = new DbConnection();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                
                    int cateid = Convert.ToInt32(Session["cateid"]);
                    string s = "select * from product_table where cate_id=" + cateid + "";
                    DataSet ds = db.fn_adapter(s);
                    DataList1.DataSource = ds;
                    DataList1.DataBind();               
            }
                
            
        }

        protected void ImageButton1_Command(object sender, CommandEventArgs e)
        {
            int proid = Convert.ToInt32(e.CommandArgument);
            Session["pro_id"] = proid;
            Response.Redirect("productdetails.aspx");
        }
    }
}

        
    

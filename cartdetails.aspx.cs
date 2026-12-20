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
    public partial class cartdetails : System.Web.UI.Page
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
            string data = "SELECT cart_table.*, product_table.pro_image, product_table.pro_name " +
            "FROM cart_table " +
            "INNER JOIN product_table ON cart_table.pro_id = product_table.pro_id " +
            "WHERE cart_table.user_id = " + Session["userid"]+" AND cart_table.cart_status=1";
            DataSet ds = db.fn_adapter(data);

            GridView1.DataSource = ds;
            GridView1.DataBind();

            string totalquery="select sum(subtotal) from cart_table where user_id ="+Convert.ToInt32(Session["userid"]) + " and cart_status=1";
            string total = db.fn_scalar(totalquery);
            LabelTotal.Text = "Grand Total:₹" + total;
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            string del = "delete from cart_table where cart_id=" + getid + "";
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
            
            TextBox qty = (TextBox)GridView1.Rows[i].Cells[1].Controls[0];
            int quantityy = Convert.ToInt32(qty.Text);

            string up = "update cart_table set quantity="+quantityy+",subtotal=price*"+quantityy+" where cart_id=" + getid ;
            int logid = db.fn_nonquery(up);
            GridView1.EditIndex = -1;
            binddata();

        }      

        protected void ButtonConfirm_Click(object sender, EventArgs e)
        {
            int userid = Convert.ToInt32(Session["userid"]);

            string total = "select sum(subtotal) from cart_table where user_id=" + userid + " and cart_status=1";
            string billtotal = db.fn_scalar(total);

            string bill = "insert into bill_table (user_id, bill_data, total_amount) " + " values ("+userid + ", GETDATE(), " + billtotal + ")";
            db.fn_nonquery(bill);

            string getbill = "select max(bill_id) from bill_table where user_id=" + userid;
            int billid = Convert.ToInt32(db.fn_scalar(getbill));
            Session["billid"] = billid;

            string s = "select cart_id from cart_table where user_id=" + userid + " and cart_status=1";

            SqlDataReader dr = db.fn_reader(s);

            List<int> prolist = new List<int>();

            while (dr.Read())
            {
                prolist.Add(Convert.ToInt32(dr["cart_id"]));
            }
            dr.Close();
            
            foreach(int pid in prolist)
            {
                string s1 = "select pro_id,quantity,subtotal from cart_table where cart_id=" + pid + " and user_id=" + userid + " " +
                    "and cart_status=1";
                
                int productid = 0;
                int qty = 0;
                int price = 0;

                SqlDataReader dr1 = db.fn_reader(s1);
                while (dr1.Read())
                {
                    productid = Convert.ToInt32(dr1["pro_id"]);
                    qty = Convert.ToInt32(dr1["quantity"]);
                    price = Convert.ToInt32(dr1["subtotal"]);
                }
                dr1.Close();

                string ins="insert into order_table(bill_id,pro_id,user_id,order_status,system_date,quantity,subtotal) " +
                    "values("+billid+","+productid+","+userid+",'pending',GETDATE()," + qty + "," + price + ")";
                db.fn_nonquery(ins);

                string up = "update cart_table set cart_status=0 where cart_id="+pid+" and user_id=" + userid;
                db.fn_nonquery(up);
            }

            Response.Redirect("OrderPage.aspx");
        }
    }
}
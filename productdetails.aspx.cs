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
    public partial class productdetails : System.Web.UI.Page
    {
        DbConnection db = new DbConnection();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string id = Session["pro_id"].ToString();

                string s = "select * from product_table where pro_id=" + id;
                SqlDataReader dr = db.fn_reader(s);

                while (dr.Read())
                {
                    Image1.ImageUrl = dr["pro_image"].ToString();
                    Label1.Text = dr["pro_name"].ToString();
                    Label2.Text = dr["pro_desc"].ToString();
                    Label3.Text = dr["pro_price"].ToString();

                    int stock = Convert.ToInt32(dr["stock"]);
                    DropDownList3.Items.Clear();

                    for (int i = 1; i <= stock; i++)
                    {
                        DropDownList3.Items.Add(i.ToString());
                    }

                    if (stock == 0)
                    {
                        DropDownList3.Items.Add("Out of Stock");
                        Button1.Enabled = false;
                    }
                    else
                    {
                        Button1.Enabled = true;
                    }


                    int cateid = Convert.ToInt32(dr["cate_id"]);

                    DropDownList1.Items.Clear();

                    if (cateid == 5 || cateid == 6 || cateid == 7 || cateid == 9)
                    {

                        DropDownList1.Items.Add("Select Size");
                        DropDownList1.Items.Add("S");
                        DropDownList1.Items.Add("M");
                        DropDownList1.Items.Add("L");
                        DropDownList1.Items.Add("XL");
                        DropDownList1.Items.Add("XXL");
                    }
                    else if (cateid == 12)
                    {

                        DropDownList1.Items.Add("Select Size");
                        DropDownList1.Items.Add("6");
                        DropDownList1.Items.Add("7");
                        DropDownList1.Items.Add("8");
                        DropDownList1.Items.Add("9");
                        DropDownList1.Items.Add("10");
                    }
                    else
                    {

                        DropDownList1.Items.Add("Size Not Applicable");
                    }
                }
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            int proid = Convert.ToInt32(Session["pro_id"]);
            int userid = Convert.ToInt32(Session["userid"]);
            int quanty = Convert.ToInt32(DropDownList3.SelectedValue);
            string s = "select pro_price from product_table where pro_id=" + proid;
            string pp = db.fn_scalar(s);
            int prices = Convert.ToInt32(pp);
            int total = prices * quanty;
            //string ins = "insert into cart_table values(" + proid + "," + userid + "," + quanty + "," + prices + "," + total + ",'" + 1 + "')";
            string ins = "insert into cart_table (pro_id, user_id, quantity, price, subtotal, cart_status) values(" + proid + "," + userid + "," + quanty + "," + prices + "," + total + ",'1')";
            int i = db.fn_nonquery(ins);
            Response.Redirect("cartdetails.aspx");

        }
    }
}
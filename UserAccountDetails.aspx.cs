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
    public partial class UserAccountDetails : System.Web.UI.Page
    {
        DbConnection db = new DbConnection();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int userid = Convert.ToInt32(Session["userid"]);
                int billid = Convert.ToInt32(Session["billid"]);

                //string s = "select user_table.user_name,accountdetails_table.acc_no,bill_table.total_amount" + "from user_table" + "inner join accountdetails_table on user_table.user_id=accountdetails_table.user_id" + "inner join bill_table on user_table.user_id=bill_table.user_id" + "where user_table.user_id=" + userid + "and bill_table.bill_id=" + billid;

                string s1 = "select user_name from user_table where user_id=" + userid;
                Label5.Text = db.fn_scalar(s1);

                string s2 = "select acc_no from accountdetails_table where user_id=" + userid;
                Label6.Text = db.fn_scalar(s2);

                string s3 = "select total_amount from bill_table where user_id=" + userid + " and bill_id=" + billid;
                Label7.Text = db.fn_scalar(s3);
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            int userid = Convert.ToInt32(Session["userid"]);
            int billid = Convert.ToInt32(Session["billid"]);


            string s = "select total_amount from bill_table where bill_id=" + billid + " and user_id=" + userid;
            int amount = Convert.ToInt32(db.fn_scalar(s));

            string s1 = "select acc_no from accountdetails_table where user_id=" + userid;
            string accno = db.fn_scalar(s1);

            string s2 = "select order_id from order_table where user_id=" + userid + " and order_status='pending' and bill_id=" + billid;
            SqlDataReader dr = db.fn_reader(s2);

            List<int> orderlist = new List<int>();

            while (dr.Read())
            {
                orderlist.Add(Convert.ToInt32(dr["order_id"]));
            }
            dr.Close();

            if (orderlist.Count == 0)
            {
                Label8.Text = "No pending orders found";
                return;
            }

            // Stock validation
            foreach (int oid in orderlist)
            {
                // Retrieve product ID
                string s3 = "select pro_id from order_table where order_id=" + oid+" and user_id = " + userid + " and bill_id=" + billid;
                int pid = Convert.ToInt32(db.fn_scalar(s3));

                // Retrieve total quantity ordered for this product in this bill
                string s4 = "select sum(quantity) from order_table where user_id=" + userid +
                            " and bill_id=" + billid + " and pro_id=" + pid +
                            " and order_status='pending'";

                int qty = Convert.ToInt32(db.fn_scalar(s4));

                // Retrieve available stock
                string s5 = "select stock from product_table where pro_id=" + pid;
                int stock = Convert.ToInt32(db.fn_scalar(s5));

                if (qty > stock)
                {
                    Label8.Text = "Insufficient Stock for Product ID: " + pid;
                    return;
                }
            }

            BankService.ServiceClient ob = new BankService.ServiceClient();
            
                string result = ob.balupdate(accno, amount);

                if (result == "Success")
                {
                    foreach (int oid in orderlist)
                    {
                        string s3 = "select quantity from order_table where user_id=" + userid + " and order_id=" + oid + " and bill_id=" + billid+" and order_status='pending'";
                        int qty = Convert.ToInt32(db.fn_scalar(s3));

                        string s4 = "select pro_id from order_table where order_id=" + oid+" and user_id = " + userid + " and bill_id=" + billid;
                        int pid = Convert.ToInt32(db.fn_scalar(s4));

                        string s5 = "select stock from product_table where pro_id=" + pid;
                        int stock = Convert.ToInt32(db.fn_scalar(s5));

                        int balstock = stock - qty;

                        string up = "update product_table set stock=" + balstock + " where pro_id=" + pid;
                        db.fn_nonquery(up);

                        string up1 = "update order_table set order_status='paid' where user_id=" + userid + " and order_id=" + oid + " and bill_id=" + billid+" and order_status ='pending'";
                        db.fn_nonquery(up1);
                    }
                //Label8.Text = "Payment Successfull";
                Response.Redirect("OrderSuccess.aspx");
                }
                else
                {
                    Label8.Text = "Insufficient Balance";
                }           
            
            ob.Close();
        }
    }

}          
        
    

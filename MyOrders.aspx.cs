using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
//using System.Net;
//using System.Net.Mail;
//using System.Text;


namespace ECommerce
{
    public partial class MyOrders : System.Web.UI.Page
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
            int userid = Convert.ToInt32(Session["userid"]);

            string s = "SELECT order_table.order_id,order_table.user_id,product_table.pro_image,product_table.pro_name,order_table.quantity,order_table.subtotal,order_table.order_status FROM order_table INNER JOIN product_table ON order_table.pro_id = product_table.pro_id " + " WHERE order_table.user_id = " + userid + " " + "AND order_table.order_status = 'paid' " + " ORDER BY order_table.order_id DESC";

            DataSet ds = db.fn_adapter(s);

            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("Feedback.aspx");
            //SendEmail2(
            //    "Customer",
            //    "useremail5372@gmail.com",
            //    "userpasswordforproject",
            //    "Admin",
            //    "adminemail5372@gmail.com",
            //    "Feedback",
            //    "Customer wants to give feedback."
            //    );
            //Response.Write("<script>alert('Feedback sent successfully');</script>");
        }

        //public static void SendEmail2(string Lekshmi, string User,
        //   string userpasswordforproject, string Admin, string adminemail5372,
        //   string subject, string body)
        //{
        //    string to = adminemail5372;
        //    string from = User;

        //    MailMessage message = new MailMessage(from, to);

        //    string mailbody = body;

        //    message.Subject = subject;
        //    message.Body = mailbody;
        //    message.BodyEncoding = Encoding.UTF8;
        //    message.IsBodyHtml = true;

        //    SmtpClient client = new SmtpClient("smtp.gmail.com", 587);

        //    System.Net.NetworkCredential basicCredential1 =
        //        new System.Net.NetworkCredential(User, userpasswordforproject);

        //    client.EnableSsl = true;
        //    client.UseDefaultCredentials = false;
        //    client.Credentials = basicCredential1;

        //    try
        //    {
        //        client.Send(message);
        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //    finally
        //    {
        //        message.Dispose();
        //        client.Dispose();
        //    }
        //}
    }
}

using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Net;
using System.Net.Mail;
using System.Text;


namespace ECommerce
{
    public partial class Feedback : System.Web.UI.Page
    {
        DbConnection db = new DbConnection();


        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (Session["userid"] == null)
            {
                Label1.Text = "Please login first.";
                return;
            }

            int userid = Convert.ToInt32(Session["userid"]);

            string feedback = TextBox1.Text.Trim();

            if (feedback == "")
            {
                Label1.Text = "Please enter your feedback.";
                return;
            }

            feedback = feedback.Replace("'", "''");

            string s = "INSERT INTO feedback_table " +
                       "(user_id, feedback, feedback_date) " +
                       "VALUES (" + userid + ", '" + feedback + "', GETDATE())";

            try
            {
                // Save feedback in database
                db.fn_nonquery(s);

                // Send email to admin
                SendEmail2(
                    "Admin",
                    "useremail5372@gmail.com",
                    "jtefezjogzizhiwq",
                    "Customer",
                    "adminemail5372@gmail.com",
                    "Customer Feedback",
                    "Customer Feedback: " + TextBox1.Text
                );

                Label1.Text = "Feedback submitted successfully!";
                TextBox1.Text = "";
            }
            catch (Exception ex)
            {
                Label1.Text = "Error: " + ex.ToString();
                
            }
        }

        public static void SendEmail2(
            string yourName,
            string yourGmailUserName,
            string yourGmailPassword,
            string toName,
            string toEmail,
            string subject,
            string body)
        {
            string to = toEmail;
            string from = yourGmailUserName;

            MailMessage message = new MailMessage(from, to);

            string mailbody = body;

            message.Subject = subject;
            message.Body = mailbody;
            message.BodyEncoding = Encoding.UTF8;
            message.IsBodyHtml = true;

            SmtpClient client = new SmtpClient("smtp.gmail.com", 587);

            System.Net.NetworkCredential basicCredential1 =
                new System.Net.NetworkCredential(
                    yourGmailUserName,
                    yourGmailPassword
                );

            client.EnableSsl = true;
            client.UseDefaultCredentials = false;
            client.Credentials = basicCredential1;

            try
            {
                client.Send(message);
            }
            catch
            {
                throw;
            }
            finally
            {
                message.Dispose();
                client.Dispose();
            }
        }
    }
}
    

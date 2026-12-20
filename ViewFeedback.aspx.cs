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
    public partial class ViewFeedback : System.Web.UI.Page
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
            string s = "SELECT feedback_table.feedback_id, " +
                       "user_table.user_name, " +
                       "feedback_table.feedback, " +
                       "feedback_table.feedback_date, " +
                       "feedback_table.admin_reply " +
                       "FROM feedback_table " +
                       "INNER JOIN user_table " +
                       "ON feedback_table.user_id = user_table.user_id " +
                       "ORDER BY feedback_table.feedback_id DESC";

            DataSet ds = db.fn_adapter(s);

            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (GridView1.SelectedIndex == -1)
            {
                Label1.Text = "Please select a feedback first.";
                return;
            }

            int feedbackid = Convert.ToInt32(GridView1.SelectedDataKey.Value);

            string reply = TextBox1.Text.Trim();

            if (reply == "")
            {
                Label1.Text = "Please enter your reply.";
                return;
            }

            string emailquery = "SELECT user_table.user_email " +
                                "FROM feedback_table " +
                                "INNER JOIN user_table " +
                                "ON feedback_table.user_id = user_table.user_id " +
                                "WHERE feedback_table.feedback_id = " + feedbackid;

            string customeremail = db.fn_scalar(emailquery);

            if (customeremail == null || customeremail == "")
            {
                Label1.Text = "Customer email not found.";
                return;
            }

            reply = reply.Replace("'", "''");

            string s = "UPDATE feedback_table SET admin_reply = '" +
                       reply + "' WHERE feedback_id = " + feedbackid;

            try
            {
                db.fn_nonquery(s);

                SendEmail2(
                    "Admin",
                    "useremail5372@gmail.com",
                    "jtefezjogzizhiwq",
                    "Customer",
                    customeremail,
                    "Reply to Your Feedback",
                    "Admin Reply: " + TextBox1.Text
                );

                Label1.Text = "Reply sent successfully!";

                TextBox1.Text = "";

                binddata();
            }
            catch (Exception ex)
            {
                Label1.Text = "Error: " + ex.Message;
            }
        }

        public static void SendEmail2(string yourName, string yourGmailUserName,
            string yourGmailPassword, string toName, string toEmail,
            string subject, string body)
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
                new System.Net.NetworkCredential(yourGmailUserName, yourGmailPassword);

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

    


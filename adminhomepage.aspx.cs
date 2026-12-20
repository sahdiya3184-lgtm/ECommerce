using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ECommerce
{
    public partial class adminhome2 : System.Web.UI.Page
    {
        DbConnection db = new DbConnection();

        protected void Page_Load(object sender, EventArgs e)
        {

            string log = "select username from login_table where reg_id=" + Session["userid"] + "";
            string logid = db.fn_scalar(log);
            lblWelcome.Text = "WELCOME " + logid + "";
        }

        protected void LinkButton5_Click(object sender, EventArgs e)
        {
            Response.Redirect("ViewFeedback.aspx");

        }
    }
}
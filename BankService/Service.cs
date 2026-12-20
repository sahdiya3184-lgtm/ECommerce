using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Serialization;
using System.ServiceModel;
using System.ServiceModel.Web;
using System.Text;
using System.Data.SqlClient;

// NOTE: You can use the "Rename" command on the "Refactor" menu to change the class name "Service" in code, svc and config file together.
public class Service : IService
{
	SqlConnection con = new SqlConnection(@"server=LAPTOP-PDVKSTA5\SQLEXPRESS03;database=ECommerceDb;integrated security=true;");

	public string balcheck(string accno)
	{
		string str = "select balance from accountdetails_table where acc_no='" + accno + "'";
		SqlCommand cmd = new SqlCommand(str, con);
		con.Open();
		SqlDataReader dr = cmd.ExecuteReader();
		string bal = "";
		while (dr.Read())
		{
			bal = dr["balance"].ToString();
		}
		con.Close();
		return bal;
	}

	public string balupdate(string accno,int amount)
	{
		string str = "update accountdetails_table set balance=balance-" + amount + " where acc_no='"+accno+"' and balance>="+amount;
		SqlCommand cmd = new SqlCommand(str, con);
		con.Open();
		int i = cmd.ExecuteNonQuery();
		con.Close();
        if (i > 0)
        {
			return "Success";
        }
        else
        {
			return "Insufficient Balance";
        }
	}

	public string GetData(int value)
	{
		return string.Format("You entered: {0}", value);
	}

	public CompositeType GetDataUsingDataContract(CompositeType composite)
	{
		if (composite == null)
		{
			throw new ArgumentNullException("composite");
		}
		if (composite.BoolValue)
		{
			composite.StringValue += "Suffix";
		}
		return composite;
	}
}

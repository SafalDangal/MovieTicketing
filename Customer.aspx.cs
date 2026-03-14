using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace MovieTicketing
{
    public partial class Customer : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int customerId = Convert.ToInt32(e.Keys["CUSTOMER_ID"]);

            using (OracleConnection conn = new OracleConnection(connStr))
            {
                conn.Open();
                OracleCommand cmd = new OracleCommand(
                    "SELECT COUNT(1) FROM TICKET WHERE CUSTOMER_ID = :cid", conn);
                cmd.Parameters.Add("cid", customerId);

                int relatedTicketCount = Convert.ToInt32(cmd.ExecuteScalar());
                if (relatedTicketCount > 0)
                {
                    e.Cancel = true;
                    ScriptManager.RegisterStartupScript(
                        this,
                        GetType(),
                        "deleteBlocked",
                        "alert('Cannot delete this customer because related ticket records exist. Delete related tickets first.');",
                        true);
                }
            }
        }
    }
}
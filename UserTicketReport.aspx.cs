using System;
using System.Data;
using System.Configuration;
using Oracle.ManagedDataAccess.Client;

namespace MovieTicketing
{
    public partial class UserTicketReport : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Default date range: last 6 months
                txtTo.Text = DateTime.Today.ToString("yyyy-MM-dd");
                txtFrom.Text = DateTime.Today.AddMonths(-6).ToString("yyyy-MM-dd");
                LoadCustomerDropDown();
            }
        }

        private void LoadCustomerDropDown()
        {
            using (OracleConnection conn = new OracleConnection(connStr))
            {
                conn.Open();
                OracleCommand cmd = new OracleCommand(
                    "SELECT CUSTOMER_ID, CUSTOMER_NAME FROM CUSTOMER ORDER BY CUSTOMER_NAME", conn);
                OracleDataReader dr = cmd.ExecuteReader();
                ddlCustomer.Items.Clear();
                ddlCustomer.Items.Add(new System.Web.UI.WebControls.ListItem("-- Select Customer --", ""));
                while (dr.Read())
                    ddlCustomer.Items.Add(new System.Web.UI.WebControls.ListItem(
                        dr["CUSTOMER_NAME"].ToString(), dr["CUSTOMER_ID"].ToString()));
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            if (ddlCustomer.SelectedValue == "")
            {
                lblMessage.Text = "<div class='alert alert-warning'>Please select a customer.</div>";
                lblMessage.Visible = true;
                pnlResults.Visible = false;
                return;
            }

            lblMessage.Visible = false;

            DateTime fromDate = DateTime.Parse(txtFrom.Text);
            DateTime toDate = DateTime.Parse(txtTo.Text).AddDays(1);
            int customerId = int.Parse(ddlCustomer.SelectedValue);

            using (OracleConnection conn = new OracleConnection(connStr))
            {
                conn.Open();

                // Load customer info
                OracleCommand custCmd = new OracleCommand(
                    "SELECT CUSTOMER_NAME, ADDRESS FROM CUSTOMER WHERE CUSTOMER_ID = :cid", conn);
                custCmd.Parameters.Add("cid", customerId);
                OracleDataReader custDr = custCmd.ExecuteReader();
                if (custDr.Read())
                {
                    lblCustName.Text = custDr["CUSTOMER_NAME"].ToString();
                    lblCustAddr.Text = custDr["ADDRESS"].ToString();
                }

                // Main query - 8-table JOIN
                string sql = @"
                    SELECT t.ticket_id, m.movie_title, th.theatre_name, th.theatre_city,
                           s.show_date, st.show_time, t.ticket_price,
                           t.ticket_status, p.payment_method, t.booking_time
                    FROM TICKET t
                    JOIN CUSTOMER  c  ON t.customer_id  = c.customer_id
                    JOIN SHOW_TIME st ON t.show_time_id = st.show_time_id
                    JOIN ""SHOW""   s  ON st.show_id     = s.show_id
                    JOIN MOVIE     m  ON s.movie_id     = m.movie_id
                    JOIN HALL      h  ON s.hall_id      = h.hall_id
                    JOIN THEATRE   th ON h.theatre_id   = th.theatre_id
                    JOIN PAYMENT   p  ON t.ticket_id    = p.ticket_id
                    WHERE c.customer_id  = :cid
                      AND t.booking_time >= :fromDate
                      AND t.booking_time <  :toDate
                      AND t.ticket_status = 'Confirmed'
                    ORDER BY t.booking_time DESC";

                OracleCommand cmd = new OracleCommand(sql, conn);
                cmd.Parameters.Add("cid", customerId);
                cmd.Parameters.Add("fromDate", fromDate);
                cmd.Parameters.Add("toDate", toDate);

                OracleDataAdapter da = new OracleDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                lblTicketCount.Text = dt.Rows.Count + " ticket(s)";
                decimal total = 0;
                foreach (DataRow row in dt.Rows)
                    total += Convert.ToDecimal(row["TICKET_PRICE"]);
                lblTotalSpent.Text = string.Format("{0:N0}", total);

                gvResults.DataSource = dt;
                gvResults.DataBind();
                pnlResults.Visible = true;
            }
        }
    }
}

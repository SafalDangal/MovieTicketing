using System;
using System.Data;
using System.Configuration;
using Oracle.ManagedDataAccess.Client;

namespace MovieTicketing
{
    public partial class OccupancyReport : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) LoadMovieDropDown();
        }

        private void LoadMovieDropDown()
        {
            using (OracleConnection conn = new OracleConnection(connStr))
            {
                conn.Open();
                OracleCommand cmd = new OracleCommand(
                    "SELECT MOVIE_ID, MOVIE_TITLE FROM MOVIE ORDER BY MOVIE_TITLE", conn);
                OracleDataReader dr = cmd.ExecuteReader();
                ddlMovie.Items.Clear();
                ddlMovie.Items.Add(new System.Web.UI.WebControls.ListItem("-- Select Movie --", ""));
                while (dr.Read())
                    ddlMovie.Items.Add(new System.Web.UI.WebControls.ListItem(
                        dr["MOVIE_TITLE"].ToString(), dr["MOVIE_ID"].ToString()));
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            if (ddlMovie.SelectedValue == "")
            {
                lblMessage.Text = "<div class='alert alert-warning'>Please select a movie.</div>";
                lblMessage.Visible = true;
                pnlResults.Visible = false;
                return;
            }
            lblMessage.Visible = false;

            string sql = @"
                SELECT * FROM (
                    SELECT
                        m.movie_title, th.theatre_name, th.theatre_city,
                        h.hall_id,
                        h.hall_capacity                                     AS total_seats,
                        COUNT(t.ticket_id)                                  AS confirmed_tickets,
                        ROUND((COUNT(t.ticket_id) / h.hall_capacity)*100,2) AS occupancy_pct
                    FROM MOVIE m
                    JOIN ""SHOW""    s  ON m.movie_id   = s.movie_id
                    JOIN HALL      h  ON s.hall_id    = h.hall_id
                    JOIN THEATRE   th ON h.theatre_id = th.theatre_id
                    JOIN SHOW_TIME st ON st.show_id   = s.show_id
                    LEFT JOIN TICKET t
                           ON t.show_time_id = st.show_time_id
                          AND t.ticket_status = 'Confirmed'
                    WHERE m.movie_id = :mid
                    GROUP BY m.movie_title, th.theatre_name,
                             th.theatre_city, h.hall_id, h.hall_capacity
                    ORDER BY occupancy_pct DESC
                )
                WHERE ROWNUM <= 3";

            using (OracleConnection conn = new OracleConnection(connStr))
            {
                conn.Open();
                OracleCommand cmd = new OracleCommand(sql, conn);
                cmd.Parameters.Add("mid", int.Parse(ddlMovie.SelectedValue));

                OracleDataAdapter da = new OracleDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                // Add a RANK column (1, 2, 3)
                dt.Columns.Add("RANK", typeof(int));
                for (int i = 0; i < dt.Rows.Count; i++)
                    dt.Rows[i]["RANK"] = i + 1;

                lblMovieName.Text = ddlMovie.SelectedItem.Text;
                gvResults.DataSource = dt;
                gvResults.DataBind();
                pnlResults.Visible = true;

                if (dt.Rows.Count == 0)
                {
                    lblMessage.Text = "<div class='alert alert-info'>No confirmed ticket data found for this movie.</div>";
                    lblMessage.Visible = true;
                }
            }
        }

        // Colour the rank cell gold/silver/bronze
        protected void gvResults_RowDataBound(object sender, System.Web.UI.WebControls.GridViewRowEventArgs e)
        {
            if (e.Row.RowType == System.Web.UI.WebControls.DataControlRowType.DataRow)
            {
                int rank = int.Parse(e.Row.Cells[0].Text);
                string[] colors = { "#FFD700", "#C0C0C0", "#CD7F32" };
                e.Row.Cells[0].Style["background-color"] = colors[rank - 1];
                e.Row.Cells[0].Style["font-weight"] = "bold";
                e.Row.Cells[0].Style["text-align"] = "center";
            }
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ddlMovie.SelectedIndex = 0;
            pnlResults.Visible = false;
            lblMessage.Visible = false;
        }
    }
}

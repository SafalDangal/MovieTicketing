using System;
using System.Data;
using System.Configuration;
using Oracle.ManagedDataAccess.Client;

namespace MovieTicketing
{
    public partial class TheatreMovieReport : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadTheatreDropDown();
        }

        private void LoadTheatreDropDown()
        {
            using (OracleConnection conn = new OracleConnection(connStr))
            {
                conn.Open();
                OracleCommand cmd = new OracleCommand(
                    "SELECT THEATRE_ID, THEATRE_NAME || ' (' || THEATRE_CITY || ')' AS DISPLAY " +
                    "FROM THEATRE ORDER BY THEATRE_NAME", conn);
                OracleDataReader dr = cmd.ExecuteReader();
                ddlTheatre.Items.Clear();
                ddlTheatre.Items.Add(new System.Web.UI.WebControls.ListItem("-- Select Theatre --", ""));
                while (dr.Read())
                    ddlTheatre.Items.Add(new System.Web.UI.WebControls.ListItem(
                        dr["DISPLAY"].ToString(), dr["THEATRE_ID"].ToString()));
            }
            // Clear halls when theatre reloads
            ddlHall.Items.Clear();
            ddlHall.Items.Add(new System.Web.UI.WebControls.ListItem("-- Select Hall --", ""));
        }

        // Cascading dropdown - when theatre changes, reload halls
        protected void ddlTheatre_Changed(object sender, EventArgs e)
        {
            ddlHall.Items.Clear();
            ddlHall.Items.Add(new System.Web.UI.WebControls.ListItem("-- Select Hall --", ""));

            if (ddlTheatre.SelectedValue == "") return;

            using (OracleConnection conn = new OracleConnection(connStr))
            {
                conn.Open();
                OracleCommand cmd = new OracleCommand(
                    "SELECT HALL_ID, 'Hall ' || HALL_ID || ' (Cap: ' || HALL_CAPACITY || ')' AS DISPLAY " +
                    "FROM HALL WHERE THEATRE_ID = :tid ORDER BY HALL_ID", conn);
                cmd.Parameters.Add("tid", int.Parse(ddlTheatre.SelectedValue));
                OracleDataReader dr = cmd.ExecuteReader();
                while (dr.Read())
                    ddlHall.Items.Add(new System.Web.UI.WebControls.ListItem(
                        dr["DISPLAY"].ToString(), dr["HALL_ID"].ToString()));
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            if (ddlHall.SelectedValue == "")
            {
                lblMessage.Text = "<div class='alert alert-warning'>Please select a hall.</div>";
                lblMessage.Visible = true;
                pnlResults.Visible = false;
                return;
            }
            lblMessage.Visible = false;

            string sql = @"
                SELECT th.theatre_name, th.theatre_city,
                       h.hall_id, h.hall_capacity,
                       m.movie_title, m.language, m.genre,
                       s.show_date, st.show_time
                FROM ""SHOW"" s
                JOIN HALL      h  ON s.hall_id    = h.hall_id
                JOIN THEATRE   th ON h.theatre_id = th.theatre_id
                JOIN MOVIE     m  ON s.movie_id   = m.movie_id
                JOIN SHOW_TIME st ON st.show_id   = s.show_id
                WHERE h.hall_id = :hid";

            // Optional date filter
            if (!string.IsNullOrEmpty(txtDate.Text))
                sql += " AND s.show_date = :dt";

            sql += " ORDER BY s.show_date, st.show_time";

            using (OracleConnection conn = new OracleConnection(connStr))
            {
                conn.Open();
                OracleCommand cmd = new OracleCommand(sql, conn);
                cmd.Parameters.Add("hid", int.Parse(ddlHall.SelectedValue));

                if (!string.IsNullOrEmpty(txtDate.Text))
                    cmd.Parameters.Add("dt", DateTime.Parse(txtDate.Text));

                OracleDataAdapter da = new OracleDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                lblResultInfo.Text = $"Found {dt.Rows.Count} show(s) for selected hall.";
                gvResults.DataSource = dt;
                gvResults.DataBind();
                pnlResults.Visible = true;
            }
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            LoadTheatreDropDown();
            txtDate.Text = "";
            pnlResults.Visible = false;
            lblMessage.Visible = false;
        }
    }
}

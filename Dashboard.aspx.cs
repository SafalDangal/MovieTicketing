using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace MovieTicketing
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardData();
            }
        }

        private void LoadDashboardData()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;

            using (OracleConnection conn = new OracleConnection(connectionString))
            {
                try
                {
                    conn.Open();

                    LoadSummaryStatistics(conn);
                    LoadTicketsPerMovie(conn);
                    LoadGenreDistribution(conn);
                    LoadTheatrePerformance(conn);
                    LoadPaymentStatus(conn);
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("Error loading dashboard data: " + ex.Message);
                }
            }
        }

        private void LoadSummaryStatistics(OracleConnection conn)
        {
            try
            {
                string query = @"
                    SELECT 
                        (SELECT COUNT(*) FROM TICKET) AS TOTAL_TICKETS,
                        (SELECT COUNT(*) FROM MOVIE) AS TOTAL_MOVIES,
                        (SELECT COUNT(*) FROM ""SHOW"") AS TOTAL_SHOWS,
                        (SELECT COUNT(*) FROM CUSTOMER) AS TOTAL_CUSTOMERS
                    FROM DUAL";

                using (OracleCommand cmd = new OracleCommand(query, conn))
                {
                    using (OracleDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            lblTotalTickets.Text = reader["TOTAL_TICKETS"].ToString();
                            lblTotalMovies.Text = reader["TOTAL_MOVIES"].ToString();
                            lblTotalShows.Text = reader["TOTAL_SHOWS"].ToString();
                            lblTotalCustomers.Text = reader["TOTAL_CUSTOMERS"].ToString();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error loading summary statistics: " + ex.Message);
                lblTotalTickets.Text = "0";
                lblTotalMovies.Text = "0";
                lblTotalShows.Text = "0";
                lblTotalCustomers.Text = "0";
            }
        }

        private void LoadTicketsPerMovie(OracleConnection conn)
        {
            try
            {
                string query = @"
                    SELECT 
                        M.MOVIE_TITLE, 
                        COUNT(T.TICKET_ID) AS TICKET_COUNT
                    FROM 
                        MOVIE M
                    LEFT JOIN 
                        ""SHOW"" S ON M.MOVIE_ID = S.MOVIE_ID
                    LEFT JOIN 
                        SHOW_TIME ST ON ST.SHOW_ID = S.SHOW_ID
                    LEFT JOIN 
                        TICKET T ON T.SHOW_TIME_ID = ST.SHOW_TIME_ID
                    GROUP BY 
                        M.MOVIE_TITLE
                    ORDER BY 
                        TICKET_COUNT DESC
                    FETCH FIRST 10 ROWS ONLY";

                using (OracleCommand cmd = new OracleCommand(query, conn))
                {
                    using (OracleDataReader reader = cmd.ExecuteReader())
                    {
                        List<string> movieTitles = new List<string>();
                        List<string> ticketCounts = new List<string>();

                        while (reader.Read())
                        {
                            movieTitles.Add(reader["MOVIE_TITLE"].ToString());
                            ticketCounts.Add(reader["TICKET_COUNT"].ToString());
                        }

                        if (movieTitles.Count == 0)
                        {
                            movieTitles.Add("No Data");
                            ticketCounts.Add("0");
                        }

                        hdnMovieTitles.Value = string.Join(",", movieTitles);
                        hdnTicketCounts.Value = string.Join(",", ticketCounts);
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error loading tickets per movie: " + ex.Message);
                hdnMovieTitles.Value = "No Data";
                hdnTicketCounts.Value = "0";
            }
        }

        private void LoadGenreDistribution(OracleConnection conn)
        {
            try
            {
                string query = @"
                    SELECT 
                        GENRE, 
                        COUNT(*) AS GENRE_COUNT
                    FROM 
                        MOVIE
                    WHERE 
                        GENRE IS NOT NULL
                    GROUP BY 
                        GENRE
                    ORDER BY 
                        GENRE_COUNT DESC";

                using (OracleCommand cmd = new OracleCommand(query, conn))
                {
                    using (OracleDataReader reader = cmd.ExecuteReader())
                    {
                        List<string> genres = new List<string>();
                        List<string> genreCounts = new List<string>();

                        while (reader.Read())
                        {
                            genres.Add(reader["GENRE"].ToString());
                            genreCounts.Add(reader["GENRE_COUNT"].ToString());
                        }

                        if (genres.Count == 0)
                        {
                            genres.Add("No Data");
                            genreCounts.Add("0");
                        }

                        hdnGenres.Value = string.Join(",", genres);
                        hdnGenreCounts.Value = string.Join(",", genreCounts);
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error loading genre distribution: " + ex.Message);
                hdnGenres.Value = "No Data";
                hdnGenreCounts.Value = "0";
            }
        }

        private void LoadTheatrePerformance(OracleConnection conn)
        {
            try
            {
                string query = @"
                    SELECT 
                        TH.THEATRE_NAME, 
                        COUNT(T.TICKET_ID) AS TICKET_COUNT
                    FROM 
                        THEATRE TH
                    LEFT JOIN 
                        HALL H ON TH.THEATRE_ID = H.THEATRE_ID
                    LEFT JOIN 
                        ""SHOW"" S ON H.HALL_ID = S.HALL_ID
                    LEFT JOIN 
                        SHOW_TIME ST ON ST.SHOW_ID = S.SHOW_ID
                    LEFT JOIN 
                        TICKET T ON T.SHOW_TIME_ID = ST.SHOW_TIME_ID
                    GROUP BY 
                        TH.THEATRE_NAME
                    ORDER BY 
                        TICKET_COUNT DESC";

                using (OracleCommand cmd = new OracleCommand(query, conn))
                {
                    using (OracleDataReader reader = cmd.ExecuteReader())
                    {
                        List<string> theatres = new List<string>();
                        List<string> theatreTickets = new List<string>();

                        while (reader.Read())
                        {
                            theatres.Add(reader["THEATRE_NAME"].ToString());
                            theatreTickets.Add(reader["TICKET_COUNT"].ToString());
                        }

                        if (theatres.Count == 0)
                        {
                            theatres.Add("No Data");
                            theatreTickets.Add("0");
                        }

                        hdnTheatres.Value = string.Join(",", theatres);
                        hdnTheatreTickets.Value = string.Join(",", theatreTickets);
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error loading theatre performance: " + ex.Message);
                hdnTheatres.Value = "No Data";
                hdnTheatreTickets.Value = "0";
            }
        }

        private void LoadPaymentStatus(OracleConnection conn)
        {
            try
            {
                string query = @"
                    SELECT 
                        PAYMENT_STATUS, 
                        COUNT(*) AS STATUS_COUNT
                    FROM 
                        PAYMENT
                    WHERE 
                        PAYMENT_STATUS IS NOT NULL
                    GROUP BY 
                        PAYMENT_STATUS
                    ORDER BY 
                        STATUS_COUNT DESC";

                using (OracleCommand cmd = new OracleCommand(query, conn))
                {
                    using (OracleDataReader reader = cmd.ExecuteReader())
                    {
                        List<string> paymentStatus = new List<string>();
                        List<string> paymentCounts = new List<string>();

                        while (reader.Read())
                        {
                            paymentStatus.Add(reader["PAYMENT_STATUS"].ToString());
                            paymentCounts.Add(reader["STATUS_COUNT"].ToString());
                        }

                        if (paymentStatus.Count == 0)
                        {
                            paymentStatus.Add("No Data");
                            paymentCounts.Add("0");
                        }

                        hdnPaymentStatus.Value = string.Join(",", paymentStatus);
                        hdnPaymentCounts.Value = string.Join(",", paymentCounts);
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error loading payment status: " + ex.Message);
                hdnPaymentStatus.Value = "No Data";
                hdnPaymentCounts.Value = "0";
            }
        }
    }
}

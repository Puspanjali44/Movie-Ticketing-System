using System;
using System.Configuration;
using System.Data;
using Oracle.ManagedDataAccess.Client;
using System.Text;

namespace Movie_Ticketing_System
{
    public partial class Dashboard : System.Web.UI.Page
    {
        private string ConnStr =
            ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStatCards();
                LoadBookingsChart();
                LoadHallChart();
                LoadRecentBookings();
            }
        }

        // ─────────────────────────────────────────
        // STAT CARDS
        // ─────────────────────────────────────────
        private void LoadStatCards()
        {
            using (OracleConnection con = new OracleConnection(ConnStr))
            {
                con.Open();

                lblMovies.Text = GetCount(con, "SELECT COUNT(*) FROM MOVIE");
                lblShows.Text = GetCount(con, "SELECT COUNT(*) FROM SHOW");
                lblHalls.Text = GetCount(con, "SELECT COUNT(*) FROM HALL");
                lblTheaters.Text = GetCount(con, "SELECT COUNT(*) FROM THEATER");
                lblCustomers.Text = GetCount(con, "SELECT COUNT(*) FROM CUSTOMER");
                lblBookings.Text = GetCount(con, "SELECT COUNT(*) FROM BOOKING");
                lblTickets.Text = GetCount(con, "SELECT COUNT(*) FROM TICKET");
            }
        }

        private string GetCount(OracleConnection con, string sql)
        {
            try
            {
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    object result = cmd.ExecuteScalar();
                    return result != null ? result.ToString() : "0";
                }
            }
            catch
            {
                return "0";
            }
        }

        // ─────────────────────────────────────────
        // BOOKINGS PER MOVIE CHART
        // ─────────────────────────────────────────
        private void LoadBookingsChart()
        {
            string sql = @"
                SELECT m.MOVIE_TITLE, COUNT(t.TICKET_ID) CNT
                FROM MOVIE m
                JOIN SHOW s ON m.MOVIE_ID = s.MOVIE_ID
                JOIN TICKET t ON s.SHOW_ID = t.SHOW_ID
                GROUP BY m.MOVIE_TITLE
                ORDER BY CNT DESC";

            FillChart(sql, "MOVIE_TITLE", "CNT",
                out string labels, out string counts);

            hfBookingLabels.Value = labels;
            hfBookingCounts.Value = counts;
        }

        // ─────────────────────────────────────────
        // TICKETS PER HALL CHART
        // ─────────────────────────────────────────
        private void LoadHallChart()
        {
            string sql = @"
                SELECT 'Hall ' || s.HALL_ID AS HALL_LABEL, COUNT(t.TICKET_ID) CNT
                FROM TICKET t
                JOIN SHOW s ON t.SHOW_ID = s.SHOW_ID
                GROUP BY s.HALL_ID
                ORDER BY CNT DESC";

            FillChart(sql, "HALL_LABEL", "CNT",
                out string labels, out string counts);

            hfHallLabels.Value = labels;
            hfHallCounts.Value = counts;
        }

        // ─────────────────────────────────────────
        // CHART HELPER
        // ─────────────────────────────────────────
        private void FillChart(string sql, string labelCol, string countCol,
                               out string labelsJson, out string countsJson)
        {
            StringBuilder lb = new StringBuilder("[");
            StringBuilder ct = new StringBuilder("[");

            try
            {
                using (OracleConnection con = new OracleConnection(ConnStr))
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    con.Open();

                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        while (dr.Read())
                        {
                            lb.Append($"\"{dr[labelCol].ToString()}\",");
                            ct.Append($"{dr[countCol].ToString()},");
                        }
                    }
                }
            }
            catch
            {
                // chart will show "No data"
            }

            if (lb.Length > 1) lb.Length--;
            if (ct.Length > 1) ct.Length--;

            lb.Append("]");
            ct.Append("]");

            labelsJson = lb.ToString();
            countsJson = ct.ToString();
        }

        // ─────────────────────────────────────────
        // RECENT BOOKINGS TABLE
        // ─────────────────────────────────────────
        private void LoadRecentBookings()
        {
            string sql = @"
                SELECT * FROM (
                    SELECT
                        b.BOOKING_ID,
                        c.CUSTOMER_NAME,
                        m.MOVIE_TITLE,
                        s.SHOW_DATE,
                        b.STATUS
                    FROM BOOKING b
                    JOIN CUSTOMER c ON b.CUSTOMER_ID = c.CUSTOMER_ID
                    JOIN TICKET t ON b.BOOKING_ID = t.BOOKING_ID
                    JOIN SHOW s ON t.SHOW_ID = s.SHOW_ID
                    JOIN MOVIE m ON s.MOVIE_ID = m.MOVIE_ID
                    ORDER BY b.BOOKING_ID DESC
                ) WHERE ROWNUM <= 10";

            try
            {
                using (OracleConnection con = new OracleConnection(ConnStr))
                using (OracleDataAdapter da = new OracleDataAdapter(sql, con))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvRecentBookings.DataSource = dt;
                    gvRecentBookings.DataBind();
                }
            }
            catch
            {
                gvRecentBookings.DataSource = new DataTable();
                gvRecentBookings.DataBind();
            }
        }
    }
}
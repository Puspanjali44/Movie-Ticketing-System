<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TCHM.aspx.cs" Inherits="Movie_Ticketing_System.TCHM" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Hall Schedule — CineTick</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://fonts.googleapis.com/css2?family=Bebas+Neue&family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
    <style>
        :root {
            --red:       #e50914;
            --gold:      #f5a623;
            --gold-glow: rgba(245,166,35,0.2);
            --bg:        #141414;
            --bg2:       #1f1f1f;
            --bg3:       #2a2a2a;
            --surface:   #181818;
            --border:    rgba(255,255,255,0.08);
            --text:      #e5e5e5;
            --muted:     #888;
            --white:     #ffffff;
        }
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
        body { background: var(--bg); color: var(--text); font-family: 'Outfit', sans-serif; font-size: 15px; min-height: 100vh; }

        /* NAVBAR */
        .navbar { position: sticky; top: 0; z-index: 999; background: rgba(20,20,20,0.97); backdrop-filter: blur(12px); border-bottom: 1px solid var(--border); display: flex; align-items: center; justify-content: space-between; padding: 0 4%; height: 68px; }
        .navbar-logo { font-family: 'Bebas Neue', sans-serif; font-size: 2rem; letter-spacing: 3px; color: var(--red); text-decoration: none; }
        .navbar-logo span { color: var(--white); }
        .navbar-nav { display: flex; align-items: center; gap: 24px; list-style: none; }
        .navbar-nav a { color: var(--muted); text-decoration: none; font-size: 0.875rem; font-weight: 500; letter-spacing: 0.5px; transition: color .2s; position: relative; }
        .navbar-nav a::after { content: ''; position: absolute; bottom: -4px; left: 0; right: 0; height: 2px; background: var(--red); transform: scaleX(0); transition: transform .2s; }
        .navbar-nav a:hover { color: var(--white); }
        .navbar-nav a:hover::after, .navbar-nav a.active::after { transform: scaleX(1); }
        .navbar-nav a.active { color: var(--white); }
        .navbar-nav a.nav-special { color: var(--white); background: rgba(229,9,20,0.12); border: 1px solid rgba(229,9,20,0.3); border-radius: 20px; padding: 4px 14px; font-size: 0.78rem; font-weight: 600; }
        .navbar-nav a.nav-special::after { display: none; }
        .navbar-nav a.nav-special:hover { background: rgba(229,9,20,0.25); }
        .avatar { width: 36px; height: 36px; border-radius: 6px; background: var(--red); display: flex; align-items: center; justify-content: center; font-weight: 700; font-size: 0.875rem; }

        /* HERO */
        .hero { padding: 48px 4% 32px; position: relative; overflow: hidden; }
        .hero::before { content: ''; position: absolute; inset: 0; background: radial-gradient(ellipse 50% 100% at 90% 50%, rgba(245,166,35,0.06) 0%, transparent 70%); pointer-events: none; }
        .hero-label { display: inline-flex; align-items: center; gap: 8px; font-size: 0.72rem; font-weight: 600; letter-spacing: 2px; text-transform: uppercase; color: var(--gold); margin-bottom: 10px; }
        .hero-label::before { content: ''; display: block; width: 24px; height: 2px; background: var(--gold); }
        .hero-title { font-family: 'Bebas Neue', sans-serif; font-size: clamp(2.2rem, 4vw, 3.5rem); letter-spacing: 4px; color: var(--white); line-height: 1; margin-bottom: 8px; }
        .hero-sub { color: var(--muted); font-size: 0.875rem; }

        /* PAGE */
        .page { padding: 0 4% 60px; }

        /* TABLE CARD */
        .table-card { background: var(--surface); border: 1px solid var(--border); border-radius: 12px; overflow: hidden; animation: fadeUp .4s ease both; }
        .table-card-header { padding: 18px 24px 16px; border-bottom: 1px solid var(--border); display: flex; align-items: center; justify-content: space-between; position: relative; }
        .table-card-header::before { content: ''; position: absolute; top: 0; left: 0; right: 0; height: 3px; background: linear-gradient(90deg, var(--gold), transparent); }
        .card-section-title { font-size: 0.72rem; font-weight: 600; letter-spacing: 2px; text-transform: uppercase; color: var(--gold); margin-bottom: 2px; }
        .card-title { font-size: 1rem; font-weight: 600; color: var(--white); }
        .table-wrap { overflow-x: auto; }

        /* GridView */
        table { width: 100%; border-collapse: collapse; font-size: 0.875rem; }
        table th { background: var(--bg3); color: var(--muted); font-size: 0.7rem; font-weight: 600; letter-spacing: 1.5px; text-transform: uppercase; padding: 12px 20px; text-align: left; border-bottom: 1px solid var(--border); white-space: nowrap; }
        table td { padding: 14px 20px; border-bottom: 1px solid var(--border); color: var(--text); vertical-align: middle; white-space: nowrap; }
        table tr:last-child td { border-bottom: none; }
        table tr:hover td { background: rgba(255,255,255,0.03); }
        table a { color: var(--muted); font-size: 0.75rem; font-weight: 600; text-decoration: none; padding: 4px 10px; border-radius: 6px; border: 1px solid var(--border); margin-right: 4px; transition: color .2s, background .2s; display: inline-block; }
        table a:hover { color: var(--white); background: var(--bg3); }

        /* HALL NUMBER badge */
        .hall-badge { display: inline-flex; align-items: center; justify-content: center; min-width: 36px; height: 36px; border-radius: 8px; background: rgba(245,166,35,0.12); border: 1px solid rgba(245,166,35,0.25); color: var(--gold); font-weight: 700; font-size: 0.9rem; padding: 0 8px; }

        /* MOVIE TITLE */
        .movie-title { display: inline-flex; align-items: center; gap: 7px; color: var(--white); font-weight: 500; }
        .movie-title::before { content: '🎬'; font-size: 0.85rem; }

        /* SHOW DATE badge */
        .date-badge { display: inline-flex; align-items: center; gap: 5px; background: rgba(41,128,232,.1); color: #6ab0f5; border: 1px solid rgba(41,128,232,.2); border-radius: 20px; padding: 3px 12px; font-size: 0.75rem; font-weight: 600; }
        .date-badge::before { content: '📅'; font-size: 0.7rem; }

        /* SHOW TIME badge */
        .time-badge { display: inline-flex; align-items: center; gap: 5px; background: rgba(229,9,20,.1); color: #ff6b7a; border: 1px solid rgba(229,9,20,.2); border-radius: 20px; padding: 3px 12px; font-size: 0.75rem; font-weight: 600; }
        .time-badge::before { content: '🕐'; font-size: 0.7rem; }

        /* Row count badge */
        .count-badge { display: inline-flex; align-items: center; gap: 5px; background: rgba(245,166,35,0.1); color: var(--gold); border: 1px solid rgba(245,166,35,0.2); border-radius: 20px; padding: 4px 12px; font-size: 0.75rem; font-weight: 600; }

        ::-webkit-scrollbar { width: 6px; height: 6px; }
        ::-webkit-scrollbar-track { background: var(--bg2); }
        ::-webkit-scrollbar-thumb { background: #444; border-radius: 3px; }

        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(20px); }
            to   { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>
<form id="form1" runat="server">

    <!-- NAVBAR -->
    <nav class="navbar">
        <a href="Dashboard.aspx" class="navbar-logo">CINE<span>TICK</span></a>
        <ul class="navbar-nav">
                       <li><a href="Dashboard.aspx" >Dashboard</a></li>
<li><a href="Customer.aspx">Customers</a></li>
<li><a href="Theater.aspx">Theaters</a></li>
<li><a href="hall.aspx">Halls</a></li>
<li><a href="show.aspx">Shows</a></li>
<li><a href="movie.aspx">Movies</a></li>
       
<li><a href="Ticket.aspx">Tickets</a></li>

<!-- ✅ NEW LINK -->
<li><a href="UserCustomer.aspx" > My Bookings</a></li>
<li><a href="TCHM.aspx"class="active"> Schedule</a></li>
<li><a href="MovieTh.aspx"> Occupancy</a></li>
        </ul>
        <div class="avatar">A</div>
    </nav>

    <!-- HERO -->
    <div class="hero">
        <div class="hero-label">Live Schedule</div>
        <h1 class="hero-title">Hall Schedule</h1>
        <p class="hero-sub">Hall numbers, movies, show dates and times</p>
    </div>

    <div class="page">

        <!-- SqlDataSource — ProviderName FIXED -->
      <asp:SqlDataSource ID="SqlDataSource1" runat="server"
    ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
    ProviderName="Oracle.ManagedDataAccess.Client"
    SelectCommand="
SELECT * FROM (
    SELECT
        h.HALL_NUMBER,
        NVL(m.MOVIE_TITLE, 'No Show Scheduled') AS MOVIE_TITLE,
        s.SHOW_DATE,
        s.SHOW_TIME
    FROM HALL h
    JOIN THEATER t ON h.THEATRE_ID = t.THEATRE_ID
    LEFT JOIN SHOW s ON h.HALL_ID = s.HALL_ID
    LEFT JOIN MOVIE m ON s.MOVIE_ID = m.MOVIE_ID
    WHERE (:CITY = 'ALL' OR t.THEATRE_CITY = :CITY)
    ORDER BY s.SHOW_DATE DESC
)
WHERE ROWNUM <= 10">

    <SelectParameters>
        <asp:ControlParameter 
            Name="CITY"
            ControlID="DropDownList1"
            PropertyName="SelectedValue"
            Type="String" />
    </SelectParameters>

</asp:SqlDataSource>

        <!-- TABLE CARD -->
        <div class="table-card">
            <div class="table-card-header">
                <div>
                    <div class="card-section-title">Report</div>
                    <div class="card-title">Hall Movie Schedule</div>
                </div>
                <span class="count-badge" id="rowCountBadge">Loading…</span>
                <asp:SqlDataSource ID="SqlDataSource2" runat="server"
    ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
    ProviderName="Oracle.ManagedDataAccess.Client"
    SelectCommand="SELECT THEATRE_CITY FROM THEATER">
</asp:SqlDataSource>
                <asp:DropDownList ID="DropDownList1" runat="server"
    DataSourceID="SqlDataSource2"
    DataTextField="THEATRE_CITY"
    DataValueField="THEATRE_CITY"
    AutoPostBack="True"
    AppendDataBoundItems="True">

    <asp:ListItem Text="All Cities" Value="ALL" Selected="True" />

</asp:DropDownList>
            </div>
            <div class="table-wrap">
                <asp:GridView ID="GridView1" runat="server"
                    DataSourceID="SqlDataSource1"
                    GridLines="None">
                </asp:GridView>
            </div>
        </div>

    </div>
</form>

<script>
    var rows = document.querySelectorAll('table tr');
    var dataRows = rows.length > 1 ? rows.length - 1 : 0;

    // Update count badge
    var badge = document.getElementById('rowCountBadge');
    if (badge) badge.textContent = dataRows + ' show' + (dataRows !== 1 ? 's' : '');

    rows.forEach(function(row) {
        var cells = row.querySelectorAll('td');
        if (cells.length < 4) return;

        // Hall Number (0)
        var hallCell = cells[0];
        if (hallCell.textContent.trim()) {
            hallCell.innerHTML = '<span class="hall-badge">' + hallCell.textContent.trim() + '</span>';
        }

        // Movie Title (1)
        var movieCell = cells[1];
        if (movieCell.textContent.trim()) {
            movieCell.innerHTML = '<span class="movie-title">' + movieCell.textContent.trim() + '</span>';
        }

        // Show Date (2)
        var dateCell = cells[2];
        if (dateCell.textContent.trim()) {
            dateCell.innerHTML = '<span class="date-badge">' + dateCell.textContent.trim() + '</span>';
        }

        // Show Time (3)
        var timeCell = cells[3];
        if (timeCell.textContent.trim()) {
            timeCell.innerHTML = '<span class="time-badge">' + timeCell.textContent.trim() + '</span>';
        }
    });
</script>
</body>
</html>

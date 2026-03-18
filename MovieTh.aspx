<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MovieTh.aspx.cs" Inherits="Movie_Ticketing_System.MovieTh" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Occupancy Report — CineTick</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://fonts.googleapis.com/css2?family=Bebas+Neue&family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
    <style>
        :root {
            --red:       #e50914;
            --purple:    #9b59b6;
            --purp-glow: rgba(155,89,182,0.2);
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
        .navbar-nav { display: flex; align-items: center; gap: 22px; list-style: none; }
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
        .hero::before { content: ''; position: absolute; inset: 0; background: radial-gradient(ellipse 50% 100% at 90% 50%, rgba(155,89,182,0.07) 0%, transparent 70%); pointer-events: none; }
        .hero-label { display: inline-flex; align-items: center; gap: 8px; font-size: 0.72rem; font-weight: 600; letter-spacing: 2px; text-transform: uppercase; color: var(--purple); margin-bottom: 10px; }
        .hero-label::before { content: ''; display: block; width: 24px; height: 2px; background: var(--purple); }
        .hero-title { font-family: 'Bebas Neue', sans-serif; font-size: clamp(2.2rem, 4vw, 3.5rem); letter-spacing: 4px; color: var(--white); line-height: 1; margin-bottom: 8px; }
        .hero-sub { color: var(--muted); font-size: 0.875rem; }

        /* PAGE */
        .page { padding: 0 4% 60px; }

        /* SUMMARY STRIP */
        .summary-row { display: flex; gap: 14px; margin-bottom: 28px; flex-wrap: wrap; animation: fadeUp .35s ease both; }
        .summary-chip { background: var(--surface); border: 1px solid var(--border); border-radius: 10px; padding: 14px 22px; min-width: 150px; }
        .summary-chip .sc-num { font-family: 'Bebas Neue', sans-serif; font-size: 2rem; color: var(--white); line-height: 1; }
        .summary-chip .sc-lbl { font-size: 0.7rem; font-weight: 600; letter-spacing: 1.5px; text-transform: uppercase; color: var(--muted); margin-top: 2px; }
        .summary-chip.highlight .sc-num { color: var(--purple); }

        /* TABLE CARD */
        .table-card { background: var(--surface); border: 1px solid var(--border); border-radius: 12px; overflow: hidden; animation: fadeUp .4s .05s ease both; }
        .table-card-header { padding: 18px 24px 16px; border-bottom: 1px solid var(--border); display: flex; align-items: center; justify-content: space-between; position: relative; }
        .table-card-header::before { content: ''; position: absolute; top: 0; left: 0; right: 0; height: 3px; background: linear-gradient(90deg, var(--purple), transparent); }
        .card-section-title { font-size: 0.72rem; font-weight: 600; letter-spacing: 2px; text-transform: uppercase; color: var(--purple); margin-bottom: 2px; }
        .card-title { font-size: 1rem; font-weight: 600; color: var(--white); }

        /* Sorted badge */
        .sorted-badge { display: inline-flex; align-items: center; gap: 5px; background: rgba(155,89,182,0.1); color: #c39bd3; border: 1px solid rgba(155,89,182,0.25); border-radius: 20px; padding: 4px 12px; font-size: 0.72rem; font-weight: 600; letter-spacing: 0.5px; }
        .sorted-badge::before { content: '↓'; }

        /* FILTER ROW */
        .filter-strip { padding: 14px 24px; border-bottom: 1px solid var(--border); background: var(--bg2); display: flex; align-items: center; gap: 12px; }
        .filter-label { font-size: 0.72rem; font-weight: 600; letter-spacing: 1px; text-transform: uppercase; color: var(--muted); white-space: nowrap; }
        select {
            background: var(--bg3); border: 1px solid var(--border); border-radius: 8px;
            color: var(--white); font-family: 'Outfit', sans-serif; font-size: 0.875rem;
            padding: 9px 36px 9px 14px; outline: none; cursor: pointer;
            transition: border-color .2s, box-shadow .2s; min-width: 240px;
            appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 12 12'%3E%3Cpath fill='%23888' d='M6 8L1 3h10z'/%3E%3C/svg%3E");
            background-repeat: no-repeat; background-position: right 14px center;
        }
        select:focus { border-color: var(--purple); box-shadow: 0 0 0 3px var(--purp-glow); }

        .table-wrap { overflow-x: auto; }

        /* TABLE */
        table { width: 100%; border-collapse: collapse; font-size: 0.875rem; }
        table th { background: var(--bg3); color: var(--muted); font-size: 0.7rem; font-weight: 600; letter-spacing: 1.5px; text-transform: uppercase; padding: 12px 20px; text-align: left; border-bottom: 1px solid var(--border); white-space: nowrap; }
        table td { padding: 14px 20px; border-bottom: 1px solid var(--border); color: var(--text); vertical-align: middle; white-space: nowrap; }
        table tr:last-child td { border-bottom: none; }
        table tr:hover td { background: rgba(255,255,255,0.03); }
        table a { color: var(--muted); font-size: 0.75rem; text-decoration: none; padding: 4px 10px; border-radius: 6px; border: 1px solid var(--border); transition: color .2s, background .2s; display: inline-block; }
        table a:hover { color: var(--white); background: var(--bg3); }

        /* HALL NUMBER badge */
        .hall-badge { display: inline-flex; align-items: center; justify-content: center; min-width: 36px; height: 36px; border-radius: 8px; background: rgba(155,89,182,0.12); border: 1px solid rgba(155,89,182,0.25); color: #c39bd3; font-weight: 700; font-size: 0.9rem; padding: 0 8px; }

        /* MOVIE TITLE */
        .movie-title { display: inline-flex; align-items: center; gap: 7px; color: var(--white); font-weight: 500; }
        .movie-title::before { content: '🎬'; font-size: 0.85rem; }

        /* CAPACITY */
        .cap-wrap { display: flex; align-items: center; gap: 8px; }
        .cap-num { font-weight: 600; color: var(--white); min-width: 32px; }
        .cap-icon { font-size: 0.8rem; color: var(--muted); }

        /* BOOKED TICKETS */
        .booked-chip { display: inline-flex; align-items: center; gap: 5px; background: rgba(39,174,96,.12); color: #2ecc71; border: 1px solid rgba(46,204,113,.2); border-radius: 20px; padding: 3px 12px; font-size: 0.78rem; font-weight: 600; }
        .booked-chip::before { content: '🎟'; font-size: 0.7rem; }

        /* OCCUPANCY BAR */
        .occ-wrap { display: flex; align-items: center; gap: 10px; min-width: 160px; }
        .occ-bar-bg { flex: 1; height: 8px; background: var(--bg3); border-radius: 10px; overflow: hidden; }
        .occ-bar { height: 100%; border-radius: 10px; transition: width .6s ease; }
        .occ-pct { font-size: 0.8rem; font-weight: 700; min-width: 44px; text-align: right; }
        .occ-high { background: linear-gradient(90deg, #e50914, #ff6b7a); }
        .occ-mid  { background: linear-gradient(90deg, #f5a623, #ffd166); }
        .occ-low  { background: linear-gradient(90deg, #27ae60, #52d68a); }
        .pct-high { color: #ff6b7a; }
        .pct-mid  { color: #f5a623; }
        .pct-low  { color: #52d68a; }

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

    <!-- NAVBAR — unchanged -->
    <nav class="navbar">
        <a href="Dashboard.aspx" class="navbar-logo">CINE<span>TICK</span></a>
        <ul class="navbar-nav">
            <li><a href="Dashboard.aspx">Dashboard</a></li>
            <li><a href="Customer.aspx">Customers</a></li>
            <li><a href="Theater.aspx">Theaters</a></li>
            <li><a href="hall.aspx">Halls</a></li>
            <li><a href="show.aspx">Shows</a></li>
            <li><a href="movie.aspx">Movies</a></li>
            <li><a href="Ticket.aspx">Tickets</a></li>
            <li><a href="UserCustomer.aspx">My Bookings</a></li>
            <li><a href="TCHM.aspx">Schedule</a></li>
            <li><a href="MovieTh.aspx" class="active">Occupancy</a></li>
        </ul>
        <div class="avatar">A</div>
    </nav>

    <!-- HERO -->
    <div class="hero">
        <div class="hero-label">Analytics Report</div>
        <h1 class="hero-title">Theater Occupancy</h1>
        <p class="hero-sub">Hall capacity vs booked tickets — sorted by highest occupancy</p>
    </div>

    <div class="page">

        <!-- SqlDataSources — unchanged -->
       <asp:SqlDataSource ID="SqlDataSource1" runat="server"
    ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
    ProviderName="Oracle.ManagedDataAccess.Client"
   SelectCommand="
SELECT
    h.HALL_NUMBER,
    NVL(m.MOVIE_TITLE, 'No Movie') AS MOVIE_TITLE,
    h.HALL_CAPACITY,
    COUNT(t.TICKET_ID) AS BOOKED_TICKETS,
    ROUND((COUNT(t.TICKET_ID)/NULLIF(h.HALL_CAPACITY,0))*100,2) AS OCCUPANCY_PERCENT
FROM HALL h
LEFT JOIN SHOW s 
    ON h.HALL_ID = s.HALL_ID
    AND s.MOVIE_ID IS NOT NULL
LEFT JOIN MOVIE m 
    ON s.MOVIE_ID = m.MOVIE_ID
LEFT JOIN TICKET t 
    ON s.SHOW_ID = t.SHOW_ID
WHERE (:MOVIE_ID IS NULL OR :MOVIE_ID = '' OR s.MOVIE_ID = :MOVIE_ID)
GROUP BY h.HALL_NUMBER, m.MOVIE_TITLE, h.HALL_CAPACITY
ORDER BY OCCUPANCY_PERCENT DESC">

           <SelectParameters>
    <asp:ControlParameter 
        Name="MOVIE_ID"
        ControlID="DropDownList1"
        PropertyName="SelectedValue"
        Type="String" />
</SelectParameters>
</asp:SqlDataSource>

        <!-- SUMMARY CHIPS -->
        <div class="summary-row">
            <div class="summary-chip highlight">
                <div class="sc-num" id="totalShows">—</div>
                <div class="sc-lbl">Shows Tracked</div>
            </div>
            <div class="summary-chip highlight">
                <div class="sc-num" id="topOcc">—</div>
                <div class="sc-lbl">Highest Occupancy</div>
            </div>
            <div class="summary-chip highlight">
                <div class="sc-num" id="totalBooked">—</div>
                <div class="sc-lbl">Total Booked Tickets</div>
            </div>
        </div>

        <!-- TABLE CARD -->
        <div class="table-card">
            <div class="table-card-header">
                <div>
                    <div class="card-section-title">Analytics</div>
                    <div class="card-title">Movie Theater Occupancy</div>
                </div>
                <span class="sorted-badge">Sorted by Occupancy</span>
                <asp:SqlDataSource ID="SqlDataSource2" runat="server"
    ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
    ProviderName="Oracle.ManagedDataAccess.Client"
    SelectCommand="SELECT MOVIE_ID, MOVIE_TITLE FROM MOVIE">
</asp:SqlDataSource>

            </div>

            <!-- FILTER DROPDOWN — styled -->
            <div class="filter-strip">
                <span class="filter-label">Filter by Movie</span>
                <asp:DropDownList ID="DropDownList1" runat="server"
    DataSourceID="SqlDataSource2"
    DataTextField="MOVIE_TITLE"
    DataValueField="MOVIE_ID"
    AppendDataBoundItems="True"
    AutoPostBack="True">
    <asp:ListItem Text="— All Movies —" Value="" />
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
    var totalBooked = 0;
    var topPct = 0;
    var showCount = 0;

    document.querySelectorAll('table tr').forEach(function (row) {
        var cells = row.querySelectorAll('td');
        if (cells.length < 5) return;
        showCount++;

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

        // Capacity (2)
        var capCell = cells[2];
        if (capCell.textContent.trim()) {
            capCell.innerHTML =
                '<div class="cap-wrap">' +
                '<span class="cap-num">' + capCell.textContent.trim() + '</span>' +
                '<span class="cap-icon">seats</span>' +
                '</div>';
        }

        // Booked Tickets (3)
        var bkCell = cells[3];
        var bkVal = parseInt(bkCell.textContent.trim(), 10) || 0;
        totalBooked += bkVal;
        bkCell.innerHTML = '<span class="booked-chip">' + bkVal + '</span>';

        // Occupancy % (4)
        var pctCell = cells[4];
        var pctVal = parseFloat(pctCell.textContent.trim()) || 0;
        if (pctVal > topPct) topPct = pctVal;

        var barCls = pctVal >= 70 ? 'occ-high' : pctVal >= 40 ? 'occ-mid' : 'occ-low';
        var pctCls = pctVal >= 70 ? 'pct-high' : pctVal >= 40 ? 'pct-mid' : 'pct-low';

        pctCell.innerHTML =
            '<div class="occ-wrap">' +
            '<div class="occ-bar-bg">' +
            '<div class="occ-bar ' + barCls + '" style="width:0%" data-width="' + Math.min(pctVal, 100) + '%"></div>' +
            '</div>' +
            '<span class="occ-pct ' + pctCls + '">' + pctVal + '%</span>' +
            '</div>';
    });

    setTimeout(function () {
        document.querySelectorAll('.occ-bar').forEach(function (bar) {
            bar.style.width = bar.getAttribute('data-width');
        });
    }, 100);

    document.getElementById('totalShows').textContent = showCount || '0';
    document.getElementById('topOcc').textContent = topPct ? topPct + '%' : '0%';
    document.getElementById('totalBooked').textContent = totalBooked || '0';
</script>
</body>
</html>

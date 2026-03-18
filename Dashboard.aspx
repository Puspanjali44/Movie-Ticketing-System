<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="Movie_Ticketing_System.Dashboard" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Movie Ticketing System — Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://fonts.googleapis.com/css2?family=Bebas+Neue&family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        :root {
            --red:        #e50914;
            --red-dark:   #b20710;
            --red-glow:   rgba(229,9,20,0.25);
            --bg:         #141414;
            --bg2:        #1f1f1f;
            --bg3:        #2a2a2a;
            --surface:    #181818;
            --border:     rgba(255,255,255,0.08);
            --text:       #e5e5e5;
            --muted:      #999;
            --white:      #ffffff;
            --c-movies:    #e50914;
            --c-shows:     #f5a623;
            --c-halls:     #27ae60;
            --c-theaters:  #2980e8;
            --c-customers: #9b59b6;
            --c-bookings:  #1abc9c;
            --c-tickets:   #e67e22;
        }
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
        html { scroll-behavior: smooth; }
        body { background: var(--bg); color: var(--text); font-family: 'Outfit', sans-serif; font-size: 15px; line-height: 1.6; min-height: 100vh; overflow-x: hidden; }

        /* NAVBAR */
        .navbar { position: sticky; top: 0; z-index: 999; background: linear-gradient(to bottom, rgba(20,20,20,1) 0%, rgba(20,20,20,0.95) 100%); backdrop-filter: blur(12px); border-bottom: 1px solid var(--border); display: flex; align-items: center; justify-content: space-between; padding: 0 4%; height: 68px; animation: slideDown .4s ease both; }
        @keyframes slideDown { from { transform: translateY(-100%); opacity: 0; } to { transform: translateY(0); opacity: 1; } }
        .navbar-brand { display: flex; align-items: center; gap: 10px; text-decoration: none; }
        .navbar-logo { font-family: 'Bebas Neue', sans-serif; font-size: 2rem; letter-spacing: 3px; color: var(--red); text-shadow: 0 0 30px var(--red-glow); }
        .navbar-logo span { color: var(--white); }
        .navbar-nav { display: flex; align-items: center; gap: 24px; list-style: none; }
        .navbar-nav a { color: var(--muted); text-decoration: none; font-size: 0.875rem; font-weight: 500; letter-spacing: 0.5px; transition: color .2s; position: relative; }
        .navbar-nav a::after { content: ''; position: absolute; bottom: -4px; left: 0; right: 0; height: 2px; background: var(--red); transform: scaleX(0); transition: transform .2s; }
        .navbar-nav a:hover, .navbar-nav a.active { color: var(--white); }
        .navbar-nav a.active::after, .navbar-nav a:hover::after { transform: scaleX(1); }

        /* MY BOOKINGS — special highlighted link */
        .navbar-nav a.nav-special {
            color: var(--white);
            background: rgba(229,9,20,0.12);
            border: 1px solid rgba(229,9,20,0.3);
            border-radius: 20px;
            padding: 4px 14px;
            font-size: 0.78rem;
            font-weight: 600;
            letter-spacing: 0.5px;
            transition: background .2s, border-color .2s;
        }
        .navbar-nav a.nav-special::after { display: none; }
        .navbar-nav a.nav-special:hover { background: rgba(229,9,20,0.25); border-color: rgba(229,9,20,0.6); }

        .navbar-right { display: flex; align-items: center; gap: 16px; }
        .avatar { width: 36px; height: 36px; border-radius: 6px; background: var(--red); display: flex; align-items: center; justify-content: center; font-weight: 700; font-size: 0.875rem; cursor: pointer; }

        /* HERO */
        .hero { position: relative; padding: 52px 4% 40px; overflow: hidden; animation: fadeUp .5s .1s ease both; }
        .hero::before { content: ''; position: absolute; inset: 0; background: radial-gradient(ellipse 60% 80% at 80% 50%, rgba(229,9,20,0.06) 0%, transparent 70%), radial-gradient(ellipse 40% 60% at 20% 50%, rgba(41,128,232,0.04) 0%, transparent 70%); pointer-events: none; }
        .hero-label { display: inline-flex; align-items: center; gap: 8px; font-size: 0.72rem; font-weight: 600; letter-spacing: 2px; text-transform: uppercase; color: var(--red); margin-bottom: 10px; }
        .hero-label::before { content: ''; display: block; width: 24px; height: 2px; background: var(--red); }
        .hero-title { font-family: 'Bebas Neue', sans-serif; font-size: clamp(2.5rem, 5vw, 4rem); letter-spacing: 4px; color: var(--white); line-height: 1; margin-bottom: 8px; }
        .hero-sub { color: var(--muted); font-size: 0.9rem; font-weight: 400; }

        /* PAGE */
        .page { padding: 0 4% 60px; }

        /* SECTION HEADER */
        .section-header { display: flex; align-items: center; gap: 12px; margin-bottom: 20px; }
        .section-title { font-family: 'Bebas Neue', sans-serif; font-size: 1.5rem; letter-spacing: 2px; color: var(--white); }
        .section-line { flex: 1; height: 1px; background: var(--border); }

        /* STAT CARDS */
        .cards-grid { display: grid; grid-template-columns: repeat(7, 1fr); gap: 14px; margin-bottom: 48px; }
        @media (max-width: 1100px) { .cards-grid { grid-template-columns: repeat(4, 1fr); } }
        @media (max-width: 700px)  { .cards-grid { grid-template-columns: repeat(2, 1fr); } }
        .card { position: relative; border-radius: 10px; padding: 22px 18px 18px; overflow: hidden; cursor: pointer; text-decoration: none; color: var(--white); transition: transform .3s cubic-bezier(.34,1.56,.64,1), box-shadow .3s; animation: fadeUp .5s ease both; }
        .card:nth-child(1){animation-delay:.05s} .card:nth-child(2){animation-delay:.10s} .card:nth-child(3){animation-delay:.15s} .card:nth-child(4){animation-delay:.20s} .card:nth-child(5){animation-delay:.25s} .card:nth-child(6){animation-delay:.30s} .card:nth-child(7){animation-delay:.35s}
        @keyframes fadeUp { from { opacity: 0; transform: translateY(24px); } to { opacity: 1; transform: translateY(0); } }
        .card::before { content: ''; position: absolute; inset: 0; background: rgba(255,255,255,0); transition: background .3s; }
        .card:hover { transform: translateY(-6px) scale(1.02); }
        .card:hover::before { background: rgba(255,255,255,0.06); }
        .card::after { content: ''; position: absolute; top: 0; left: 0; right: 0; height: 3px; background: rgba(255,255,255,0.4); border-radius: 10px 10px 0 0; }
        .card-movies    { background: linear-gradient(145deg, #c0392b 0%, #922b21 100%); box-shadow: 0 8px 32px rgba(192,57,43,.3); }
        .card-shows     { background: linear-gradient(145deg, #d68910 0%, #9a6007 100%); box-shadow: 0 8px 32px rgba(214,137,16,.3); }
        .card-halls     { background: linear-gradient(145deg, #1e8449 0%, #145a32 100%); box-shadow: 0 8px 32px rgba(30,132,73,.3); }
        .card-theaters  { background: linear-gradient(145deg, #1a5276 0%, #154360 100%); box-shadow: 0 8px 32px rgba(26,82,118,.3); }
        .card-customers { background: linear-gradient(145deg, #7d3c98 0%, #6c3483 100%); box-shadow: 0 8px 32px rgba(125,60,152,.3); }
        .card-bookings  { background: linear-gradient(145deg, #117a65 0%, #0e6655 100%); box-shadow: 0 8px 32px rgba(17,122,101,.3); }
        .card-tickets   { background: linear-gradient(145deg, #ba4a00 0%, #935116 100%); box-shadow: 0 8px 32px rgba(186,74,0,.3); }
        .card-icon { font-size: 2rem; opacity: .22; position: absolute; right: 12px; top: 12px; line-height: 1; }
        .card-count { font-family: 'Bebas Neue', sans-serif; font-size: 3.2rem; line-height: 1; margin-bottom: 4px; position: relative; z-index: 1; }
        .card-label { font-size: 0.72rem; font-weight: 600; letter-spacing: 1.5px; text-transform: uppercase; opacity: .85; position: relative; z-index: 1; }
        .card-footer { margin-top: 14px; padding-top: 10px; border-top: 1px solid rgba(255,255,255,0.15); font-size: 0.7rem; font-weight: 500; letter-spacing: .5px; opacity: .7; display: flex; align-items: center; gap: 4px; position: relative; z-index: 1; }

        /* QUICK LINK CARD — My Bookings */
        .card-report { background: linear-gradient(145deg, #1a1a2e 0%, #16213e 100%); border: 1px solid rgba(229,9,20,0.3); box-shadow: 0 8px 32px rgba(229,9,20,.15); }

        /* CHARTS */
        .charts-row { display: grid; grid-template-columns: 3fr 2fr; gap: 20px; margin-bottom: 48px; }
        @media (max-width: 860px) { .charts-row { grid-template-columns: 1fr; } }
        .chart-card { background: var(--surface); border: 1px solid var(--border); border-radius: 12px; padding: 24px 24px 20px; animation: fadeUp .5s .3s ease both; position: relative; overflow: hidden; }
        .chart-card::before { content: ''; position: absolute; top: 0; left: 0; right: 0; height: 3px; background: linear-gradient(90deg, var(--red), transparent); }
        .chart-label { font-size: 0.72rem; font-weight: 600; letter-spacing: 2px; text-transform: uppercase; color: var(--red); margin-bottom: 6px; }
        .chart-title { font-size: 1rem; font-weight: 600; color: var(--white); margin-bottom: 20px; }

        /* TABLE */
        .table-card { background: var(--surface); border: 1px solid var(--border); border-radius: 12px; overflow: hidden; animation: fadeUp .5s .4s ease both; }
        .table-card-header { padding: 20px 24px 16px; border-bottom: 1px solid var(--border); display: flex; align-items: center; justify-content: space-between; }
        .table-card-header .chart-title { margin-bottom: 0; }
        .badge-live { display: inline-flex; align-items: center; gap: 6px; font-size: 0.7rem; font-weight: 600; letter-spacing: 1px; color: var(--red); background: var(--red-glow); border: 1px solid rgba(229,9,20,0.3); padding: 4px 10px; border-radius: 20px; }
        .badge-live::before { content: ''; width: 6px; height: 6px; border-radius: 50%; background: var(--red); animation: pulse 1.5s infinite; }
        @keyframes pulse { 0%,100%{opacity:1;transform:scale(1)} 50%{opacity:.5;transform:scale(1.4)} }
        .table-wrap { overflow-x: auto; }
        table { width: 100%; border-collapse: collapse; font-size: 0.875rem; }
        table th { background: var(--bg3); color: var(--muted); font-size: 0.7rem; font-weight: 600; letter-spacing: 1.5px; text-transform: uppercase; padding: 12px 20px; text-align: left; border-bottom: 1px solid var(--border); }
        table td { padding: 14px 20px; border-bottom: 1px solid var(--border); color: var(--text); transition: background .15s; }
        table tr:last-child td { border-bottom: none; }
        table tr:hover td { background: rgba(255,255,255,0.03); }
        table td:first-child { font-weight: 600; color: var(--white); font-variant-numeric: tabular-nums; }
        .status { display: inline-block; padding: 3px 12px; border-radius: 20px; font-size: 0.7rem; font-weight: 600; letter-spacing: .5px; }
        .status-confirmed { background: rgba(39,174,96,.15);  color: #2ecc71; border: 1px solid rgba(46,204,113,.25); }
        .status-pending   { background: rgba(241,196,15,.12); color: #f1c40f; border: 1px solid rgba(241,196,15,.25); }
        .status-cancelled { background: rgba(229,9,20,.12);   color: #e50914; border: 1px solid rgba(229,9,20,.25); }

        ::-webkit-scrollbar { width: 6px; height: 6px; }
        ::-webkit-scrollbar-track { background: var(--bg2); }
        ::-webkit-scrollbar-thumb { background: #444; border-radius: 3px; }
        ::-webkit-scrollbar-thumb:hover { background: #666; }
    </style>
</head>
<body>
<form id="form1" runat="server">

    <!-- NAVBAR -->
    <nav class="navbar">
        <a href="Dashboard.aspx" class="navbar-brand">
            <span class="navbar-logo">CINE<span>TICK</span></span>
        </a>
        <ul class="navbar-nav">
            <li><a href="Dashboard.aspx" class="active">Dashboard</a></li>
            <li><a href="Customer.aspx">Customers</a></li>
            <li><a href="Theater.aspx">Theaters</a></li>
            <li><a href="hall.aspx">Halls</a></li>
            <li><a href="show.aspx">Shows</a></li>
            <li><a href="movie.aspx">Movies</a></li>
        
            <li><a href="Ticket.aspx">Tickets</a></li>
            
            <!-- ✅ NEW LINK -->
            <li><a href="UserCustomer.aspx"> My Bookings</a></li>
            <li><a href="TCHM.aspx"> Schedule</a></li>
            <li><a href="MovieTh.aspx"> Occupancy</a></li>
            
        </ul>
        <div class="navbar-right">
            <div class="avatar">A</div>
        </div>
    </nav>

    <!-- HERO -->
    <div class="hero">
        <div class="hero-label">Live Overview</div>
        <h1 class="hero-title">Dashboard</h1>
        <p class="hero-sub">Movie Ticketing System &mdash; Real-time statistics</p>
    </div>

    <div class="page">

        <!-- STAT CARDS -->
        <div class="section-header">
            <span class="section-title">Statistics</span>
            <div class="section-line"></div>
        </div>

        <div class="cards-grid">

            <a href="movie.aspx" class="card card-movies">
                <span class="card-icon">🎬</span>
                <div class="card-count"><asp:Label ID="lblMovies" runat="server" Text="0" /></div>
                <div class="card-label">Movies</div>
                <div class="card-footer">View all &rarr;</div>
            </a>

            <a href="show.aspx" class="card card-shows">
                <span class="card-icon">📅</span>
                <div class="card-count"><asp:Label ID="lblShows" runat="server" Text="0" /></div>
                <div class="card-label">Shows</div>
                <div class="card-footer">View all &rarr;</div>
            </a>

            <a href="hall.aspx" class="card card-halls">
                <span class="card-icon">🏟️</span>
                <div class="card-count"><asp:Label ID="lblHalls" runat="server" Text="0" /></div>
                <div class="card-label">Halls</div>
                <div class="card-footer">View all &rarr;</div>
            </a>

            <a href="Theater.aspx" class="card card-theaters">
                <span class="card-icon">🎭</span>
                <div class="card-count"><asp:Label ID="lblTheaters" runat="server" Text="0" /></div>
                <div class="card-label">Theaters</div>
                <div class="card-footer">View all &rarr;</div>
            </a>

            <a href="Customer.aspx" class="card card-customers">
                <span class="card-icon">👤</span>
                <div class="card-count"><asp:Label ID="lblCustomers" runat="server" Text="0" /></div>
                <div class="card-label">Customers</div>
                <div class="card-footer">View all &rarr;</div>
            </a>

            <a href="booking.aspx" class="card card-bookings">
                <span class="card-icon">🎟️</span>
                <div class="card-count"><asp:Label ID="lblBookings" runat="server" Text="0" /></div>
                <div class="card-label">Bookings</div>
                <div class="card-footer">View all &rarr;</div>
            </a>

            <a href="ticket.aspx" class="card card-tickets">
                <span class="card-icon">🏷️</span>
                <div class="card-count"><asp:Label ID="lblTickets" runat="server" Text="0" /></div>
                <div class="card-label">Tickets</div>
                <div class="card-footer">View all &rarr;</div>
            </a>

        </div>

        <!-- QUICK LINKS ROW -->
        <div class="section-header">
            <span class="section-title">Quick Access</span>
            <div class="section-line"></div>
        </div>

        <div style="margin-bottom:48px;">
            <a href="UserCustomer.aspx" class="card card-report" style="display:inline-flex; align-items:center; gap:16px; padding:20px 28px; border-radius:12px; max-width:360px; text-decoration:none;">
                <span style="font-size:2.2rem;">🎟</span>
                <div>
                    <div style="font-family:'Bebas Neue',sans-serif; font-size:1.4rem; letter-spacing:2px; color:#fff; line-height:1;">My Bookings Report</div>
                    <div style="font-size:0.78rem; color:#aaa; margin-top:4px;">Full customer · booking · ticket · movie view</div>
                </div>
                <span style="margin-left:auto; color:var(--red); font-size:1.2rem;">›</span>
            </a>
        </div>

        <!-- CHARTS -->
        <div class="section-header">
            <span class="section-title">Data Visualization</span>
            <div class="section-line"></div>
        </div>

        <div class="charts-row">
            <div class="chart-card">
                <div class="chart-label">Analytics</div>
                <div class="chart-title">Bookings per Movie</div>
                <canvas id="bookingsChart" height="130"></canvas>
            </div>
            <div class="chart-card">
                <div class="chart-label">Distribution</div>
                <div class="chart-title">Tickets by Hall</div>
                <canvas id="hallChart" height="130"></canvas>
            </div>
        </div>

        <!-- RECENT BOOKINGS -->
        <div class="section-header">
            <span class="section-title">Recent Bookings</span>
            <div class="section-line"></div>
        </div>

        <div class="table-card">
            <div class="table-card-header">
                <div class="chart-title">Latest Transactions</div>
                <span class="badge-live">LIVE</span>
            </div>
            <div class="table-wrap">
                <asp:GridView ID="gvRecentBookings" runat="server"
                    AutoGenerateColumns="False"
                    GridLines="None"
                    EmptyDataText="No recent bookings found.">
                    <Columns>
                        <asp:BoundField DataField="BOOKING_ID"    HeaderText="Booking #" />
                        <asp:BoundField DataField="CUSTOMER_NAME" HeaderText="Customer"  />
                        <asp:BoundField DataField="MOVIE_NAME"    HeaderText="Movie"     />
                        <asp:BoundField DataField="SHOW_DATE"     HeaderText="Show Date" />
                        <asp:BoundField DataField="TOTAL_AMOUNT"  HeaderText="Amount"    />
                        <asp:BoundField DataField="STATUS"        HeaderText="Status"    />
                    </Columns>
                </asp:GridView>
            </div>
        </div>

    </div>

    <asp:HiddenField ID="hfBookingLabels" runat="server" />
    <asp:HiddenField ID="hfBookingCounts" runat="server" />
    <asp:HiddenField ID="hfHallLabels"    runat="server" />
    <asp:HiddenField ID="hfHallCounts"    runat="server" />

</form>

<script>
    function parse(id) {
        var el = document.getElementById(id);
        if (!el || !el.value) return [];
        try { return JSON.parse(el.value); } catch (e) { return []; }
    }
    var PALETTE = ['#e50914', '#f5a623', '#27ae60', '#2980e8', '#9b59b6', '#1abc9c', '#e67e22'];

    var bLabels = parse('<%= hfBookingLabels.ClientID %>');
    var bCounts = parse('<%= hfBookingCounts.ClientID %>');
    new Chart(document.getElementById('bookingsChart'), {
        type: 'bar',
        data: { labels: bLabels.length ? bLabels : ['No data'], datasets: [{ label: 'Bookings', data: bCounts.length ? bCounts : [0], backgroundColor: PALETTE, borderRadius: 6, borderSkipped: false }] },
        options: { responsive: true, plugins: { legend: { display: false }, tooltip: { backgroundColor: '#1f1f1f', borderColor: 'rgba(255,255,255,0.1)', borderWidth: 1, titleColor: '#fff', bodyColor: '#999' } }, scales: { x: { ticks: { color: '#666', font: { size: 11 } }, grid: { display: false } }, y: { ticks: { color: '#666', font: { size: 11 } }, grid: { color: 'rgba(255,255,255,0.05)' }, beginAtZero: true } } }
    });

    var hLabels = parse('<%= hfHallLabels.ClientID %>');
    var hCounts = parse('<%= hfHallCounts.ClientID %>');
    new Chart(document.getElementById('hallChart'), {
        type: 'doughnut',
        data: { labels: hLabels.length ? hLabels : ['No data'], datasets: [{ data: hCounts.length ? hCounts : [1], backgroundColor: PALETTE, borderWidth: 3, borderColor: '#181818', hoverOffset: 6 }] },
        options: { responsive: true, cutout: '68%', plugins: { legend: { position: 'bottom', labels: { color: '#999', font: { size: 11 }, padding: 14, usePointStyle: true, pointStyleWidth: 8 } }, tooltip: { backgroundColor: '#1f1f1f', borderColor: 'rgba(255,255,255,0.1)', borderWidth: 1, titleColor: '#fff', bodyColor: '#999' } } }
    });

    document.querySelectorAll('table td:last-child').forEach(function (td) {
        var v = td.textContent.trim().toLowerCase();
        var cls = v === 'confirmed' ? 'status-confirmed' : v === 'pending' ? 'status-pending' : v === 'cancelled' ? 'status-cancelled' : '';
        if (cls) td.innerHTML = '<span class="status ' + cls + '">' + td.textContent.trim() + '</span>';
    });
</script>
</body>
</html>

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserCustomer.aspx.cs" Inherits="Movie_Ticketing_System.UserCustomer" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Customer Bookings — CineTick</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://fonts.googleapis.com/css2?family=Bebas+Neue&family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
    <style>
        :root {
            --red:       #e50914;
            --teal:      #16a085;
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
        .avatar { width: 36px; height: 36px; border-radius: 6px; background: var(--red); display: flex; align-items: center; justify-content: center; font-weight: 700; font-size: 0.875rem; }

        /* HERO */
        .hero { padding: 48px 4% 32px; position: relative; overflow: hidden; }
        .hero::before { content: ''; position: absolute; inset: 0; background: radial-gradient(ellipse 50% 100% at 90% 50%, rgba(22,160,133,0.06) 0%, transparent 70%); pointer-events: none; }
        .hero-label { display: inline-flex; align-items: center; gap: 8px; font-size: 0.72rem; font-weight: 600; letter-spacing: 2px; text-transform: uppercase; color: var(--teal); margin-bottom: 10px; }
        .hero-label::before { content: ''; display: block; width: 24px; height: 2px; background: var(--teal); }
        .hero-title { font-family: 'Bebas Neue', sans-serif; font-size: clamp(2.2rem, 4vw, 3.5rem); letter-spacing: 4px; color: var(--white); line-height: 1; margin-bottom: 8px; }
        .hero-sub { color: var(--muted); font-size: 0.875rem; }

        /* PAGE */
        .page { padding: 0 4% 60px; }

        /* SUMMARY STRIP */
        .summary-row { display: flex; gap: 14px; margin-bottom: 28px; flex-wrap: wrap; animation: fadeUp .35s ease both; }
        .summary-chip { background: var(--surface); border: 1px solid var(--border); border-radius: 10px; padding: 14px 22px; min-width: 140px; }
        .summary-chip .sc-num { font-family: 'Bebas Neue', sans-serif; font-size: 2rem; color: var(--teal); line-height: 1; }
        .summary-chip .sc-lbl { font-size: 0.7rem; font-weight: 600; letter-spacing: 1.5px; text-transform: uppercase; color: var(--muted); margin-top: 2px; }

        /* FILTER ROW */
        .filter-row { display: flex; align-items: center; gap: 12px; margin-bottom: 20px; animation: fadeUp .35s ease both; }
        .filter-label { font-size: 0.72rem; font-weight: 600; letter-spacing: 1px; text-transform: uppercase; color: var(--muted); white-space: nowrap; }
        select {
            background: var(--bg3); border: 1px solid var(--border); border-radius: 8px;
            color: var(--white); font-family: 'Outfit', sans-serif; font-size: 0.875rem;
            padding: 9px 36px 9px 14px; outline: none; cursor: pointer;
            transition: border-color .2s, box-shadow .2s; min-width: 220px;
            appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 12 12'%3E%3Cpath fill='%23888' d='M6 8L1 3h10z'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 14px center;
        }
        select:focus { border-color: var(--teal); box-shadow: 0 0 0 3px rgba(22,160,133,0.2); }

        /* TABLE CARD */
        .table-card { background: var(--surface); border: 1px solid var(--border); border-radius: 12px; overflow: hidden; animation: fadeUp .4s .05s ease both; }
        .table-card-header { padding: 18px 24px 16px; border-bottom: 1px solid var(--border); display: flex; align-items: center; justify-content: space-between; position: relative; }
        .table-card-header::before { content: ''; position: absolute; top: 0; left: 0; right: 0; height: 3px; background: linear-gradient(90deg, var(--teal), transparent); }
        .card-section-title { font-size: 0.72rem; font-weight: 600; letter-spacing: 2px; text-transform: uppercase; color: var(--teal); margin-bottom: 2px; }
        .card-title { font-size: 1rem; font-weight: 600; color: var(--white); }

        /* LIVE badge */
        .badge-live { display: inline-flex; align-items: center; gap: 6px; font-size: 0.7rem; font-weight: 600; letter-spacing: 1px; color: var(--teal); background: rgba(22,160,133,0.1); border: 1px solid rgba(22,160,133,0.3); padding: 4px 10px; border-radius: 20px; }
        .badge-live::before { content: ''; width: 6px; height: 6px; border-radius: 50%; background: var(--teal); animation: pulse 1.5s infinite; }
        @keyframes pulse { 0%,100%{opacity:1;transform:scale(1)} 50%{opacity:.5;transform:scale(1.4)} }

        /* TABLE */
        .table-wrap { overflow-x: auto; }
        table { width: 100%; border-collapse: collapse; font-size: 0.875rem; }
        table th { background: var(--bg3); color: var(--muted); font-size: 0.7rem; font-weight: 600; letter-spacing: 1.5px; text-transform: uppercase; padding: 12px 20px; text-align: left; border-bottom: 1px solid var(--border); white-space: nowrap; }
        table td { padding: 13px 20px; border-bottom: 1px solid var(--border); color: var(--text); vertical-align: middle; white-space: nowrap; }
        table tr:last-child td { border-bottom: none; }
        table tr:hover td { background: rgba(255,255,255,0.03); }

        /* Badges */
        .cust-id    { font-family: monospace; font-size: 0.78rem; font-weight: 700; color: #c39bd3; background: rgba(142,68,173,0.1); border: 1px solid rgba(142,68,173,0.2); border-radius: 6px; padding: 3px 10px; }
        .name-wrap  { display: inline-flex; align-items: center; gap: 8px; }
        .av-initial { display: inline-flex; align-items: center; justify-content: center; width: 28px; height: 28px; border-radius: 6px; background: rgba(22,160,133,0.15); border: 1px solid rgba(22,160,133,0.25); color: #4ecdc4; font-weight: 700; font-size: 0.78rem; flex-shrink: 0; }
        .email-wrap { display: inline-flex; align-items: center; gap: 5px; color: var(--muted); font-size: 0.8rem; }
        .email-wrap::before { content: '✉'; font-size: 0.7rem; }
        .booking-chip { font-family: monospace; font-size: 0.78rem; font-weight: 700; color: #4ecdc4; background: rgba(22,160,133,0.1); border: 1px solid rgba(22,160,133,0.2); border-radius: 6px; padding: 3px 10px; }
        .ticket-code { font-family: monospace; font-size: 0.78rem; font-weight: 700; color: #e67e22; background: rgba(230,126,34,0.1); border: 1px dashed rgba(230,126,34,0.3); border-radius: 6px; padding: 3px 10px; }
        .seat-badge { display: inline-flex; align-items: center; justify-content: center; min-width: 40px; height: 30px; background: var(--bg3); border: 1px solid rgba(255,255,255,0.12); border-radius: 8px; font-weight: 700; font-size: 0.85rem; color: var(--white); letter-spacing: 1px; }
        .movie-title { color: var(--white); font-weight: 500; display: inline-flex; align-items: center; gap: 6px; }
        .movie-title::before { content: '🎬'; font-size: 0.8rem; }
        .date-badge { display: inline-flex; align-items: center; gap: 5px; background: rgba(41,128,232,.1); color: #6ab0f5; border: 1px solid rgba(41,128,232,.2); border-radius: 20px; padding: 3px 12px; font-size: 0.75rem; font-weight: 600; }
        .date-badge::before { content: '📅'; font-size: 0.7rem; }
        .method-cash    { background: rgba(241,196,15,.12); color: #f1c40f; border: 1px solid rgba(241,196,15,.25); display:inline-flex; align-items:center; gap:5px; padding:3px 12px; border-radius:20px; font-size:0.75rem; font-weight:600; }
        .method-card    { background: rgba(41,128,232,.12); color: #4a9eff; border: 1px solid rgba(41,128,232,.25); display:inline-flex; align-items:center; gap:5px; padding:3px 12px; border-radius:20px; font-size:0.75rem; font-weight:600; }
        .method-online  { background: rgba(155,89,182,.12); color: #c39bd3; border: 1px solid rgba(155,89,182,.25); display:inline-flex; align-items:center; gap:5px; padding:3px 12px; border-radius:20px; font-size:0.75rem; font-weight:600; }
        .method-upi     { background: rgba(22,160,133,.12); color: #4ecdc4; border: 1px solid rgba(22,160,133,.25); display:inline-flex; align-items:center; gap:5px; padding:3px 12px; border-radius:20px; font-size:0.75rem; font-weight:600; }
        .method-na      { background: rgba(255,255,255,.04); color: #555;  border: 1px solid rgba(255,255,255,.08); display:inline-flex; align-items:center; gap:5px; padding:3px 12px; border-radius:20px; font-size:0.75rem; font-weight:600; }
        .method-default { background: rgba(255,255,255,.06); color: #aaa;  border: 1px solid rgba(255,255,255,.1);  display:inline-flex; align-items:center; gap:5px; padding:3px 12px; border-radius:20px; font-size:0.75rem; font-weight:600; }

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
                       <li><a href="Dashboard.aspx" >Dashboard</a></li>
<li><a href="Customer.aspx">Customers</a></li>
<li><a href="Theater.aspx">Theaters</a></li>
<li><a href="hall.aspx">Halls</a></li>
<li><a href="show.aspx">Shows</a></li>
<li><a href="movie.aspx">Movies</a></li>
       
<li><a href="Ticket.aspx">Tickets</a></li>

<!-- ✅ NEW LINK -->
<li><a href="UserCustomer.aspx" class="active"> My Bookings</a></li>
<li><a href="TCHM.aspx"> Schedule</a></li>
<li><a href="MovieTh.aspx"> Occupancy</a></li>
        </ul>
        <div class="avatar">A</div>
    </nav>

    <!-- HERO -->
    <div class="hero">
        <div class="hero-label">Full Report</div>
        <h1 class="hero-title">Customer Bookings</h1>
        <p class="hero-sub">Complete view — customers, bookings, tickets, movies, show dates &amp; payments</p>
    </div>

    <div class="page">

        <!-- SqlDataSources — unchanged -->
       <asp:SqlDataSource ID="SqlDataSource1" runat="server"
    ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
    ProviderName="Oracle.ManagedDataAccess.Client"
    SelectCommand="
SELECT
    c.CUSTOMER_ID,
    c.CUSTOMER_NAME,
    c.CUSTOMER_EMAIL,
    b.BOOKING_ID,
    t.TICKET_ID,
    t.SEATNUMBER,
    m.MOVIE_TITLE,
    s.SHOW_DATE,
    NVL(p.PAYMENT_METHOD, 'N/A') AS PAYMENT_METHOD
FROM CUSTOMER c
JOIN BOOKING b ON c.CUSTOMER_ID = b.CUSTOMER_ID
JOIN TICKET t ON b.BOOKING_ID = t.BOOKING_ID
JOIN &quot;SHOW&quot; s ON t.SHOW_ID = s.SHOW_ID
JOIN MOVIE m ON s.MOVIE_ID = m.MOVIE_ID
LEFT JOIN PAYMENT p ON t.TICKET_ID = p.TICKET_ID
WHERE (:CUSTOMER_ID = 'ALL' OR c.CUSTOMER_ID = :CUSTOMER_ID)">

    <SelectParameters>
        <asp:ControlParameter 
            Name="CUSTOMER_ID"
            ControlID="DropDownList1"
            PropertyName="SelectedValue"
            Type="String" />
    </SelectParameters>

</asp:SqlDataSource>

        <asp:SqlDataSource ID="SqlDataSource2" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="Oracle.ManagedDataAccess.Client"
            SelectCommand="SELECT CUSTOMER_ID, CUSTOMER_NAME FROM CUSTOMER">
        </asp:SqlDataSource>

        <!-- SUMMARY CHIPS -->
        <div class="summary-row">
            <div class="summary-chip">
                <div class="sc-num" id="totalRows">—</div>
                <div class="sc-lbl">Total Records</div>
            </div>
            <div class="summary-chip">
                <div class="sc-num" id="uniqueCustomers">—</div>
                <div class="sc-lbl">Customers</div>
            </div>
            <div class="summary-chip">
                <div class="sc-num" id="uniqueMovies">—</div>
                <div class="sc-lbl">Movies</div>
            </div>
            <div class="summary-chip">
                <div class="sc-num" id="paidCount">—</div>
                <div class="sc-lbl">Paid Tickets</div>
            </div>
        </div>

        <!-- TABLE CARD -->
        <div class="table-card">
            <div class="table-card-header">
                <div>
                    <div class="card-section-title">Report</div>
                    <div class="card-title">All Customer Bookings</div>
                </div>
                <span class="badge-live">LIVE</span>
            </div>

            <!-- FILTER DROPDOWN — styled -->
            <div style="padding: 14px 24px; border-bottom: 1px solid var(--border); background: var(--bg2);">
                <div class="filter-row">
                    <span class="filter-label">Filter by Customer</span>
                  <asp:DropDownList ID="DropDownList1" runat="server"
    DataSourceID="SqlDataSource2"
    DataTextField="CUSTOMER_NAME"
    DataValueField="CUSTOMER_ID"
    AppendDataBoundItems="True"
    AutoPostBack="True">

    <asp:ListItem Text="— All Customers —" Value="ALL" Selected="True" />

</asp:DropDownList>
                </div>
            </div>

            <div class="table-wrap">
                <asp:GridView ID="GridView1" runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="TICKET_ID"
                    DataSourceID="SqlDataSource1"
                    GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="CUSTOMER_ID"    HeaderText="Customer ID" />
                        <asp:BoundField DataField="CUSTOMER_NAME"  HeaderText="Name" />
                        <asp:BoundField DataField="CUSTOMER_EMAIL" HeaderText="Email" />
                        <asp:BoundField DataField="BOOKING_ID"     HeaderText="Booking ID" />
                        <asp:BoundField DataField="TICKET_ID"      HeaderText="Ticket ID" />
                        <asp:BoundField DataField="SEATNUMBER"     HeaderText="Seat" />
                        <asp:BoundField DataField="MOVIE_TITLE"    HeaderText="Movie" />
                        <asp:BoundField DataField="SHOW_DATE"      HeaderText="Show Date" />
                        <asp:BoundField DataField="PAYMENT_METHOD" HeaderText="Payment" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>

    </div>
</form>

<script>
    var customers = new Set();
    var movies = new Set();
    var rowCount = 0;
    var paidCount = 0;

    document.querySelectorAll('table tr').forEach(function (row) {
        var cells = row.querySelectorAll('td');
        if (cells.length < 9) return;
        rowCount++;

        // Customer ID (0)
        var cidCell = cells[0]; var cidVal = cidCell.textContent.trim();
        customers.add(cidVal);
        if (cidVal) cidCell.innerHTML = '<span class="cust-id">' + cidVal + '</span>';

        // Name (1)
        var nameCell = cells[1]; var name = nameCell.textContent.trim();
        if (name) nameCell.innerHTML = '<span class="name-wrap"><span class="av-initial">' + name.charAt(0).toUpperCase() + '</span>' + name + '</span>';

        // Email (2)
        var emailCell = cells[2];
        if (emailCell.textContent.trim()) emailCell.innerHTML = '<span class="email-wrap">' + emailCell.textContent.trim() + '</span>';

        // Booking ID (3)
        var bkCell = cells[3];
        if (bkCell.textContent.trim()) bkCell.innerHTML = '<span class="booking-chip">' + bkCell.textContent.trim() + '</span>';

        // Ticket ID (4)
        var tkCell = cells[4];
        if (tkCell.textContent.trim()) tkCell.innerHTML = '<span class="ticket-code">🎟 ' + tkCell.textContent.trim() + '</span>';

        // Seat (5)
        var seatCell = cells[5];
        if (seatCell.textContent.trim()) seatCell.innerHTML = '<span class="seat-badge">' + seatCell.textContent.trim() + '</span>';

        // Movie (6)
        var movieCell = cells[6]; var movieVal = movieCell.textContent.trim();
        movies.add(movieVal);
        if (movieVal) movieCell.innerHTML = '<span class="movie-title">' + movieVal + '</span>';

        // Show Date (7)
        var dateCell = cells[7];
        if (dateCell.textContent.trim()) dateCell.innerHTML = '<span class="date-badge">' + dateCell.textContent.trim() + '</span>';

        // Payment Method (8)
        var pmCell = cells[8]; var pm = pmCell.textContent.trim().toLowerCase();
        if (pm && pm !== 'n/a') paidCount++;
        var pmCls = pm === 'n/a' ? 'method-na' : pm.includes('cash') ? 'method-cash' : pm.includes('card') ? 'method-card' : pm.includes('upi') ? 'method-upi' : pm.includes('online') ? 'method-online' : 'method-default';
        var pmIcon = pm === 'n/a' ? '—' : pm.includes('cash') ? '💵' : pm.includes('card') ? '💳' : pm.includes('upi') ? '📱' : pm.includes('online') ? '🌐' : '💰';
        if (pmCell.textContent.trim()) pmCell.innerHTML = '<span class="' + pmCls + '">' + pmIcon + ' ' + pmCell.textContent.trim() + '</span>';
    });

    document.getElementById('totalRows').textContent = rowCount || '0';
    document.getElementById('uniqueCustomers').textContent = customers.size || '0';
    document.getElementById('uniqueMovies').textContent = movies.size || '0';
    document.getElementById('paidCount').textContent = paidCount || '0';
</script>
</body>
</html>

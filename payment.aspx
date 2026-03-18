<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="payment.aspx.cs" Inherits="Movie_Ticketing_System.payment" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Payments — CineTick</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://fonts.googleapis.com/css2?family=Bebas+Neue&family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
    <style>
        :root {
            --red:        #e50914;
            --green:      #27ae60;
            --green-dark: #1e8449;
            --green-glow: rgba(39,174,96,0.2);
            --bg:         #141414;
            --bg2:        #1f1f1f;
            --bg3:        #2a2a2a;
            --surface:    #181818;
            --border:     rgba(255,255,255,0.08);
            --text:       #e5e5e5;
            --muted:      #888;
            --white:      #ffffff;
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
        .hero::before { content: ''; position: absolute; inset: 0; background: radial-gradient(ellipse 50% 100% at 90% 50%, rgba(39,174,96,0.06) 0%, transparent 70%); pointer-events: none; }
        .hero-label { display: inline-flex; align-items: center; gap: 8px; font-size: 0.72rem; font-weight: 600; letter-spacing: 2px; text-transform: uppercase; color: var(--green); margin-bottom: 10px; }
        .hero-label::before { content: ''; display: block; width: 24px; height: 2px; background: var(--green); }
        .hero-title { font-family: 'Bebas Neue', sans-serif; font-size: clamp(2.2rem, 4vw, 3.5rem); letter-spacing: 4px; color: var(--white); line-height: 1; margin-bottom: 8px; }
        .hero-sub { color: var(--muted); font-size: 0.875rem; }

        /* PAGE */
        .page { padding: 0 4% 60px; }

        /* INSERT CARD */
        .insert-card { background: var(--surface); border: 1px solid var(--border); border-radius: 12px; overflow: hidden; margin-bottom: 28px; animation: fadeUp .4s ease both; }
        .insert-card-header { padding: 18px 24px; border-bottom: 1px solid var(--border); position: relative; }
        .insert-card-header::before { content: ''; position: absolute; top: 0; left: 0; right: 0; height: 3px; background: linear-gradient(90deg, var(--green), transparent); }
        .card-section-title { font-size: 0.72rem; font-weight: 600; letter-spacing: 2px; text-transform: uppercase; color: var(--green); margin-bottom: 2px; }
        .card-title { font-size: 1rem; font-weight: 600; color: var(--white); }
        .insert-card-body { padding: 24px; }

        .fv-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(185px, 1fr)); gap: 16px; margin-bottom: 20px; }
        .fv-field label { display: block; font-size: 0.72rem; font-weight: 600; letter-spacing: 1px; text-transform: uppercase; color: var(--muted); margin-bottom: 6px; }
        .fv-field input[type=text], .fv-field input { width: 100%; background: var(--bg3); border: 1px solid var(--border); border-radius: 8px; color: var(--white); font-family: 'Outfit', sans-serif; font-size: 0.9rem; padding: 10px 14px; outline: none; transition: border-color .2s, box-shadow .2s; }
        .fv-field input:focus { border-color: var(--green); box-shadow: 0 0 0 3px var(--green-glow); }
        .fv-field .hint { font-size: 0.68rem; color: var(--muted); margin-top: 5px; }

        .btn-insert { background: var(--green); color: var(--white); border: none; border-radius: 8px; padding: 10px 24px; font-family: 'Outfit', sans-serif; font-size: 0.875rem; font-weight: 600; cursor: pointer; transition: background .2s, transform .15s; text-decoration: none; display: inline-block; }
        .btn-insert:hover { background: var(--green-dark); transform: translateY(-1px); }
        .btn-cancel { background: var(--bg3); color: var(--muted); border: 1px solid var(--border); border-radius: 8px; padding: 10px 20px; font-family: 'Outfit', sans-serif; font-size: 0.875rem; font-weight: 500; cursor: pointer; margin-left: 8px; transition: background .2s, color .2s; text-decoration: none; display: inline-block; }
        .btn-cancel:hover { background: var(--bg2); color: var(--white); }
        .btn-new { background: transparent; border: 1px solid var(--green); color: var(--green); border-radius: 8px; padding: 9px 20px; font-family: 'Outfit', sans-serif; font-size: 0.875rem; font-weight: 600; cursor: pointer; transition: background .2s, color .2s; text-decoration: none; display: inline-block; }
        .btn-new:hover { background: var(--green); color: var(--white); }

        /* TABLE CARD */
        .table-card { background: var(--surface); border: 1px solid var(--border); border-radius: 12px; overflow: hidden; animation: fadeUp .4s .1s ease both; }
        .table-card-header { padding: 18px 24px 16px; border-bottom: 1px solid var(--border); display: flex; align-items: center; justify-content: space-between; position: relative; }
        .table-card-header::before { content: ''; position: absolute; top: 0; left: 0; right: 0; height: 3px; background: linear-gradient(90deg, var(--green), transparent); }
        .table-wrap { overflow-x: auto; }

        table { width: 100%; border-collapse: collapse; font-size: 0.875rem; }
        table th { background: var(--bg3); color: var(--muted); font-size: 0.7rem; font-weight: 600; letter-spacing: 1.5px; text-transform: uppercase; padding: 12px 20px; text-align: left; border-bottom: 1px solid var(--border); white-space: nowrap; }
        table td { padding: 14px 20px; border-bottom: 1px solid var(--border); color: var(--text); vertical-align: middle; white-space: nowrap; }
        table tr:last-child td { border-bottom: none; }
        table tr:hover td { background: rgba(255,255,255,0.03); }
        table a { color: var(--muted); font-size: 0.75rem; font-weight: 600; text-decoration: none; padding: 4px 10px; border-radius: 6px; border: 1px solid var(--border); margin-right: 4px; transition: color .2s, background .2s; display: inline-block; }
        table a:hover { color: var(--white); background: var(--bg3); }

        /* PAYMENT ID */
        .pay-id { font-family: monospace; font-size: 0.8rem; font-weight: 700; color: #52d68a; background: rgba(39,174,96,0.1); border: 1px solid rgba(39,174,96,0.2); border-radius: 6px; padding: 3px 10px; }

        /* TICKET ID ref */
        .ref-chip { font-family: monospace; font-size: 0.78rem; font-weight: 600; color: #e67e22; background: rgba(230,126,34,0.08); border: 1px solid rgba(230,126,34,0.2); border-radius: 6px; padding: 3px 10px; }

        /* STATUS badges */
        .status-success  { background: rgba(39,174,96,.15);   color: #2ecc71; border: 1px solid rgba(46,204,113,.25); display:inline-block; padding:3px 12px; border-radius:20px; font-size:0.72rem; font-weight:600; }
        .status-pending  { background: rgba(241,196,15,.12);  color: #f1c40f; border: 1px solid rgba(241,196,15,.25); display:inline-block; padding:3px 12px; border-radius:20px; font-size:0.72rem; font-weight:600; }
        .status-failed   { background: rgba(229,9,20,.12);    color: #e50914; border: 1px solid rgba(229,9,20,.25);   display:inline-block; padding:3px 12px; border-radius:20px; font-size:0.72rem; font-weight:600; }
        .status-refunded { background: rgba(41,128,232,.12);  color: #4a9eff; border: 1px solid rgba(41,128,232,.25); display:inline-block; padding:3px 12px; border-radius:20px; font-size:0.72rem; font-weight:600; }
        .status-default  { background: rgba(255,255,255,.06); color: #aaa;    border: 1px solid rgba(255,255,255,.1);  display:inline-block; padding:3px 12px; border-radius:20px; font-size:0.72rem; font-weight:600; }

        /* TIME badge */
        .time-badge { display: inline-flex; align-items: center; gap: 5px; background: rgba(229,9,20,.1); color: #ff6b7a; border: 1px solid rgba(229,9,20,.2); border-radius: 20px; padding: 3px 12px; font-size: 0.75rem; font-weight: 600; }
        .time-badge::before { content: '🕐'; font-size: 0.7rem; }

        /* METHOD badges */
        .method-cash    { background: rgba(241,196,15,.12); color: #f1c40f; border: 1px solid rgba(241,196,15,.25); display:inline-flex; align-items:center; gap:5px; padding:3px 12px; border-radius:20px; font-size:0.75rem; font-weight:600; }
        .method-card    { background: rgba(41,128,232,.12); color: #4a9eff; border: 1px solid rgba(41,128,232,.25); display:inline-flex; align-items:center; gap:5px; padding:3px 12px; border-radius:20px; font-size:0.75rem; font-weight:600; }
        .method-online  { background: rgba(155,89,182,.12); color: #c39bd3; border: 1px solid rgba(155,89,182,.25); display:inline-flex; align-items:center; gap:5px; padding:3px 12px; border-radius:20px; font-size:0.75rem; font-weight:600; }
        .method-upi     { background: rgba(22,160,133,.12); color: #4ecdc4; border: 1px solid rgba(22,160,133,.25); display:inline-flex; align-items:center; gap:5px; padding:3px 12px; border-radius:20px; font-size:0.75rem; font-weight:600; }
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

    <!-- NAVBAR -->
    <nav class="navbar">
        <a href="Dashboard.aspx" class="navbar-logo">CINE<span>TICK</span></a>
        <ul class="navbar-nav">
            <li><a href="Dashboard.aspx">Dashboard</a></li>
            <li><a href="movie.aspx">Movies</a></li>
            <li><a href="show.aspx">Shows</a></li>
            <li><a href="hall.aspx">Halls</a></li>
            <li><a href="booking.aspx">Bookings</a></li>
            <li><a href="Customer.aspx">Customers</a></li>
            <li><a href="ticket.aspx">Tickets</a></li>
            <li><a href="payment.aspx" class="active">Payments</a></li>
            <li><a href="pricing.aspx">Pricing</a></li>
            <li><a href="UserCustomer.aspx" class="nav-special">🎟 My Bookings</a></li>
        </ul>
        <div class="avatar">A</div>
    </nav>

    <!-- HERO -->
    <div class="hero">
        <div class="hero-label">Manage Records</div>
        <h1 class="hero-title">Payments</h1>
        <p class="hero-sub">View, add, edit and remove payment records</p>
    </div>

    <div class="page">

        <!-- SqlDataSource — exactly as provided, untouched -->
        <asp:SqlDataSource ID="SqlDataSource1" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="Oracle.ManagedDataAccess.Client"
            SelectCommand="SELECT PAYMENT_ID, TICKET_ID, PAYMENT_METHOD, PAYMENT_TIME, PAYMENT_STATUS FROM PAYMENT"
            InsertCommand="INSERT INTO PAYMENT (PAYMENT_ID, TICKET_ID, PAYMENT_METHOD, PAYMENT_TIME, PAYMENT_STATUS) VALUES (:PAYMENT_ID, :TICKET_ID, :PAYMENT_METHOD, :PAYMENT_TIME, :PAYMENT_STATUS)"
            UpdateCommand="UPDATE PAYMENT SET TICKET_ID = :TICKET_ID, PAYMENT_METHOD = :PAYMENT_METHOD, PAYMENT_TIME = :PAYMENT_TIME, PAYMENT_STATUS = :PAYMENT_STATUS WHERE PAYMENT_ID = :PAYMENT_ID"
            DeleteCommand="DELETE FROM PAYMENT WHERE PAYMENT_ID = :PAYMENT_ID">
            <DeleteParameters>
                <asp:Parameter Name="PAYMENT_ID"     Type="String" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="PAYMENT_ID"     Type="String" />
                <asp:Parameter Name="TICKET_ID"      Type="String" />
                <asp:Parameter Name="PAYMENT_METHOD" Type="String" />
                <asp:Parameter Name="PAYMENT_TIME"   Type="String" />
                <asp:Parameter Name="PAYMENT_STATUS" Type="String" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="PAYMENT_ID"     Type="String" />
                <asp:Parameter Name="TICKET_ID"      Type="String" />
                <asp:Parameter Name="PAYMENT_METHOD" Type="String" />
                <asp:Parameter Name="PAYMENT_TIME"   Type="String" />
                <asp:Parameter Name="PAYMENT_STATUS" Type="String" />
            </UpdateParameters>
        </asp:SqlDataSource>

        <!-- INSERT FORM -->
        <div class="insert-card">
            <div class="insert-card-header">
                <div class="card-section-title">Add Record</div>
                <div class="card-title">New Payment</div>
            </div>
            <div class="insert-card-body">
                <asp:FormView ID="FormView1" runat="server"
                    DataKeyNames="Payment_ID"
                    DataSourceID="SqlDataSource1">

                    <ItemTemplate>
                        <asp:LinkButton ID="NewButton" runat="server"
                            CommandName="New" Text="+ Add New Payment" CssClass="btn-new" />
                    </ItemTemplate>

                    <InsertItemTemplate>
                        <div class="fv-grid">
                            <div class="fv-field">
                                <label>Payment ID</label>
                                <asp:TextBox ID="txtPaymentID" runat="server"
                                    Text='<%# Bind("Payment_ID") %>' placeholder="e.g. PAY001" />
                            </div>
                            <div class="fv-field">
                                <label>Ticket ID</label>
                                <asp:TextBox ID="txtTicket" runat="server"
                                    Text='<%# Bind("TICKET_ID") %>' placeholder="e.g. TK001" />
                            </div>
                            <div class="fv-field">
                                <label>Payment Status</label>
                                <asp:TextBox ID="txtStatus" runat="server"
                                    Text='<%# Bind("PAYMENT_STATUS") %>' placeholder="Success / Pending / Failed" />
                                <div class="hint">Success · Pending · Failed · Refunded</div>
                            </div>
                            <div class="fv-field">
                                <label>Payment Time</label>
                                <asp:TextBox ID="txtTime" runat="server"
                                    Text='<%# Bind("PAYMENT_TIME") %>' placeholder="e.g. 14:30" />
                            </div>
                            <div class="fv-field">
                                <label>Payment Method</label>
                                <asp:TextBox ID="txtMethod" runat="server"
                                    Text='<%# Bind("PAYMENT_METHOD") %>' placeholder="Cash / Card / UPI / Online" />
                                <div class="hint">Cash · Card · UPI · Online</div>
                            </div>
                        </div>
                        <asp:LinkButton ID="InsertButton" runat="server"
                            CommandName="Insert" Text="Save Payment" CssClass="btn-insert" />
                        <asp:LinkButton ID="CancelButton" runat="server"
                            CommandName="Cancel" Text="Cancel" CssClass="btn-cancel" />
                    </InsertItemTemplate>

                </asp:FormView>
            </div>
        </div>

        <!-- PAYMENTS TABLE -->
        <div class="table-card">
            <div class="table-card-header">
                <div>
                    <div class="card-section-title">Records</div>
                    <div class="card-title">All Payments</div>
                </div>
            </div>
            <div class="table-wrap">
                <asp:GridView ID="GridView1" runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="Payment_ID"
                    DataSourceID="SqlDataSource1"
                    GridLines="None">
                    <Columns>
                        <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
                        <asp:BoundField DataField="Payment_ID"      HeaderText="Payment ID" ReadOnly="True" />
                        <asp:BoundField DataField="TICKET_ID"       HeaderText="Ticket ID" />
                        <asp:BoundField DataField="PAYMENT_STATUS"  HeaderText="Status" />
                        <asp:BoundField DataField="PAYMENT_TIME"    HeaderText="Time" />
                        <asp:BoundField DataField="PAYMENT_METHOD"  HeaderText="Method" />
                    </Columns>
                    <EditRowStyle BackColor="#2a2a2a" />
                </asp:GridView>
            </div>
        </div>

    </div>
</form>

<script>
    document.querySelectorAll('table tr').forEach(function(row) {
        var cells = row.querySelectorAll('td');
        if (cells.length < 6) return;

        // Payment ID (1)
        var idCell = cells[1];
        if (idCell.textContent.trim()) {
            idCell.innerHTML = '<span class="pay-id">💳 ' + idCell.textContent.trim() + '</span>';
        }

        // Ticket ID (2)
        var tkCell = cells[2];
        if (tkCell.textContent.trim()) {
            tkCell.innerHTML = '<span class="ref-chip">🎟 ' + tkCell.textContent.trim() + '</span>';
        }

        // Status (3)
        var sCell = cells[3];
        var s = sCell.textContent.trim().toLowerCase();
        var sCls = s.includes('success') ? 'status-success'
                 : s.includes('pending') ? 'status-pending'
                 : s.includes('fail')    ? 'status-failed'
                 : s.includes('refund')  ? 'status-refunded'
                 : 'status-default';
        if (sCell.textContent.trim()) {
            sCell.innerHTML = '<span class="' + sCls + '">' + sCell.textContent.trim() + '</span>';
        }

        // Time (4)
        var tCell = cells[4];
        if (tCell.textContent.trim()) {
            tCell.innerHTML = '<span class="time-badge">' + tCell.textContent.trim() + '</span>';
        }

        // Method (5)
        var mCell = cells[5];
        var m = mCell.textContent.trim().toLowerCase();
        var mCls  = m.includes('cash')   ? 'method-cash'
                  : m.includes('card')   ? 'method-card'
                  : m.includes('upi')    ? 'method-upi'
                  : m.includes('online') ? 'method-online'
                  : 'method-default';
        var mIcon = m.includes('cash')   ? '💵'
                  : m.includes('card')   ? '💳'
                  : m.includes('upi')    ? '📱'
                  : m.includes('online') ? '🌐' : '💰';
        if (mCell.textContent.trim()) {
            mCell.innerHTML = '<span class="' + mCls + '">' + mIcon + ' ' + mCell.textContent.trim() + '</span>';
        }
    });
</script>
</body>
</html>

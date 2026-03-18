<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="pricing.aspx.cs" Inherits="Movie_Ticketing_System.pricing" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Pricing — CineTick</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://fonts.googleapis.com/css2?family=Bebas+Neue&family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
    <style>
        :root {
            --red:        #e50914;
            --gold:       #f5a623;
            --gold-dark:  #d4881a;
            --gold-glow:  rgba(245,166,35,0.2);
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
        .hero::before { content: ''; position: absolute; inset: 0; background: radial-gradient(ellipse 50% 100% at 90% 50%, rgba(245,166,35,0.06) 0%, transparent 70%); pointer-events: none; }
        .hero-label { display: inline-flex; align-items: center; gap: 8px; font-size: 0.72rem; font-weight: 600; letter-spacing: 2px; text-transform: uppercase; color: var(--gold); margin-bottom: 10px; }
        .hero-label::before { content: ''; display: block; width: 24px; height: 2px; background: var(--gold); }
        .hero-title { font-family: 'Bebas Neue', sans-serif; font-size: clamp(2.2rem, 4vw, 3.5rem); letter-spacing: 4px; color: var(--white); line-height: 1; margin-bottom: 8px; }
        .hero-sub { color: var(--muted); font-size: 0.875rem; }

        /* PAGE */
        .page { padding: 0 4% 60px; }

        /* INSERT CARD */
        .insert-card { background: var(--surface); border: 1px solid var(--border); border-radius: 12px; overflow: hidden; margin-bottom: 28px; animation: fadeUp .4s ease both; }
        .insert-card-header { padding: 18px 24px; border-bottom: 1px solid var(--border); position: relative; }
        .insert-card-header::before { content: ''; position: absolute; top: 0; left: 0; right: 0; height: 3px; background: linear-gradient(90deg, var(--gold), transparent); }
        .card-section-title { font-size: 0.72rem; font-weight: 600; letter-spacing: 2px; text-transform: uppercase; color: var(--gold); margin-bottom: 2px; }
        .card-title { font-size: 1rem; font-weight: 600; color: var(--white); }
        .insert-card-body { padding: 24px; }

        /* Form fields */
        .fv-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(190px, 1fr)); gap: 16px; margin-bottom: 20px; }
        .fv-field label { display: block; font-size: 0.72rem; font-weight: 600; letter-spacing: 1px; text-transform: uppercase; color: var(--muted); margin-bottom: 6px; }
        .fv-field input[type=text], .fv-field input { width: 100%; background: var(--bg3); border: 1px solid var(--border); border-radius: 8px; color: var(--white); font-family: 'Outfit', sans-serif; font-size: 0.9rem; padding: 10px 14px; outline: none; transition: border-color .2s, box-shadow .2s; }
        .fv-field input:focus { border-color: var(--gold); box-shadow: 0 0 0 3px var(--gold-glow); }
        .fv-field .hint { font-size: 0.68rem; color: var(--muted); margin-top: 5px; }

        .btn-insert { background: var(--gold); color: #111; border: none; border-radius: 8px; padding: 10px 24px; font-family: 'Outfit', sans-serif; font-size: 0.875rem; font-weight: 700; cursor: pointer; transition: background .2s, transform .15s; text-decoration: none; display: inline-block; }
        .btn-insert:hover { background: var(--gold-dark); transform: translateY(-1px); }
        .btn-cancel { background: var(--bg3); color: var(--muted); border: 1px solid var(--border); border-radius: 8px; padding: 10px 20px; font-family: 'Outfit', sans-serif; font-size: 0.875rem; font-weight: 500; cursor: pointer; margin-left: 8px; transition: background .2s, color .2s; text-decoration: none; display: inline-block; }
        .btn-cancel:hover { background: var(--bg2); color: var(--white); }
        .btn-new { background: transparent; border: 1px solid var(--gold); color: var(--gold); border-radius: 8px; padding: 9px 20px; font-family: 'Outfit', sans-serif; font-size: 0.875rem; font-weight: 600; cursor: pointer; transition: background .2s, color .2s; text-decoration: none; display: inline-block; }
        .btn-new:hover { background: var(--gold); color: #111; }

        /* TABLE CARD */
        .table-card { background: var(--surface); border: 1px solid var(--border); border-radius: 12px; overflow: hidden; animation: fadeUp .4s .1s ease both; }
        .table-card-header { padding: 18px 24px 16px; border-bottom: 1px solid var(--border); display: flex; align-items: center; justify-content: space-between; position: relative; }
        .table-card-header::before { content: ''; position: absolute; top: 0; left: 0; right: 0; height: 3px; background: linear-gradient(90deg, var(--gold), transparent); }
        .table-wrap { overflow-x: auto; }

        table { width: 100%; border-collapse: collapse; font-size: 0.875rem; }
        table th { background: var(--bg3); color: var(--muted); font-size: 0.7rem; font-weight: 600; letter-spacing: 1.5px; text-transform: uppercase; padding: 12px 20px; text-align: left; border-bottom: 1px solid var(--border); white-space: nowrap; }
        table td { padding: 14px 20px; border-bottom: 1px solid var(--border); color: var(--text); vertical-align: middle; white-space: nowrap; }
        table tr:last-child td { border-bottom: none; }
        table tr:hover td { background: rgba(255,255,255,0.03); }
        table a { color: var(--muted); font-size: 0.75rem; font-weight: 600; text-decoration: none; padding: 4px 10px; border-radius: 6px; border: 1px solid var(--border); margin-right: 4px; transition: color .2s, background .2s; display: inline-block; }
        table a:hover { color: var(--white); background: var(--bg3); }

        /* PRICING ID */
        .price-id { font-family: monospace; font-size: 0.8rem; font-weight: 700; color: var(--gold); background: rgba(245,166,35,0.1); border: 1px solid rgba(245,166,35,0.2); border-radius: 6px; padding: 3px 10px; letter-spacing: 0.5px; }

        /* TICKET PRICE */
        .price-tag { display: inline-flex; align-items: center; gap: 4px; font-family: 'Bebas Neue', sans-serif; font-size: 1.25rem; letter-spacing: 1px; color: var(--gold); }
        .price-tag::before { content: '₹'; font-size: 0.9rem; }

        /* HOLIDAY CHARGE */
        .charge-tag { display: inline-flex; align-items: center; gap: 4px; color: #ff6b7a; font-weight: 600; font-size: 0.85rem; }
        .charge-tag::before { content: '+₹'; font-size: 0.75rem; color: #ff6b7a; }

        /* YES / NO pill */
        .pill-yes { background: rgba(229,9,20,.12); color: #ff6b7a; border: 1px solid rgba(229,9,20,.25); display:inline-flex; align-items:center; gap:5px; padding:3px 12px; border-radius:20px; font-size:0.72rem; font-weight:600; }
        .pill-yes::before { content: '✓'; }
        .pill-no  { background: rgba(255,255,255,.06); color: #666; border: 1px solid rgba(255,255,255,.1); display:inline-flex; align-items:center; gap:5px; padding:3px 12px; border-radius:20px; font-size:0.72rem; font-weight:600; }
        .pill-no::before { content: '✕'; }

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
            <li><a href="payment.aspx">Payments</a></li>
            <li><a href="pricing.aspx" class="active">Pricing</a></li>
            <li><a href="UserCustomer.aspx" class="nav-special">🎟 My Bookings</a></li>
        </ul>
        <div class="avatar">A</div>
    </nav>

    <!-- HERO -->
    <div class="hero">
        <div class="hero-label">Manage Records</div>
        <h1 class="hero-title">Pricing</h1>
        <p class="hero-sub">Manage ticket prices, holiday charges and release week settings</p>
    </div>

    <div class="page">

        <!-- SqlDataSource — ProviderName FIXED -->
        <asp:SqlDataSource ID="SqlDataSource1" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="Oracle.ManagedDataAccess.Client"
            SelectCommand='SELECT "PRICING_ID", "TICKET_PRICE", "HOLIDAY_EXTRA_CHARGE", "IS_PUBLIC_HOLIDAY", "IS_RELEASE_WEEK" FROM "PRICING"'
            InsertCommand='INSERT INTO "PRICING" ("PRICING_ID", "TICKET_PRICE", "HOLIDAY_EXTRA_CHARGE", "IS_PUBLIC_HOLIDAY", "IS_RELEASE_WEEK") VALUES (:PRICING_ID, :TICKET_PRICE, :HOLIDAY_EXTRA_CHARGE, :IS_PUBLIC_HOLIDAY, :IS_RELEASE_WEEK)'
            UpdateCommand='UPDATE "PRICING" SET "TICKET_PRICE" = :TICKET_PRICE, "HOLIDAY_EXTRA_CHARGE" = :HOLIDAY_EXTRA_CHARGE, "IS_PUBLIC_HOLIDAY" = :IS_PUBLIC_HOLIDAY, "IS_RELEASE_WEEK" = :IS_RELEASE_WEEK WHERE "PRICING_ID" = :PRICING_ID'
            DeleteCommand='DELETE FROM "PRICING" WHERE "PRICING_ID" = :PRICING_ID'>
            <DeleteParameters>
                <asp:Parameter Name="PRICING_ID"           Type="String" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="PRICING_ID"           Type="String" />
                <asp:Parameter Name="TICKET_PRICE"         Type="String" />
                <asp:Parameter Name="HOLIDAY_EXTRA_CHARGE" Type="String" />
                <asp:Parameter Name="IS_PUBLIC_HOLIDAY"    Type="String" />
                <asp:Parameter Name="IS_RELEASE_WEEK"      Type="String" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="TICKET_PRICE"         Type="String" />
                <asp:Parameter Name="HOLIDAY_EXTRA_CHARGE" Type="String" />
                <asp:Parameter Name="IS_PUBLIC_HOLIDAY"    Type="String" />
                <asp:Parameter Name="IS_RELEASE_WEEK"      Type="String" />
                <asp:Parameter Name="PRICING_ID"           Type="String" />
            </UpdateParameters>
        </asp:SqlDataSource>

        <!-- INSERT FORM -->
        <div class="insert-card">
            <div class="insert-card-header">
                <div class="card-section-title">Add Record</div>
                <div class="card-title">New Pricing Rule</div>
            </div>
            <div class="insert-card-body">
                <asp:FormView ID="FormView1" runat="server"
                    DataKeyNames="PRICING_ID"
                    DataSourceID="SqlDataSource1">

                    <ItemTemplate>
                        <asp:LinkButton ID="NewButton" runat="server"
                            CausesValidation="False" CommandName="New"
                            Text="+ Add New Pricing Rule" CssClass="btn-new" />
                    </ItemTemplate>

                    <InsertItemTemplate>
                        <div class="fv-grid">
                            <div class="fv-field">
                                <label>Pricing ID</label>
                                <asp:TextBox ID="PRICING_IDTextBox" runat="server"
                                    Text='<%# Bind("PRICING_ID") %>' placeholder="e.g. PR001" />
                            </div>
                            <div class="fv-field">
                                <label>Ticket Price (₹)</label>
                                <asp:TextBox ID="TICKET_PRICETextBox" runat="server"
                                    Text='<%# Bind("TICKET_PRICE") %>' placeholder="e.g. 250" />
                            </div>
                            <div class="fv-field">
                                <label>Holiday Extra Charge (₹)</label>
                                <asp:TextBox ID="HOLIDAY_EXTRA_CHARGETextBox" runat="server"
                                    Text='<%# Bind("HOLIDAY_EXTRA_CHARGE") %>' placeholder="e.g. 50" />
                            </div>
                            <div class="fv-field">
                                <label>Is Public Holiday?</label>
                                <asp:TextBox ID="IS_PUBLIC_HOLIDAYTextBox" runat="server"
                                    Text='<%# Bind("IS_PUBLIC_HOLIDAY") %>' placeholder="Yes / No" />
                                <div class="hint">Yes · No</div>
                            </div>
                            <div class="fv-field">
                                <label>Is Release Week?</label>
                                <asp:TextBox ID="IS_RELEASE_WEEKTextBox" runat="server"
                                    Text='<%# Bind("IS_RELEASE_WEEK") %>' placeholder="Yes / No" />
                                <div class="hint">Yes · No</div>
                            </div>
                        </div>
                        <asp:LinkButton ID="InsertButton" runat="server"
                            CausesValidation="True" CommandName="Insert"
                            Text="Save Pricing Rule" CssClass="btn-insert" />
                        <asp:LinkButton ID="InsertCancelButton" runat="server"
                            CausesValidation="False" CommandName="Cancel"
                            Text="Cancel" CssClass="btn-cancel" />
                    </InsertItemTemplate>

                </asp:FormView>
            </div>
        </div>

        <!-- PRICING TABLE -->
        <div class="table-card">
            <div class="table-card-header">
                <div>
                    <div class="card-section-title">Records</div>
                    <div class="card-title">All Pricing Rules</div>
                </div>
            </div>
            <div class="table-wrap">
                <asp:GridView ID="GridView1" runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="PRICING_ID"
                    DataSourceID="SqlDataSource1"
                    GridLines="None">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                        <asp:BoundField DataField="PRICING_ID"           HeaderText="Pricing ID"       ReadOnly="True" SortExpression="PRICING_ID" />
                        <asp:BoundField DataField="TICKET_PRICE"         HeaderText="Ticket Price"     SortExpression="TICKET_PRICE" />
                        <asp:BoundField DataField="HOLIDAY_EXTRA_CHARGE" HeaderText="Holiday Charge"   SortExpression="HOLIDAY_EXTRA_CHARGE" />
                        <asp:BoundField DataField="IS_PUBLIC_HOLIDAY"    HeaderText="Public Holiday"   SortExpression="IS_PUBLIC_HOLIDAY" />
                        <asp:BoundField DataField="IS_RELEASE_WEEK"      HeaderText="Release Week"     SortExpression="IS_RELEASE_WEEK" />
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

        // Pricing ID (1)
        var idCell = cells[1];
        if (idCell.textContent.trim()) {
            idCell.innerHTML = '<span class="price-id">' + idCell.textContent.trim() + '</span>';
        }

        // Ticket Price (2)
        var priceCell = cells[2];
        if (priceCell.textContent.trim()) {
            priceCell.innerHTML = '<span class="price-tag">' + priceCell.textContent.trim() + '</span>';
        }

        // Holiday Extra Charge (3)
        var chargeCell = cells[3];
        if (chargeCell.textContent.trim()) {
            chargeCell.innerHTML = '<span class="charge-tag">' + chargeCell.textContent.trim() + '</span>';
        }

        // Is Public Holiday (4)
        var holCell = cells[4];
        var holVal  = holCell.textContent.trim().toLowerCase();
        if (holCell.textContent.trim()) {
            var cls = (holVal === 'yes' || holVal === '1' || holVal === 'true') ? 'pill-yes' : 'pill-no';
            holCell.innerHTML = '<span class="' + cls + '">' + holCell.textContent.trim() + '</span>';
        }

        // Is Release Week (5)
        var relCell = cells[5];
        var relVal  = relCell.textContent.trim().toLowerCase();
        if (relCell.textContent.trim()) {
            var rCls = (relVal === 'yes' || relVal === '1' || relVal === 'true') ? 'pill-yes' : 'pill-no';
            relCell.innerHTML = '<span class="' + rCls + '">' + relCell.textContent.trim() + '</span>';
        }
    });
</script>
</body>
</html>

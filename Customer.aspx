<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Customer.aspx.cs" Inherits="Movie_Ticketing_System.Customer" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Customers — CineTick</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://fonts.googleapis.com/css2?family=Bebas+Neue&family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
    <style>
        :root {
            --red:       #e50914;
            --red-dark:  #b20710;
            --red-glow:  rgba(229,9,20,0.2);
            --purple:    #8e44ad;
            --purp-glow: rgba(142,68,173,0.2);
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

        /* ── NAVBAR ─────────────────────────────── */
        .navbar { position: sticky; top: 0; z-index: 999; background: rgba(20,20,20,0.97); backdrop-filter: blur(12px); border-bottom: 1px solid var(--border); display: flex; align-items: center; justify-content: space-between; padding: 0 4%; height: 68px; }
        .navbar-logo { font-family: 'Bebas Neue', sans-serif; font-size: 2rem; letter-spacing: 3px; color: var(--red); text-decoration: none; }
        .navbar-logo span { color: var(--white); }
        .navbar-nav { display: flex; align-items: center; gap: 28px; list-style: none; }
        .navbar-nav a { color: var(--muted); text-decoration: none; font-size: 0.875rem; font-weight: 500; letter-spacing: 0.5px; transition: color .2s; position: relative; }
        .navbar-nav a::after { content: ''; position: absolute; bottom: -4px; left: 0; right: 0; height: 2px; background: var(--red); transform: scaleX(0); transition: transform .2s; }
        .navbar-nav a:hover { color: var(--white); }
        .navbar-nav a:hover::after, .navbar-nav a.active::after { transform: scaleX(1); }
        .navbar-nav a.active { color: var(--white); }
        .avatar { width: 36px; height: 36px; border-radius: 6px; background: var(--red); display: flex; align-items: center; justify-content: center; font-weight: 700; font-size: 0.875rem; }

        /* ── HERO ───────────────────────────────── */
        .hero { padding: 48px 4% 32px; position: relative; overflow: hidden; }
        .hero::before { content: ''; position: absolute; inset: 0; background: radial-gradient(ellipse 50% 100% at 90% 50%, rgba(142,68,173,0.06) 0%, transparent 70%); pointer-events: none; }
        .hero-label { display: inline-flex; align-items: center; gap: 8px; font-size: 0.72rem; font-weight: 600; letter-spacing: 2px; text-transform: uppercase; color: var(--purple); margin-bottom: 10px; }
        .hero-label::before { content: ''; display: block; width: 24px; height: 2px; background: var(--purple); }
        .hero-title { font-family: 'Bebas Neue', sans-serif; font-size: clamp(2.2rem, 4vw, 3.5rem); letter-spacing: 4px; color: var(--white); line-height: 1; margin-bottom: 8px; }
        .hero-sub { color: var(--muted); font-size: 0.875rem; }

        /* ── PAGE ───────────────────────────────── */
        .page { padding: 0 4% 60px; }

        /* ── TWO-COLUMN LAYOUT ──────────────────── */
        .layout { display: grid; grid-template-columns: 1fr 340px; gap: 24px; align-items: start; }
        @media(max-width:900px) { .layout { grid-template-columns: 1fr; } }

        /* ── CARDS ──────────────────────────────── */
        .card { background: var(--surface); border: 1px solid var(--border); border-radius: 12px; overflow: hidden; animation: fadeUp .4s ease both; }
        .card-header { padding: 18px 24px; border-bottom: 1px solid var(--border); position: relative; }
        .card-header::before { content: ''; position: absolute; top: 0; left: 0; right: 0; height: 3px; background: linear-gradient(90deg, var(--purple), transparent); }
        .card-section-title { font-size: 0.72rem; font-weight: 600; letter-spacing: 2px; text-transform: uppercase; color: var(--purple); margin-bottom: 2px; }
        .card-title { font-size: 1rem; font-weight: 600; color: var(--white); }
        .card-body { padding: 24px; }

        /* ── FORM FIELDS ────────────────────────── */
        .fv-field { margin-bottom: 16px; }
        .fv-field label { display: block; font-size: 0.72rem; font-weight: 600; letter-spacing: 1px; text-transform: uppercase; color: var(--muted); margin-bottom: 6px; }
        .fv-field input[type=text], .fv-field input { width: 100%; background: var(--bg3); border: 1px solid var(--border); border-radius: 8px; color: var(--white); font-family: 'Outfit', sans-serif; font-size: 0.9rem; padding: 10px 14px; outline: none; transition: border-color .2s, box-shadow .2s; }
        .fv-field input:focus { border-color: var(--purple); box-shadow: 0 0 0 3px var(--purp-glow); }

        .btn-insert { width: 100%; background: var(--purple); color: var(--white); border: none; border-radius: 8px; padding: 11px 24px; font-family: 'Outfit', sans-serif; font-size: 0.875rem; font-weight: 600; cursor: pointer; transition: background .2s, transform .15s; text-decoration: none; display: block; text-align: center; margin-bottom: 8px; }
        .btn-insert:hover { background: #7d3c98; transform: translateY(-1px); }
        .btn-cancel { width: 100%; background: var(--bg3); color: var(--muted); border: 1px solid var(--border); border-radius: 8px; padding: 10px 20px; font-family: 'Outfit', sans-serif; font-size: 0.875rem; font-weight: 500; cursor: pointer; transition: background .2s, color .2s; text-decoration: none; display: block; text-align: center; }
        .btn-cancel:hover { background: var(--bg2); color: var(--white); }

        /* ── FILTER DROPDOWN ────────────────────── */
        .filter-section { margin-bottom: 20px; animation: fadeUp .35s ease both; }
        .filter-label { font-size: 0.72rem; font-weight: 600; letter-spacing: 1px; text-transform: uppercase; color: var(--muted); margin-bottom: 8px; display: block; }
        select { width: 100%; background: var(--bg3); border: 1px solid var(--border); border-radius: 8px; color: var(--white); font-family: 'Outfit', sans-serif; font-size: 0.875rem; padding: 10px 14px; outline: none; cursor: pointer; transition: border-color .2s; appearance: none; background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 12 12'%3E%3Cpath fill='%23888' d='M6 8L1 3h10z'/%3E%3C/svg%3E"); background-repeat: no-repeat; background-position: right 14px center; padding-right: 36px; }
        select:focus { border-color: var(--purple); }

        /* ── TABLE ──────────────────────────────── */
        .table-wrap { overflow-x: auto; }
        table { width: 100%; border-collapse: collapse; font-size: 0.875rem; }
        table th { background: var(--bg3); color: var(--muted); font-size: 0.7rem; font-weight: 600; letter-spacing: 1.5px; text-transform: uppercase; padding: 12px 20px; text-align: left; border-bottom: 1px solid var(--border); }
        table td { padding: 13px 20px; border-bottom: 1px solid var(--border); color: var(--text); vertical-align: middle; }
        table tr:last-child td { border-bottom: none; }
        table tr:hover td { background: rgba(255,255,255,0.03); }

        /* ID column */
        table td:nth-child(2) { font-family: monospace; font-size: 0.8rem; color: #c39bd3; font-weight: 700; letter-spacing: 0.5px; }
        /* Name column */
        table td:nth-child(3) { color: var(--white); font-weight: 500; }

        table a { color: var(--muted); font-size: 0.75rem; font-weight: 600; text-decoration: none; padding: 4px 10px; border-radius: 6px; border: 1px solid var(--border); margin-right: 4px; transition: color .2s, border-color .2s, background .2s; display: inline-block; }
        table a:hover { color: var(--white); border-color: rgba(255,255,255,0.25); background: var(--bg3); }

        /* EMAIL chip */
        .email-chip { display: inline-flex; align-items: center; gap: 5px; color: var(--muted); font-size: 0.8rem; }
        .email-chip::before { content: '✉'; font-size: 0.72rem; }

        /* AVATAR INITIAL */
        .av-initial { display: inline-flex; align-items: center; justify-content: center; width: 30px; height: 30px; border-radius: 8px; background: rgba(142,68,173,0.2); border: 1px solid rgba(142,68,173,0.3); color: #c39bd3; font-weight: 700; font-size: 0.8rem; margin-right: 8px; text-transform: uppercase; }

        /* SCROLLBAR */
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
 <li><a href="Customer.aspx"class="active">Customers</a></li>
 <li><a href="Theater.aspx">Theaters</a></li>
 <li><a href="hall.aspx">Halls</a></li>
 <li><a href="show.aspx">Shows</a></li>
 <li><a href="movie.aspx">Movies</a></li>
        
 <li><a href="Ticket.aspx">Tickets</a></li>
 
 <!-- ✅ NEW LINK -->
 <li><a href="UserCustomer.aspx" > My Bookings</a></li>
 <li><a href="TCHM.aspx"> Schedule</a></li>
 <li><a href="MovieTh.aspx"> Occupancy</a></li>
        </ul>
        <div class="avatar">A</div>
    </nav>

    <!-- HERO -->
    <div class="hero">
        <div class="hero-label">Manage Records</div>
        <h1 class="hero-title">Customers</h1>
        <p class="hero-sub">View, add, edit and remove customer records</p>
    </div>

    <div class="page">

        <!-- SqlDataSource -->
        <asp:SqlDataSource
            ID="SqlDataSourceCustomers"
            runat="server"
            ProviderName="Oracle.ManagedDataAccess.Client"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            SelectCommand="SELECT CUSTOMER_ID, CUSTOMER_NAME, CUSTOMER_ADDRESS, CUSTOMER_EMAIL FROM CUSTOMER"
            InsertCommand="INSERT INTO CUSTOMER (CUSTOMER_ID, CUSTOMER_NAME, CUSTOMER_ADDRESS, CUSTOMER_EMAIL) VALUES (:CUSTOMER_ID, :CUSTOMER_NAME, :CUSTOMER_ADDRESS, :CUSTOMER_EMAIL)"
            UpdateCommand="UPDATE CUSTOMER SET CUSTOMER_NAME = :CUSTOMER_NAME, CUSTOMER_ADDRESS = :CUSTOMER_ADDRESS, CUSTOMER_EMAIL = :CUSTOMER_EMAIL WHERE CUSTOMER_ID = :CUSTOMER_ID"
            DeleteCommand="DELETE FROM CUSTOMER WHERE CUSTOMER_ID = :CUSTOMER_ID">
            <InsertParameters>
                <asp:Parameter Name="CUSTOMER_ID"      Type="String" />
                <asp:Parameter Name="CUSTOMER_NAME"    Type="String" />
                <asp:Parameter Name="CUSTOMER_ADDRESS" Type="String" />
                <asp:Parameter Name="CUSTOMER_EMAIL"   Type="String" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="CUSTOMER_NAME"    Type="String" />
                <asp:Parameter Name="CUSTOMER_ADDRESS" Type="String" />
                <asp:Parameter Name="CUSTOMER_EMAIL"   Type="String" />
                <asp:Parameter Name="CUSTOMER_ID"      Type="String" />
            </UpdateParameters>
            <DeleteParameters>
                <asp:Parameter Name="CUSTOMER_ID" Type="String" />
            </DeleteParameters>
        </asp:SqlDataSource>

        <div class="layout">

            <!-- LEFT: TABLE + FILTER -->
            <div>
                <!-- Filter -->
                <div class="filter-section">
                    <span class="filter-label">Filter by Customer</span>
                </div>

                <!-- Table card -->
                <div class="card">
                    <div class="card-header">
                        <div class="card-section-title">Records</div>
                        <div class="card-title">All Customers</div>
                    </div>
                    <div class="table-wrap">
                        <asp:GridView
                            ID="GridView1"
                            runat="server"
                            AutoGenerateColumns="False"
                            DataKeyNames="CUSTOMER_ID"
                            DataSourceID="SqlDataSourceCustomers"
                            GridLines="None">
                            <Columns>
                                <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
                                <asp:BoundField DataField="CUSTOMER_ID"      HeaderText="Customer ID" ReadOnly="True" />
                                <asp:BoundField DataField="CUSTOMER_NAME"    HeaderText="Name" />
                                <asp:BoundField DataField="CUSTOMER_ADDRESS" HeaderText="Address" />
                                <asp:BoundField DataField="CUSTOMER_EMAIL"   HeaderText="Email" />
                            </Columns>
                            <EditRowStyle BackColor="#2a2a2a" />
                        </asp:GridView>
                    </div>
                </div>
            </div>

            <!-- RIGHT: INSERT FORM -->
            <div class="card" style="animation-delay:.1s">
                <div class="card-header">
                    <div class="card-section-title">Add Record</div>
                    <div class="card-title">New Customer</div>
                </div>
                <div class="card-body">
                    <asp:FormView
                        ID="FormView1"
                        runat="server"
                        DataKeyNames="CUSTOMER_ID"
                        DataSourceID="SqlDataSourceCustomers"
                        DefaultMode="Insert">

                        <InsertItemTemplate>
                            <div class="fv-field">
                                <label>Customer ID</label>
                                <asp:TextBox ID="CUSTOMER_ID_TextBox" runat="server"
                                    Text='<%# Bind("CUSTOMER_ID") %>' placeholder="e.g. C001" />
                            </div>
                            <div class="fv-field">
                                <label>Full Name</label>
                                <asp:TextBox ID="CUSTOMER_NAMETextBox" runat="server"
                                    Text='<%# Bind("CUSTOMER_NAME") %>' placeholder="e.g. John Doe" />
                            </div>
                            <div class="fv-field">
                                <label>Address</label>
                                <asp:TextBox ID="CUSTOMER_ADDRESSTextBox" runat="server"
                                    Text='<%# Bind("CUSTOMER_ADDRESS") %>' placeholder="e.g. 123 Main St" />
                            </div>
                            <div class="fv-field">
                                <label>Email</label>
                                <asp:TextBox ID="CUSTOMER_EMAILTextBox" runat="server"
                                    Text='<%# Bind("CUSTOMER_EMAIL") %>' placeholder="e.g. john@email.com" />
                            </div>
                            <asp:LinkButton ID="InsertButton" runat="server"
                                CommandName="Insert" Text="Save Customer" CssClass="btn-insert" />
                            <asp:LinkButton ID="CancelButton" runat="server"
                                CommandName="Cancel" Text="Cancel" CssClass="btn-cancel" />
                        </InsertItemTemplate>

                    </asp:FormView>
                </div>
            </div>

        </div><!-- /layout -->
    </div><!-- /page -->

</form>

<script>
    // Avatar initials + email chip in table
    document.querySelectorAll('table tr').forEach(function(row) {
        var cells = row.querySelectorAll('td');
        if (cells.length < 5) return;

        // Name column (index 2): prepend avatar initial
        var nameCell = cells[2];
        var name = nameCell.textContent.trim();
        if (name) {
            var initial = name.charAt(0).toUpperCase();
            nameCell.innerHTML = '<span class="av-initial">' + initial + '</span>' + name;
        }

        // Email column (index 4): add envelope icon
        var emailCell = cells[4];
        if (emailCell.textContent.trim()) {
            emailCell.innerHTML = '<span class="email-chip">' + emailCell.textContent.trim() + '</span>';
        }
    });
</script>
</body>
</html>

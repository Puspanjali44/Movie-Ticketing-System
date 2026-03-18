<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="hall.aspx.cs" Inherits="Movie_Ticketing_System.hall" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Halls — CineTick</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://fonts.googleapis.com/css2?family=Bebas+Neue&family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
    <style>
        :root {
            --red:       #e50914;
            --green:     #27ae60;
            --green-dark:#1e8449;
            --green-glow:rgba(39,174,96,0.2);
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
        .navbar {
            position: sticky; top: 0; z-index: 999;
            background: rgba(20,20,20,0.97);
            backdrop-filter: blur(12px);
            border-bottom: 1px solid var(--border);
            display: flex; align-items: center; justify-content: space-between;
            padding: 0 4%; height: 68px;
        }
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
        .hero { padding: 48px 4% 32px; }
        .hero-label { display: inline-flex; align-items: center; gap: 8px; font-size: 0.72rem; font-weight: 600; letter-spacing: 2px; text-transform: uppercase; color: var(--green); margin-bottom: 10px; }
        .hero-label::before { content: ''; display: block; width: 24px; height: 2px; background: var(--green); }
        .hero-title { font-family: 'Bebas Neue', sans-serif; font-size: clamp(2.2rem, 4vw, 3.5rem); letter-spacing: 4px; color: var(--white); line-height: 1; margin-bottom: 8px; }
        .hero-sub { color: var(--muted); font-size: 0.875rem; }

        /* ── PAGE ───────────────────────────────── */
        .page { padding: 0 4% 60px; }

        /* ── INSERT CARD ────────────────────────── */
        .insert-card {
            background: var(--surface); border: 1px solid var(--border);
            border-radius: 12px; overflow: hidden;
            margin-bottom: 28px; animation: fadeUp .4s ease both;
        }
        .insert-card-header { padding: 18px 24px; border-bottom: 1px solid var(--border); position: relative; }
        .insert-card-header::before { content: ''; position: absolute; top: 0; left: 0; right: 0; height: 3px; background: linear-gradient(90deg, var(--green), transparent); }
        .card-section-title { font-size: 0.72rem; font-weight: 600; letter-spacing: 2px; text-transform: uppercase; color: var(--green); margin-bottom: 2px; }
        .card-title { font-size: 1rem; font-weight: 600; color: var(--white); }
        .insert-card-body { padding: 24px; }

        /* Form fields */
        .fv-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(200px, 1fr)); gap: 16px; margin-bottom: 20px; }
        .fv-field { display: flex; flex-direction: column; gap: 6px; }
        .fv-field p { font-size: 0.72rem; font-weight: 600; letter-spacing: 1px; text-transform: uppercase; color: var(--muted); margin: 0; }
        input[type=text], input {
            background: var(--bg3); border: 1px solid var(--border); border-radius: 8px;
            color: var(--white); font-family: 'Outfit', sans-serif; font-size: 0.9rem;
            padding: 10px 14px; outline: none; width: 100%;
            transition: border-color .2s, box-shadow .2s;
        }
        input:focus { border-color: var(--green); box-shadow: 0 0 0 3px var(--green-glow); }

        .btn {
            background: var(--green); color: var(--white); border: none; border-radius: 8px;
            padding: 10px 24px; font-family: 'Outfit', sans-serif; font-size: 0.875rem;
            font-weight: 600; cursor: pointer; transition: background .2s, transform .15s;
            text-decoration: none; display: inline-block; margin-top: 4px;
        }
        .btn:hover { background: var(--green-dark); transform: translateY(-1px); }
        .btn-outline {
            background: transparent; color: var(--green); border: 1px solid var(--green);
            border-radius: 8px; padding: 9px 20px; font-family: 'Outfit', sans-serif;
            font-size: 0.875rem; font-weight: 600; cursor: pointer;
            transition: background .2s, color .2s; text-decoration: none; display: inline-block;
        }
        .btn-outline:hover { background: var(--green); color: var(--white); }
        .btn-cancel {
            background: var(--bg3); color: var(--muted); border: 1px solid var(--border);
            border-radius: 8px; padding: 10px 20px; font-family: 'Outfit', sans-serif;
            font-size: 0.875rem; font-weight: 500; cursor: pointer; margin-left: 8px;
            transition: background .2s, color .2s; text-decoration: none; display: inline-block;
        }
        .btn-cancel:hover { background: var(--bg2); color: var(--white); }

        /* ── TABLE CARD ─────────────────────────── */
        .table-card {
            background: var(--surface); border: 1px solid var(--border);
            border-radius: 12px; overflow: hidden; animation: fadeUp .4s .1s ease both;
        }
        .table-card-header { padding: 18px 24px 16px; border-bottom: 1px solid var(--border); position: relative; }
        .table-card-header::before { content: ''; position: absolute; top: 0; left: 0; right: 0; height: 3px; background: linear-gradient(90deg, var(--green), transparent); }
        .table-wrap { overflow-x: auto; }

        table { width: 100%; border-collapse: collapse; font-size: 0.875rem; }
        table th { background: var(--bg3); color: var(--muted); font-size: 0.7rem; font-weight: 600; letter-spacing: 1.5px; text-transform: uppercase; padding: 12px 20px; text-align: left; border-bottom: 1px solid var(--border); }
        table td { padding: 14px 20px; border-bottom: 1px solid var(--border); color: var(--text); vertical-align: middle; }
        table tr:last-child td { border-bottom: none; }
        table tr:hover td { background: rgba(255,255,255,0.03); }
        table td:nth-child(2) { color: var(--white); font-weight: 600; }
        table a { color: var(--muted); font-size: 0.75rem; font-weight: 600; text-decoration: none; padding: 4px 10px; border-radius: 6px; border: 1px solid var(--border); margin-right: 4px; transition: color .2s, border-color .2s, background .2s; display: inline-block; }
        table a:hover { color: var(--white); border-color: rgba(255,255,255,0.25); background: var(--bg3); }

        /* Capacity bar */
        .cap-wrap { display: flex; align-items: center; gap: 10px; }
        .cap-bar-bg { flex: 1; height: 6px; background: var(--bg3); border-radius: 10px; overflow: hidden; max-width: 100px; }
        .cap-bar { height: 100%; border-radius: 10px; background: linear-gradient(90deg, var(--green), #52d68a); }
        .cap-num { font-size: 0.875rem; font-weight: 600; color: var(--white); min-width: 36px; }

        /* Hall number badge */
        .hall-badge { display: inline-flex; align-items: center; justify-content: center; width: 36px; height: 36px; border-radius: 8px; background: rgba(39,174,96,.15); border: 1px solid rgba(39,174,96,.25); color: #52d68a; font-weight: 700; font-size: 0.9rem; }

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
        <a class="navbar-logo" href="Dashboard.aspx">CINE<span>TICK</span></a>
        <ul class="navbar-nav">
           <li><a href="Dashboard.aspx" >Dashboard</a></li>
 <li><a href="Customer.aspx">Customers</a></li>
 <li><a href="Theater.aspx">Theaters</a></li>
 <li><a href="hall.aspx"class="active">Halls</a></li>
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
        <h1 class="hero-title">Halls</h1>
        <p class="hero-sub">View, add, edit and remove screening hall records</p>
    </div>

    <div class="page">

        <!-- DATA SOURCE — exactly as you had it, unchanged -->
        <asp:SqlDataSource ID="SqlDataSource1" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="Oracle.ManagedDataAccess.Client"
            SelectCommand="SELECT HALL_ID,HALL_NUMBER,HALL_CAPACITY FROM HALL"
            InsertCommand="INSERT INTO HALL(HALL_ID,HALL_NUMBER,HALL_CAPACITY) VALUES(:HALL_ID,:HALL_NUMBER,:HALL_CAPACITY)"
            UpdateCommand="UPDATE HALL SET HALL_NUMBER=:HALL_NUMBER, HALL_CAPACITY=:HALL_CAPACITY WHERE HALL_ID=:HALL_ID"
            DeleteCommand="DELETE FROM HALL WHERE HALL_ID=:HALL_ID">
            <InsertParameters>
                <asp:Parameter Name="HALL_ID" />
                <asp:Parameter Name="HALL_NUMBER" />
                <asp:Parameter Name="HALL_CAPACITY" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="HALL_NUMBER" />
                <asp:Parameter Name="HALL_CAPACITY" />
                <asp:Parameter Name="HALL_ID" />
            </UpdateParameters>
            <DeleteParameters>
                <asp:Parameter Name="HALL_ID" />
            </DeleteParameters>
        </asp:SqlDataSource>

        <!-- INSERT CARD -->
        <div class="insert-card">
            <div class="insert-card-header">
                <div class="card-section-title">Add Record</div>
                <div class="card-title">New Hall</div>
            </div>
            <div class="insert-card-body">
                <asp:FormView ID="FormView1" runat="server"
                    DataSourceID="SqlDataSource1"
                    DataKeyNames="HALL_ID">

                    <ItemTemplate>
                        <asp:LinkButton ID="NewButton" runat="server"
                            CommandName="New" CssClass="btn-outline"
                            Text="+ Add New Hall" />
                    </ItemTemplate>

                    <InsertItemTemplate>
                        <div class="fv-grid">
                            <div class="fv-field">
                                <p>Hall ID</p>
                                <asp:TextBox runat="server" ID="HALL_IDTextBox"
                                    Text='<%# Bind("HALL_ID") %>' placeholder="e.g. H001" />
                            </div>
                            <div class="fv-field">
                                <p>Hall Number</p>
                                <asp:TextBox runat="server" ID="HALL_NUMBERTextBox"
                                    Text='<%# Bind("HALL_NUMBER") %>' placeholder="e.g. 1" />
                            </div>
                            <div class="fv-field">
                                <p>Capacity (seats)</p>
                                <asp:TextBox runat="server" ID="HALL_CAPACITYTextBox"
                                    Text='<%# Bind("HALL_CAPACITY") %>' placeholder="e.g. 200" />
                            </div>
                        </div>
                        <asp:LinkButton ID="InsertButton" runat="server"
                            CommandName="Insert" CssClass="btn" Text="Save Hall" />
                        <asp:LinkButton ID="CancelButton" runat="server"
                            CommandName="Cancel" CssClass="btn-cancel" Text="Cancel" />
                    </InsertItemTemplate>

                </asp:FormView>
            </div>
        </div>

        <!-- TABLE CARD -->
        <div class="table-card">
            <div class="table-card-header">
                <div class="card-section-title">Records</div>
                <div class="card-title">All Halls</div>
            </div>
            <div class="table-wrap">
                <asp:GridView ID="GridView1" runat="server"
                    AutoGenerateColumns="False"
                    DataSourceID="SqlDataSource1"
                    DataKeyNames="HALL_ID"
                    GridLines="None">
                    <Columns>
                        <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
                        <asp:BoundField DataField="HALL_ID"       HeaderText="Hall ID"     ReadOnly="True" />
                        <asp:BoundField DataField="HALL_NUMBER"   HeaderText="Hall Number" />
                        <asp:BoundField DataField="HALL_CAPACITY" HeaderText="Capacity" />
                    </Columns>
                    <EditRowStyle BackColor="#2a2a2a" />
                </asp:GridView>
            </div>
        </div>

    </div>
</form>

<script>
    var MAX_CAP = 500;
    document.querySelectorAll('table tr').forEach(function (row) {
        var cells = row.querySelectorAll('td');
        if (cells.length < 4) return;

        // Hall Number badge (index 2)
        var numCell = cells[2];
        if (numCell.textContent.trim()) {
            numCell.innerHTML = '<span class="hall-badge">' + numCell.textContent.trim() + '</span>';
        }

        // Capacity bar (index 3)
        var capCell = cells[3];
        var capVal = parseInt(capCell.textContent.trim(), 10);
        if (!isNaN(capVal)) {
            var pct = Math.min((capVal / MAX_CAP) * 100, 100).toFixed(1);
            capCell.innerHTML =
                '<div class="cap-wrap">' +
                '<span class="cap-num">' + capVal + '</span>' +
                '<div class="cap-bar-bg"><div class="cap-bar" style="width:' + pct + '%"></div></div>' +
                '</div>';
        }
    });
</script>
</body>
</html>

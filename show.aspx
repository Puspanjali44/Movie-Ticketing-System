<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="show.aspx.cs" Inherits="Movie_Ticketing_System.show" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Shows — CineTick</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://fonts.googleapis.com/css2?family=Bebas+Neue&family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
    <style>
        :root {
            --red:      #e50914;
            --red-dark: #b20710;
            --red-glow: rgba(229,9,20,0.2);
            --bg:       #141414;
            --bg2:      #1f1f1f;
            --bg3:      #2a2a2a;
            --surface:  #181818;
            --border:   rgba(255,255,255,0.08);
            --text:     #e5e5e5;
            --muted:    #888;
            --white:    #ffffff;
        }
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
        body { background: var(--bg); color: var(--text); font-family: 'Outfit', sans-serif; font-size: 15px; min-height: 100vh; }

        /* NAVBAR */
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

        /* HERO */
        .hero { padding: 48px 4% 32px; }
        .hero-label { display: inline-flex; align-items: center; gap: 8px; font-size: 0.72rem; font-weight: 600; letter-spacing: 2px; text-transform: uppercase; color: var(--red); margin-bottom: 10px; }
        .hero-label::before { content: ''; display: block; width: 24px; height: 2px; background: var(--red); }
        .hero-title { font-family: 'Bebas Neue', sans-serif; font-size: clamp(2.2rem, 4vw, 3.5rem); letter-spacing: 4px; color: var(--white); line-height: 1; margin-bottom: 8px; }
        .hero-sub { color: var(--muted); font-size: 0.875rem; }

        /* PAGE */
        .page { padding: 0 4% 60px; }

        /* INSERT CARD */
        .insert-card { background: var(--surface); border: 1px solid var(--border); border-radius: 12px; overflow: hidden; margin-bottom: 28px; animation: fadeUp .4s ease both; }
        .insert-card-header { padding: 18px 24px; border-bottom: 1px solid var(--border); position: relative; }
        .insert-card-header::before { content: ''; position: absolute; top: 0; left: 0; right: 0; height: 3px; background: linear-gradient(90deg, var(--red), transparent); }
        .card-section-title { font-size: 0.72rem; font-weight: 600; letter-spacing: 2px; text-transform: uppercase; color: var(--red); margin-bottom: 2px; }
        .card-title { font-size: 1rem; font-weight: 600; color: var(--white); }
        .insert-card-body { padding: 24px; }

        .fv-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(200px, 1fr)); gap: 16px; margin-bottom: 20px; }
        .fv-field label { display: block; font-size: 0.72rem; font-weight: 600; letter-spacing: 1px; text-transform: uppercase; color: var(--muted); margin-bottom: 6px; }
        .fv-field input[type=text], .fv-field input { width: 100%; background: var(--bg3); border: 1px solid var(--border); border-radius: 8px; color: var(--white); font-family: 'Outfit', sans-serif; font-size: 0.9rem; padding: 10px 14px; outline: none; transition: border-color .2s, box-shadow .2s; }
        .fv-field input:focus { border-color: var(--red); box-shadow: 0 0 0 3px var(--red-glow); }

        .btn-insert { background: var(--red); color: var(--white); border: none; border-radius: 8px; padding: 10px 24px; font-family: 'Outfit', sans-serif; font-size: 0.875rem; font-weight: 600; cursor: pointer; transition: background .2s, transform .15s; text-decoration: none; display: inline-block; }
        .btn-insert:hover { background: var(--red-dark); transform: translateY(-1px); }
        .btn-cancel { background: var(--bg3); color: var(--muted); border: 1px solid var(--border); border-radius: 8px; padding: 10px 20px; font-family: 'Outfit', sans-serif; font-size: 0.875rem; font-weight: 500; cursor: pointer; margin-left: 8px; transition: background .2s, color .2s; text-decoration: none; display: inline-block; }
        .btn-cancel:hover { background: var(--bg2); color: var(--white); }
        .btn-new { background: transparent; border: 1px solid var(--red); color: var(--red); border-radius: 8px; padding: 9px 20px; font-family: 'Outfit', sans-serif; font-size: 0.875rem; font-weight: 600; cursor: pointer; transition: background .2s, color .2s; text-decoration: none; display: inline-block; }
        .btn-new:hover { background: var(--red); color: var(--white); }

        /* TABLE CARD */
        .table-card { background: var(--surface); border: 1px solid var(--border); border-radius: 12px; overflow: hidden; animation: fadeUp .4s .1s ease both; }
        .table-card-header { padding: 18px 24px 16px; border-bottom: 1px solid var(--border); display: flex; align-items: center; justify-content: space-between; position: relative; }
        .table-card-header::before { content: ''; position: absolute; top: 0; left: 0; right: 0; height: 3px; background: linear-gradient(90deg, var(--red), transparent); }
        .table-wrap { overflow-x: auto; }

        table { width: 100%; border-collapse: collapse; font-size: 0.875rem; }
        table th { background: var(--bg3); color: var(--muted); font-size: 0.7rem; font-weight: 600; letter-spacing: 1.5px; text-transform: uppercase; padding: 12px 20px; text-align: left; border-bottom: 1px solid var(--border); }
        table td { padding: 14px 20px; border-bottom: 1px solid var(--border); color: var(--text); vertical-align: middle; }
        table tr:last-child td { border-bottom: none; }
        table tr:hover td { background: rgba(255,255,255,0.03); }
        table td:nth-child(2) { color: var(--white); font-weight: 600; }
        table td:nth-child(3) { color: var(--white); font-weight: 500; }
        table a { color: var(--muted); font-size: 0.75rem; font-weight: 600; text-decoration: none; letter-spacing: .5px; padding: 4px 10px; border-radius: 6px; border: 1px solid var(--border); margin-right: 4px; transition: color .2s, border-color .2s, background .2s; display: inline-block; }
        table a:hover { color: var(--white); border-color: rgba(255,255,255,0.25); background: var(--bg3); }

        /* TIME BADGE */
        .time-badge { display: inline-flex; align-items: center; gap: 5px; background: rgba(229,9,20,.1); color: #ff6b7a; border: 1px solid rgba(229,9,20,.2); border-radius: 20px; padding: 3px 12px; font-size: 0.75rem; font-weight: 600; }
        .time-badge::before { content: '🕐'; font-size: 0.7rem; }

        /* DATE BADGE */
        .date-badge { display: inline-block; background: rgba(41,128,232,.1); color: #6ab0f5; border: 1px solid rgba(41,128,232,.2); border-radius: 20px; padding: 3px 12px; font-size: 0.75rem; font-weight: 600; }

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
 <li><a href="show.aspx"class="active">Shows</a></li>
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
        <h1 class="hero-title">Shows</h1>
        <p class="hero-sub">View, add, edit and remove show schedules</p>
    </div>

    <div class="page">

        <!-- SqlDataSource — ProviderName FIXED -->
        <asp:SqlDataSource ID="SqlDataSource1" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="Oracle.ManagedDataAccess.Client"
            SelectCommand='SELECT "SHOW_ID", "SHOW_NAME", "SHOW_TIME", "SHOW_DATE" FROM "SHOW"'
            InsertCommand='INSERT INTO "SHOW" ("SHOW_ID", "SHOW_NAME", "SHOW_TIME", "SHOW_DATE") VALUES (:SHOW_ID, :SHOW_NAME, :SHOW_TIME, :SHOW_DATE)'
            UpdateCommand='UPDATE "SHOW" SET "SHOW_NAME" = :SHOW_NAME, "SHOW_TIME" = :SHOW_TIME, "SHOW_DATE" = :SHOW_DATE WHERE "SHOW_ID" = :SHOW_ID'
            DeleteCommand='DELETE FROM "SHOW" WHERE "SHOW_ID" = :SHOW_ID'>
            <DeleteParameters>
                <asp:Parameter Name="SHOW_ID" Type="String" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="SHOW_ID"   Type="String" />
                <asp:Parameter Name="SHOW_NAME" Type="String" />
                <asp:Parameter Name="SHOW_TIME" Type="String" />
                <asp:Parameter Name="SHOW_DATE" Type="String" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="SHOW_NAME" Type="String" />
                <asp:Parameter Name="SHOW_TIME" Type="String" />
                <asp:Parameter Name="SHOW_DATE" Type="String" />
                <asp:Parameter Name="SHOW_ID"   Type="String" />
            </UpdateParameters>
        </asp:SqlDataSource>

        <!-- INSERT FORM -->
        <div class="insert-card">
            <div class="insert-card-header">
                <div class="card-section-title">Add Record</div>
                <div class="card-title">New Show</div>
            </div>
            <div class="insert-card-body">
                <asp:FormView ID="FormView1" runat="server"
                    DataKeyNames="SHOW_ID"
                    DataSourceID="SqlDataSource1">

                    <ItemTemplate>
                        <asp:LinkButton ID="NewButton" runat="server"
                            CausesValidation="False" CommandName="New"
                            Text="+ Add New Show" CssClass="btn-new" />
                    </ItemTemplate>

                    <InsertItemTemplate>
                        <div class="fv-grid">
                            <div class="fv-field">
                                <label>Show ID</label>
                                <asp:TextBox ID="SHOW_IDTextBox" runat="server"
                                    Text='<%# Bind("SHOW_ID") %>' placeholder="e.g. SH001" />
                            </div>
                            <div class="fv-field">
                                <label>Show Name</label>
                                <asp:TextBox ID="SHOW_NAMETextBox" runat="server"
                                    Text='<%# Bind("SHOW_NAME") %>' placeholder="e.g. Morning Show" />
                            </div>
                            <div class="fv-field">
                                <label>Show Time</label>
                                <asp:TextBox ID="SHOW_TIMETextBox" runat="server"
                                    Text='<%# Bind("SHOW_TIME") %>' placeholder="e.g. 10:00 AM" />
                            </div>
                            <div class="fv-field">
                                <label>Show Date</label>
                                <asp:TextBox ID="SHOW_DATETextBox" runat="server"
                                    Text='<%# Bind("SHOW_DATE") %>' placeholder="e.g. 2024-06-01" />
                            </div>
                        </div>
                        <asp:LinkButton ID="InsertButton" runat="server"
                            CausesValidation="True" CommandName="Insert"
                            Text="Save Show" CssClass="btn-insert" />
                        <asp:LinkButton ID="InsertCancelButton" runat="server"
                            CausesValidation="False" CommandName="Cancel"
                            Text="Cancel" CssClass="btn-cancel" />
                    </InsertItemTemplate>

                </asp:FormView>
            </div>
        </div>

        <!-- SHOWS TABLE -->
        <div class="table-card">
            <div class="table-card-header">
                <div>
                    <div class="card-section-title">Records</div>
                    <div class="card-title">All Shows</div>
                </div>
            </div>
            <div class="table-wrap">
                <asp:GridView ID="GridView1" runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="SHOW_ID"
                    DataSourceID="SqlDataSource1"
                    GridLines="None">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                        <asp:BoundField DataField="SHOW_ID"   HeaderText="Show ID"   ReadOnly="True" SortExpression="SHOW_ID" />
                        <asp:BoundField DataField="SHOW_NAME" HeaderText="Show Name" SortExpression="SHOW_NAME" />
                        <asp:BoundField DataField="SHOW_TIME" HeaderText="Time"      SortExpression="SHOW_TIME" />
                        <asp:BoundField DataField="SHOW_DATE" HeaderText="Date"      SortExpression="SHOW_DATE" />
                    </Columns>
                    <EditRowStyle BackColor="#2a2a2a" />
                </asp:GridView>
            </div>
        </div>

    </div>
</form>

<script>
    // Wrap SHOW_TIME column in time badge (4th td = index 3)
    document.querySelectorAll('table tr').forEach(function(row) {
        var cells = row.querySelectorAll('td');
        if (cells.length < 5) return;

        // Time badge
        var timeCell = cells[3];
        if (timeCell.textContent.trim()) {
            timeCell.innerHTML = '<span class="time-badge">' + timeCell.textContent.trim() + '</span>';
        }

        // Date badge
        var dateCell = cells[4];
        if (dateCell.textContent.trim()) {
            dateCell.innerHTML = '<span class="date-badge">' + dateCell.textContent.trim() + '</span>';
        }
    });
</script>
</body>
</html>

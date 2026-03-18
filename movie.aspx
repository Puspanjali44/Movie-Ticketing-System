<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="movie.aspx.cs" Inherits="Movie_Ticketing_System.movie" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Movies — CineTick</title>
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
        body {
            background: var(--bg);
            color: var(--text);
            font-family: 'Outfit', sans-serif;
            font-size: 15px;
            min-height: 100vh;
        }

        /* ── NAVBAR ─────────────────────────────── */
        .navbar {
            position: sticky; top: 0; z-index: 999;
            background: rgba(20,20,20,0.97);
            backdrop-filter: blur(12px);
            border-bottom: 1px solid var(--border);
            display: flex; align-items: center; justify-content: space-between;
            padding: 0 4%; height: 68px;
        }
        .navbar-logo {
            font-family: 'Bebas Neue', sans-serif;
            font-size: 2rem; letter-spacing: 3px;
            color: var(--red); text-decoration: none;
        }
        .navbar-logo span { color: var(--white); }
        .navbar-nav { display: flex; align-items: center; gap: 28px; list-style: none; }
        .navbar-nav a {
            color: var(--muted); text-decoration: none;
            font-size: 0.875rem; font-weight: 500; letter-spacing: 0.5px;
            transition: color .2s; position: relative;
        }
        .navbar-nav a::after {
            content: ''; position: absolute; bottom: -4px; left: 0; right: 0;
            height: 2px; background: var(--red);
            transform: scaleX(0); transition: transform .2s;
        }
        .navbar-nav a:hover { color: var(--white); }
        .navbar-nav a:hover::after,
        .navbar-nav a.active::after { transform: scaleX(1); }
        .navbar-nav a.active { color: var(--white); }
        .avatar {
            width: 36px; height: 36px; border-radius: 6px;
            background: var(--red); display: flex; align-items: center;
            justify-content: center; font-weight: 700; font-size: 0.875rem;
        }

        /* ── HERO ───────────────────────────────── */
        .hero { padding: 48px 4% 32px; }
        .hero-label {
            display: inline-flex; align-items: center; gap: 8px;
            font-size: 0.72rem; font-weight: 600; letter-spacing: 2px;
            text-transform: uppercase; color: var(--red); margin-bottom: 10px;
        }
        .hero-label::before { content: ''; display: block; width: 24px; height: 2px; background: var(--red); }
        .hero-title {
            font-family: 'Bebas Neue', sans-serif;
            font-size: clamp(2.2rem, 4vw, 3.5rem);
            letter-spacing: 4px; color: var(--white); line-height: 1; margin-bottom: 8px;
        }
        .hero-sub { color: var(--muted); font-size: 0.875rem; }

        /* ── PAGE ───────────────────────────────── */
        .page { padding: 0 4% 60px; }

        /* ── INSERT CARD ────────────────────────── */
        .insert-card {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 12px;
            overflow: hidden;
            margin-bottom: 28px;
            animation: fadeUp .4s ease both;
        }
        .insert-card-header {
            padding: 18px 24px;
            border-bottom: 1px solid var(--border);
            position: relative;
        }
        .insert-card-header::before {
            content: '';
            position: absolute; top: 0; left: 0; right: 0; height: 3px;
            background: linear-gradient(90deg, var(--red), transparent);
        }
        .card-section-title {
            font-size: 0.72rem; font-weight: 600;
            letter-spacing: 2px; text-transform: uppercase; color: var(--red);
            margin-bottom: 2px;
        }
        .card-title {
            font-size: 1rem; font-weight: 600; color: var(--white);
        }
        .insert-card-body { padding: 24px; }

        /* FormView field grid */
        .fv-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
            gap: 16px;
            margin-bottom: 20px;
        }
        .fv-field label {
            display: block;
            font-size: 0.72rem; font-weight: 600;
            letter-spacing: 1px; text-transform: uppercase;
            color: var(--muted); margin-bottom: 6px;
        }
        .fv-field input[type=text],
        .fv-field input {
            width: 100%;
            background: var(--bg3);
            border: 1px solid var(--border);
            border-radius: 8px;
            color: var(--white);
            font-family: 'Outfit', sans-serif;
            font-size: 0.9rem;
            padding: 10px 14px;
            outline: none;
            transition: border-color .2s, box-shadow .2s;
        }
        .fv-field input:focus {
            border-color: var(--red);
            box-shadow: 0 0 0 3px var(--red-glow);
        }

        /* Genre badge colors on inputs (visual hint) */
        .genre-hint { font-size: 0.68rem; color: var(--muted); margin-top: 4px; }

        .btn-insert {
            background: var(--red); color: var(--white);
            border: none; border-radius: 8px;
            padding: 10px 24px;
            font-family: 'Outfit', sans-serif;
            font-size: 0.875rem; font-weight: 600;
            cursor: pointer;
            transition: background .2s, transform .15s;
            text-decoration: none; display: inline-block;
        }
        .btn-insert:hover { background: var(--red-dark); transform: translateY(-1px); }

        .btn-cancel {
            background: var(--bg3); color: var(--muted);
            border: 1px solid var(--border);
            border-radius: 8px; padding: 10px 20px;
            font-family: 'Outfit', sans-serif;
            font-size: 0.875rem; font-weight: 500;
            cursor: pointer; margin-left: 8px;
            transition: background .2s, color .2s;
            text-decoration: none; display: inline-block;
        }
        .btn-cancel:hover { background: var(--bg2); color: var(--white); }

        .btn-new {
            background: transparent;
            border: 1px solid var(--red); color: var(--red);
            border-radius: 8px; padding: 9px 20px;
            font-family: 'Outfit', sans-serif;
            font-size: 0.875rem; font-weight: 600;
            cursor: pointer;
            transition: background .2s, color .2s;
            text-decoration: none; display: inline-block;
        }
        .btn-new:hover { background: var(--red); color: var(--white); }

        /* ── TABLE CARD ─────────────────────────── */
        .table-card {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 12px;
            overflow: hidden;
            animation: fadeUp .4s .1s ease both;
        }
        .table-card-header {
            padding: 18px 24px 16px;
            border-bottom: 1px solid var(--border);
            display: flex; align-items: center; justify-content: space-between;
            position: relative;
        }
        .table-card-header::before {
            content: '';
            position: absolute; top: 0; left: 0; right: 0; height: 3px;
            background: linear-gradient(90deg, var(--red), transparent);
        }
        .table-wrap { overflow-x: auto; }

        /* GridView table */
        table { width: 100%; border-collapse: collapse; font-size: 0.875rem; }
        table th {
            background: var(--bg3);
            color: var(--muted);
            font-size: 0.7rem; font-weight: 600;
            letter-spacing: 1.5px; text-transform: uppercase;
            padding: 12px 20px; text-align: left;
            border-bottom: 1px solid var(--border);
        }
        table td {
            padding: 14px 20px;
            border-bottom: 1px solid var(--border);
            color: var(--text); vertical-align: middle;
        }
        table tr:last-child td { border-bottom: none; }
        table tr:hover td { background: rgba(255,255,255,0.03); }

        /* Movie ID column bold */
        table td:nth-child(2) { color: var(--white); font-weight: 600; font-variant-numeric: tabular-nums; }

        /* Movie title column */
        table td:nth-child(3) { color: var(--white); font-weight: 500; }

        /* Edit / Delete links */
        table a {
            color: var(--muted); font-size: 0.75rem; font-weight: 600;
            text-decoration: none; letter-spacing: .5px;
            padding: 4px 10px; border-radius: 6px;
            border: 1px solid var(--border);
            margin-right: 4px;
            transition: color .2s, border-color .2s, background .2s;
            display: inline-block;
        }
        table a:hover { color: var(--white); border-color: rgba(255,255,255,0.25); background: var(--bg3); }

        /* GENRE PILL */
        .genre-pill {
            display: inline-block;
            padding: 3px 12px; border-radius: 20px;
            font-size: 0.7rem; font-weight: 600; letter-spacing: .5px;
        }
        .genre-action  { background: rgba(229,9,20,.15);  color: #e50914; border: 1px solid rgba(229,9,20,.25); }
        .genre-scifi   { background: rgba(41,128,232,.15); color: #4a9eff; border: 1px solid rgba(41,128,232,.25); }
        .genre-drama   { background: rgba(155,89,182,.15); color: #c39bd3; border: 1px solid rgba(155,89,182,.25); }
        .genre-comedy  { background: rgba(241,196,15,.12); color: #f1c40f; border: 1px solid rgba(241,196,15,.25); }
        .genre-horror  { background: rgba(52,52,52,.5);    color: #aaa;    border: 1px solid rgba(255,255,255,.1); }
        .genre-default { background: rgba(255,255,255,.06); color: #aaa;   border: 1px solid rgba(255,255,255,.1); }

        /* SCROLLBAR */
        ::-webkit-scrollbar { width: 6px; height: 6px; }
        ::-webkit-scrollbar-track { background: var(--bg2); }
        ::-webkit-scrollbar-thumb { background: #444; border-radius: 3px; }
        ::-webkit-scrollbar-thumb:hover { background: #666; }

        /* ANIMATION */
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
<li><a href="movie.aspx"class="active">Movies</a></li>
       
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
        <h1 class="hero-title">Movies</h1>
        <p class="hero-sub">View, add, edit and remove movie records</p>
    </div>

    <div class="page">

        <!-- SqlDataSource — ProviderName FIXED -->
        <asp:SqlDataSource ID="SqlDataSource1" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="Oracle.ManagedDataAccess.Client"
            SelectCommand='SELECT "MOVIE_ID", "MOVIE_TITLE", "LANGUAGE", "DURATION", "GENRE", "RELEASE_DATE" FROM "MOVIE"'
            InsertCommand='INSERT INTO "MOVIE" ("MOVIE_ID", "MOVIE_TITLE", "LANGUAGE", "DURATION", "GENRE", "RELEASE_DATE") VALUES (:MOVIE_ID, :MOVIE_TITLE, :LANGUAGE, :DURATION, :GENRE, :RELEASE_DATE)'
            UpdateCommand='UPDATE "MOVIE" SET "MOVIE_TITLE" = :MOVIE_TITLE, "LANGUAGE" = :LANGUAGE, "DURATION" = :DURATION, "GENRE" = :GENRE, "RELEASE_DATE" = :RELEASE_DATE WHERE "MOVIE_ID" = :MOVIE_ID'
            DeleteCommand='DELETE FROM "MOVIE" WHERE "MOVIE_ID" = :MOVIE_ID'>
            <DeleteParameters>
                <asp:Parameter Name="MOVIE_ID" Type="String" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="MOVIE_ID"     Type="String" />
                <asp:Parameter Name="MOVIE_TITLE"  Type="String" />
                <asp:Parameter Name="LANGUAGE"     Type="String" />
                <asp:Parameter Name="DURATION"     Type="String" />
                <asp:Parameter Name="GENRE"        Type="String" />
                <asp:Parameter Name="RELEASE_DATE" Type="String" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="MOVIE_TITLE"  Type="String" />
                <asp:Parameter Name="LANGUAGE"     Type="String" />
                <asp:Parameter Name="DURATION"     Type="String" />
                <asp:Parameter Name="GENRE"        Type="String" />
                <asp:Parameter Name="RELEASE_DATE" Type="String" />
                <asp:Parameter Name="MOVIE_ID"     Type="String" />
            </UpdateParameters>
        </asp:SqlDataSource>

        <!-- INSERT FORM CARD -->
        <div class="insert-card">
            <div class="insert-card-header">
                <div class="card-section-title">Add Record</div>
                <div class="card-title">New Movie</div>
            </div>
            <div class="insert-card-body">
                <asp:FormView ID="FormView1" runat="server"
                    DataKeyNames="MOVIE_ID"
                    DataSourceID="SqlDataSource1">

                    <ItemTemplate>
                        <asp:LinkButton ID="NewButton" runat="server"
                            CausesValidation="False"
                            CommandName="New"
                            Text="+ Add New Movie"
                            CssClass="btn-new" />
                    </ItemTemplate>

                    <InsertItemTemplate>
                        <div class="fv-grid">
                            <div class="fv-field">
                                <label>Movie ID</label>
                                <asp:TextBox ID="MOVIE_IDTextBox" runat="server"
                                    Text='<%# Bind("MOVIE_ID") %>'
                                    placeholder="e.g. M005" />
                            </div>
                            <div class="fv-field">
                                <label>Movie Title</label>
                                <asp:TextBox ID="MOVIE_TITLETextBox" runat="server"
                                    Text='<%# Bind("MOVIE_TITLE") %>'
                                    placeholder="e.g. Inception" />
                            </div>
                            <div class="fv-field">
                                <label>Language</label>
                                <asp:TextBox ID="LANGUAGETextBox" runat="server"
                                    Text='<%# Bind("LANGUAGE") %>'
                                    placeholder="e.g. English" />
                            </div>
                            <div class="fv-field">
                                <label>Duration</label>
                                <asp:TextBox ID="DURATIONTextBox" runat="server"
                                    Text='<%# Bind("DURATION") %>'
                                    placeholder="e.g. 2.5 Hours" />
                            </div>
                            <div class="fv-field">
                                <label>Genre</label>
                                <asp:TextBox ID="GENRETextBox" runat="server"
                                    Text='<%# Bind("GENRE") %>'
                                    placeholder="e.g. Action" />
                            </div>
                            <div class="fv-field">
                                <label>Release Date</label>
                                <asp:TextBox ID="RELEASE_DATETextBox" runat="server"
                                    Text='<%# Bind("RELEASE_DATE") %>'
                                    placeholder="e.g. 2024-01-15" />
                            </div>
                        </div>
                        <asp:LinkButton ID="InsertButton" runat="server"
                            CausesValidation="True"
                            CommandName="Insert"
                            Text="Save Movie"
                            CssClass="btn-insert" />
                        <asp:LinkButton ID="InsertCancelButton" runat="server"
                            CausesValidation="False"
                            CommandName="Cancel"
                            Text="Cancel"
                            CssClass="btn-cancel" />
                    </InsertItemTemplate>

                </asp:FormView>
            </div>
        </div>

        <!-- MOVIES TABLE -->
        <div class="table-card">
            <div class="table-card-header">
                <div>
                    <div class="card-section-title">Records</div>
                    <div class="card-title">All Movies</div>
                </div>
            </div>
            <div class="table-wrap">
                <asp:GridView ID="GridView1" runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="MOVIE_ID"
                    DataSourceID="SqlDataSource1"
                    GridLines="None">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                        <asp:BoundField DataField="MOVIE_ID"     HeaderText="ID"           ReadOnly="True" SortExpression="MOVIE_ID" />
                        <asp:BoundField DataField="MOVIE_TITLE"  HeaderText="Title"         SortExpression="MOVIE_TITLE" />
                        <asp:BoundField DataField="LANGUAGE"     HeaderText="Language"      SortExpression="LANGUAGE" />
                        <asp:BoundField DataField="DURATION"     HeaderText="Duration"      SortExpression="DURATION" />
                        <asp:BoundField DataField="GENRE"        HeaderText="Genre"         SortExpression="GENRE" />
                        <asp:BoundField DataField="RELEASE_DATE" HeaderText="Release Date"  SortExpression="RELEASE_DATE" />
                    </Columns>
                    <EditRowStyle BackColor="#2a2a2a" />
                </asp:GridView>
            </div>
        </div>

    </div>
</form>

<script>
    // Colorize Genre column (6th td = index 5 after command + 5 fields)
    document.querySelectorAll('table tr').forEach(function(row) {
        var cells = row.querySelectorAll('td');
        if (cells.length < 6) return;
        var genreCell = cells[5]; // GENRE column
        var genre = genreCell.textContent.trim().toLowerCase();
        var cls = genre.includes('action') ? 'genre-action'
                : genre.includes('sci')    ? 'genre-scifi'
                : genre.includes('drama')  ? 'genre-drama'
                : genre.includes('comedy') ? 'genre-comedy'
                : genre.includes('horror') ? 'genre-horror'
                : 'genre-default';
        genreCell.innerHTML = '<span class="genre-pill ' + cls + '">' + genreCell.textContent.trim() + '</span>';
    });
</script>
</body>
</html>

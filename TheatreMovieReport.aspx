<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TheatreMovieReport.aspx.cs" Inherits="MovieTicketing.TheatreMovieReport" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Theatre Movie Report</title>
    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet"/>
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
    <style>
        body { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; }
        .navbar-custom { background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%); box-shadow: 0 4px 15px rgba(0,0,0,.2); padding: 15px 0; }
        .navbar-custom .navbar-brand { color: white; font-size: 1.5rem; font-weight: 700; }
        .navbar-custom .nav-link { color: rgba(255,255,255,.9); padding: 8px 15px; border-radius: 6px; }
        .navbar-custom .nav-link:hover { background-color: rgba(255,255,255,.1); }
        .navbar-custom .dropdown-menu { background-color: #2a5298; border: none; }
        .navbar-custom .dropdown-item { color: white; padding: 10px 20px; }
        .navbar-custom .dropdown-item:hover { background-color: rgba(255,255,255,.1); }
        .navbar-custom .dropdown-item i { margin-right: 10px; width: 20px; }
        .page-card { background: white; border-radius: 12px; padding: 30px; margin-top: 30px; box-shadow: 0 10px 40px rgba(0,0,0,.2); }
        .filter-card { background: #f8f9ff; border: 1px solid #dee2e6; border-radius: 8px; padding: 20px; margin-bottom: 25px; }
        .table thead th { background: linear-gradient(135deg, #1e3c72, #2a5298); color: white; }
        .section-title { color: #1e3c72; font-weight: 700; border-left: 4px solid #2a5298; padding-left: 12px; margin-bottom: 20px; }
        .result-info { background: #e8f4f8; border-left: 4px solid #2a5298; padding: 12px 16px; border-radius: 4px; margin-bottom: 16px; }
    </style>
</head>
<body>
<form id="form1" runat="server">
    <nav class="navbar navbar-expand-lg navbar-custom">
        <div class="container">
            <a class="navbar-brand" href="Dashboard.aspx"><i class="fas fa-film"></i> Movie Ticketing System</a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav ml-auto">
                    <li class="nav-item"><a class="nav-link" href="Dashboard.aspx"><i class="fas fa-home"></i> Dashboard</a></li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle active" href="#" data-toggle="dropdown"><i class="fas fa-database"></i> Manage Tables</a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="Movie.aspx"><i class="fas fa-film"></i> Movies</a>
                            <a class="dropdown-item" href="Theatre.aspx"><i class="fas fa-building"></i> Theatres</a>
                            <a class="dropdown-item" href="Hall.aspx"><i class="fas fa-door-open"></i> Halls</a>
                            <a class="dropdown-item" href="Show.aspx"><i class="fas fa-calendar-alt"></i> Shows</a>
                            <a class="dropdown-item" href="Show_Time.aspx"><i class="fas fa-clock"></i> Show Times</a>
                            <a class="dropdown-item" href="Customer.aspx"><i class="fas fa-users"></i> Customers</a>
                            <a class="dropdown-item" href="Ticket.aspx"><i class="fas fa-ticket-alt"></i> Tickets</a>
                            <a class="dropdown-item" href="Payment.aspx"><i class="fas fa-dollar-sign"></i> Payments</a>
                            <div class="dropdown-divider"></div>
                            <a class="dropdown-item" href="UserTicketReport.aspx"><i class="fas fa-user-clock"></i> User Ticket Report</a>
                            <a class="dropdown-item active" href="TheatreMovieReport.aspx"><i class="fas fa-building"></i> Theatre Movie Report</a>
                            <a class="dropdown-item" href="OccupancyReport.aspx"><i class="fas fa-chart-bar"></i> Occupancy Report</a>
                        </div>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container">
        <div class="page-card">
            <h3 class="section-title"><i class="fas fa-building"></i> Theatre City Hall - Movie &amp; Show Time Report</h3>

            <div class="filter-card">
                <div class="form-row align-items-end">
                    <div class="col-md-4">
                        <label><strong>Select Theatre</strong></label>
                        <asp:DropDownList ID="ddlTheatre" runat="server" CssClass="form-control"
                            AutoPostBack="true" OnSelectedIndexChanged="ddlTheatre_Changed"/>
                    </div>
                    <div class="col-md-4">
                        <label><strong>Select Hall</strong></label>
                        <asp:DropDownList ID="ddlHall" runat="server" CssClass="form-control"/>
                    </div>
                    <div class="col-md-4">
                        <label><strong>Show Date (optional)</strong></label>
                        <asp:TextBox ID="txtDate" runat="server" CssClass="form-control" TextMode="Date"/>
                    </div>
                </div>
                <div class="form-row mt-3">
                    <div class="col-md-2">
                        <asp:Button ID="btnSearch" runat="server" Text="Get Schedule"
                            CssClass="btn btn-primary btn-block" OnClick="btnSearch_Click"/>
                    </div>
                    <div class="col-md-2">
                        <asp:Button ID="btnClear" runat="server" Text="Clear"
                            CssClass="btn btn-secondary btn-block" OnClick="btnClear_Click"/>
                    </div>
                </div>
            </div>

            <asp:Label ID="lblMessage" runat="server" Visible="false"/>

            <asp:Panel ID="pnlResults" runat="server" Visible="false">
                <div class="result-info">
                    <asp:Label ID="lblResultInfo" runat="server"/>
                </div>
                <div class="table-responsive">
                    <asp:GridView ID="gvResults" runat="server" CssClass="table table-bordered table-hover"
                        AutoGenerateColumns="False" GridLines="None">
                        <Columns>
                            <asp:BoundField DataField="THEATRE_NAME"  HeaderText="Theatre"/>
                            <asp:BoundField DataField="THEATRE_CITY"  HeaderText="City"/>
                            <asp:BoundField DataField="HALL_ID"       HeaderText="Hall ID"/>
                            <asp:BoundField DataField="HALL_CAPACITY" HeaderText="Capacity"/>
                            <asp:BoundField DataField="MOVIE_TITLE"   HeaderText="Movie"/>
                            <asp:BoundField DataField="LANGUAGE"      HeaderText="Language"/>
                            <asp:BoundField DataField="GENRE"         HeaderText="Genre"/>
                            <asp:BoundField DataField="SHOW_DATE"     HeaderText="Show Date" DataFormatString="{0:dd-MMM-yyyy}"/>
                            <asp:BoundField DataField="SHOW_TIME"     HeaderText="Show Time"/>
                        </Columns>
                    </asp:GridView>
                </div>
            </asp:Panel>
        </div>
    </div>
</form>
</body>
</html>

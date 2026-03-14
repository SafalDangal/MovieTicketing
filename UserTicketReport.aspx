<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserTicketReport.aspx.cs" Inherits="MovieTicketing.UserTicketReport" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Ticket Report</title>
    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet"/>
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
    <style>
        body { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; }
        .navbar-custom { background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%); box-shadow: 0 4px 15px rgba(0,0,0,.2); padding: 15px 0; }
        .navbar-custom .navbar-brand { color: white; font-size: 1.5rem; font-weight: 700; }
        .navbar-custom .nav-link { color: rgba(255,255,255,.9); font-weight: 500; padding: 8px 15px; border-radius: 6px; }
        .navbar-custom .nav-link:hover { background-color: rgba(255,255,255,.1); color: white; }
        .navbar-custom .dropdown-menu { background-color: #2a5298; border: none; }
        .navbar-custom .dropdown-item { color: white; padding: 10px 20px; }
        .navbar-custom .dropdown-item:hover { background-color: rgba(255,255,255,.1); }
        .navbar-custom .dropdown-item i { margin-right: 10px; width: 20px; }
        .page-card { background: white; border-radius: 12px; padding: 30px; margin-top: 30px; box-shadow: 0 10px 40px rgba(0,0,0,.2); }
        .filter-card { background: #f8f9ff; border: 1px solid #dee2e6; border-radius: 8px; padding: 20px; margin-bottom: 25px; }
        .info-card { background: linear-gradient(135deg, #1e3c72, #2a5298); color: white; border-radius: 8px; padding: 20px; margin-bottom: 20px; }
        .info-card .info-label { font-size: 0.8rem; opacity: .8; text-transform: uppercase; }
        .info-card .info-value { font-size: 1.4rem; font-weight: 700; }
        .table thead th { background: linear-gradient(135deg, #1e3c72, #2a5298); color: white; }
        .badge-confirmed { background: #28a745; color: white; }
        .section-title { color: #1e3c72; font-weight: 700; border-left: 4px solid #2a5298; padding-left: 12px; margin-bottom: 20px; }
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
                            <a class="dropdown-item active" href="UserTicketReport.aspx"><i class="fas fa-user-clock"></i> User Ticket Report</a>
                            <a class="dropdown-item" href="TheatreMovieReport.aspx"><i class="fas fa-building"></i> Theatre Movie Report</a>
                            <a class="dropdown-item" href="OccupancyReport.aspx"><i class="fas fa-chart-bar"></i> Occupancy Report</a>
                        </div>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container">
        <div class="page-card">
            <h3 class="section-title"><i class="fas fa-user-clock"></i> User Ticket Report (6-Month Period)</h3>

            <!-- FILTER PANEL -->
            <div class="filter-card">
                <div class="form-row align-items-end">
                    <div class="col-md-4">
                        <label><strong>Select Customer</strong></label>
                        <asp:DropDownList ID="ddlCustomer" runat="server" CssClass="form-control"/>
                    </div>
                    <div class="col-md-3">
                        <label><strong>From Date</strong></label>
                        <asp:TextBox ID="txtFrom" runat="server" CssClass="form-control" TextMode="Date"/>
                    </div>
                    <div class="col-md-3">
                        <label><strong>To Date</strong></label>
                        <asp:TextBox ID="txtTo" runat="server" CssClass="form-control" TextMode="Date"/>
                    </div>
                    <div class="col-md-2">
                        <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary btn-block" OnClick="btnSearch_Click"/>
                    </div>
                </div>
            </div>

            <!-- MESSAGE -->
            <asp:Label ID="lblMessage" runat="server" Visible="false"/>

            <!-- CUSTOMER INFO CARDS -->
            <asp:Panel ID="pnlResults" runat="server" Visible="false">
                <div class="info-card">
                    <div class="row">
                        <div class="col-md-3">
                            <div class="info-label">Customer Name</div>
                            <div class="info-value"><asp:Label ID="lblCustName" runat="server"/></div>
                        </div>
                        <div class="col-md-3">
                            <div class="info-label">Address</div>
                            <div class="info-value"><asp:Label ID="lblCustAddr" runat="server"/></div>
                        </div>
                        <div class="col-md-3">
                            <div class="info-label">Tickets Found</div>
                            <div class="info-value"><asp:Label ID="lblTicketCount" runat="server"/></div>
                        </div>
                        <div class="col-md-3">
                            <div class="info-label">Total Spent (NPR)</div>
                            <div class="info-value">NPR <asp:Label ID="lblTotalSpent" runat="server"/></div>
                        </div>
                    </div>
                </div>

                <!-- RESULTS GRID -->
                <h5 class="section-title">Ticket History</h5>
                <div class="table-responsive">
                    <asp:GridView ID="gvResults" runat="server" CssClass="table table-bordered table-hover"
                        AutoGenerateColumns="False" GridLines="None">
                        <Columns>
                            <asp:BoundField DataField="TICKET_ID"      HeaderText="Ticket ID"/>
                            <asp:BoundField DataField="MOVIE_TITLE"    HeaderText="Movie"/>
                            <asp:BoundField DataField="THEATRE_NAME"   HeaderText="Theatre"/>
                            <asp:BoundField DataField="THEATRE_CITY"   HeaderText="City"/>
                            <asp:BoundField DataField="SHOW_DATE"      HeaderText="Show Date"   DataFormatString="{0:dd-MMM-yyyy}"/>
                            <asp:BoundField DataField="SHOW_TIME"      HeaderText="Show Time"/>
                            <asp:BoundField DataField="TICKET_PRICE"   HeaderText="Price (NPR)" DataFormatString="{0:N0}"/>
                            <asp:BoundField DataField="TICKET_STATUS"  HeaderText="Status"/>
                            <asp:BoundField DataField="PAYMENT_METHOD" HeaderText="Payment"/>
                            <asp:BoundField DataField="BOOKING_TIME"   HeaderText="Booked On"   DataFormatString="{0:dd-MMM-yyyy HH:mm}"/>
                        </Columns>
                    </asp:GridView>
                </div>
            </asp:Panel>
        </div>
    </div>
</form>
</body>
</html>

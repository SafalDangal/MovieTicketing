<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Theatre.aspx.cs" Inherits="MovieTicketing.Theatre" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Theatre Management</title>
    <!-- Include Bootstrap CSS -->
    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Include Font Awesome for icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet" />
    <!-- Include jQuery and Bootstrap JS -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
    <style>
        body { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; }
        .navbar-custom { background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%); box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2); padding: 15px 0; }
        .navbar-custom .navbar-brand { color: white; font-size: 1.5rem; font-weight: 700; }
        .navbar-custom .navbar-brand i { margin-right: 10px; font-size: 1.8rem; }
        .navbar-custom .nav-link { color: rgba(255, 255, 255, 0.9); font-weight: 500; padding: 8px 15px; margin: 0 5px; border-radius: 6px; transition: all 0.3s ease; }
        .navbar-custom .nav-link:hover { background-color: rgba(255, 255, 255, 0.1); color: white; }
        .navbar-custom .nav-link.active { background-color: rgba(255, 255, 255, 0.2); }
        .navbar-custom .dropdown-menu { background-color: #2a5298; border: none; box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2); }
        .navbar-custom .dropdown-item { color: white; padding: 10px 20px; transition: all 0.3s ease; }
        .navbar-custom .dropdown-item:hover { background-color: rgba(255, 255, 255, 0.1); }
        .navbar-custom .dropdown-item i { margin-right: 10px; width: 20px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Navigation Bar -->
        <nav class="navbar navbar-expand-lg navbar-custom">
            <div class="container">
                <a class="navbar-brand" href="Dashboard.aspx"><i class="fas fa-film"></i> Movie Ticketing System</a>
                <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav" style="background-color: rgba(255,255,255,0.1); border: none;">
                    <span style="color: white;"><i class="fas fa-bars"></i></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ml-auto">
                        <li class="nav-item"><a class="nav-link" href="Dashboard.aspx"><i class="fas fa-home"></i> Dashboard</a></li>
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle active" href="#" id="navbarDropdown" role="button" data-toggle="dropdown"><i class="fas fa-database"></i> Manage Tables</a>
                            <div class="dropdown-menu">
                                <a class="dropdown-item" href="Movie.aspx"><i class="fas fa-film"></i> Movies</a>
                                <a class="dropdown-item active" href="Theatre.aspx"><i class="fas fa-building"></i> Theatres</a>
                                <a class="dropdown-item" href="Hall.aspx"><i class="fas fa-door-open"></i> Halls</a>
                                <a class="dropdown-item" href="Show.aspx"><i class="fas fa-calendar-alt"></i> Shows</a>
                                <a class="dropdown-item" href="Show_Time.aspx"><i class="fas fa-clock"></i> Show Times</a>
                                <a class="dropdown-item" href="Customer.aspx"><i class="fas fa-users"></i> Customers</a>
                                <a class="dropdown-item" href="Ticket.aspx"><i class="fas fa-ticket-alt"></i> Tickets</a>
                                <a class="dropdown-item" href="Payment.aspx"><i class="fas fa-dollar-sign"></i> Payments</a>
                                <div class="dropdown-divider"></div>
                                <a class="dropdown-item" href="UserTicketReport.aspx"><i class="fas fa-user-clock"></i> User Ticket Report</a>
                                <a class="dropdown-item" href="TheatreMovieReport.aspx"><i class="fas fa-building"></i> Theatre Movie Report</a>
                                <a class="dropdown-item" href="OccupancyReport.aspx"><i class="fas fa-chart-bar"></i> Occupancy Report</a>
                            </div>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>
        <div class="container mt-5">
            <h1 class="text-center mb-4">Theatre Management</h1>
            <div class="card">
                <div class="card-body">
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="THEATRE_ID" DataSourceID="SqlDataSource1" CssClass="table table-bordered table-hover">
                        <Columns>
                            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                            <asp:BoundField DataField="THEATRE_ID" HeaderText="THEATRE_ID" ReadOnly="True" SortExpression="THEATRE_ID" />
                            <asp:BoundField DataField="THEATRE_NAME" HeaderText="THEATRE_NAME" SortExpression="THEATRE_NAME" />
                            <asp:BoundField DataField="THEATRE_CITY" HeaderText="THEATRE_CITY" SortExpression="THEATRE_CITY" />
                        </Columns>
                    </asp:GridView>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM &quot;THEATRE&quot; WHERE &quot;THEATRE_ID&quot; = :THEATRE_ID" InsertCommand="INSERT INTO &quot;THEATRE&quot; (&quot;THEATRE_ID&quot;, &quot;THEATRE_NAME&quot;, &quot;THEATRE_CITY&quot;) VALUES (:THEATRE_ID, :THEATRE_NAME, :THEATRE_CITY)" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT &quot;THEATRE_ID&quot;, &quot;THEATRE_NAME&quot;, &quot;THEATRE_CITY&quot; FROM &quot;THEATRE&quot;" UpdateCommand="UPDATE &quot;THEATRE&quot; SET &quot;THEATRE_NAME&quot; = :THEATRE_NAME, &quot;THEATRE_CITY&quot; = :THEATRE_CITY WHERE &quot;THEATRE_ID&quot; = :THEATRE_ID">
                        <DeleteParameters>
                            <asp:Parameter Name="THEATRE_ID" Type="Decimal" />
                        </DeleteParameters>
                        <InsertParameters>
                            <asp:Parameter Name="THEATRE_ID" Type="Decimal" />
                            <asp:Parameter Name="THEATRE_NAME" Type="String" />
                            <asp:Parameter Name="THEATRE_CITY" Type="String" />
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="THEATRE_NAME" Type="String" />
                            <asp:Parameter Name="THEATRE_CITY" Type="String" />
                            <asp:Parameter Name="THEATRE_ID" Type="Decimal" />
                        </UpdateParameters>
                    </asp:SqlDataSource>
                    <asp:FormView ID="FormView1" runat="server" DataKeyNames="THEATRE_ID" DataSourceID="SqlDataSource1" CssClass="mt-4">
                <EditItemTemplate>
                    <div class="form-group">
                        <label for="THEATRE_IDLabel1">THEATRE_ID:</label>
                        <asp:Label ID="THEATRE_IDLabel1" runat="server" Text='<%# Eval("THEATRE_ID") %>' CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label for="THEATRE_NAMETextBox">THEATRE_NAME:</label>
                        <asp:TextBox ID="THEATRE_NAMETextBox" runat="server" Text='<%# Bind("THEATRE_NAME") %>' CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label for="THEATRE_CITYTextBox">THEATRE_CITY:</label>
                        <asp:TextBox ID="THEATRE_CITYTextBox" runat="server" Text='<%# Bind("THEATRE_CITY") %>' CssClass="form-control" />
                    </div>
                    <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Update" CssClass="btn btn-primary" />
                    <asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary" />
                </EditItemTemplate>
                <InsertItemTemplate>
                    <div class="form-group">
                        <label for="THEATRE_IDTextBox">THEATRE_ID:</label>
                        <asp:TextBox ID="THEATRE_IDTextBox" runat="server" Text='<%# Bind("THEATRE_ID") %>' CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label for="THEATRE_NAMETextBox">THEATRE_NAME:</label>
                        <asp:TextBox ID="THEATRE_NAMETextBox" runat="server" Text='<%# Bind("THEATRE_NAME") %>' CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label for="THEATRE_CITYTextBox">THEATRE_CITY:</label>
                        <asp:TextBox ID="THEATRE_CITYTextBox" runat="server" Text='<%# Bind("THEATRE_CITY") %>' CssClass="form-control" />
                    </div>
                    <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert" CssClass="btn btn-success" />
                    <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary" />
                </InsertItemTemplate>
                <ItemTemplate>
                    <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="Insert" CssClass="btn btn-success" />
                </ItemTemplate>
            </asp:FormView>
                </div>
            </div>
        </div>
    </form>
</body>
</html>

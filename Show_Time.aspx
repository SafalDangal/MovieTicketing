<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Show_Time.aspx.cs" Inherits="MovieTicketing.Show_Time" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Show Time Management</title>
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
                                <a class="dropdown-item" href="Theatre.aspx"><i class="fas fa-building"></i> Theatres</a>
                                <a class="dropdown-item" href="Hall.aspx"><i class="fas fa-door-open"></i> Halls</a>
                                <a class="dropdown-item" href="Show.aspx"><i class="fas fa-calendar-alt"></i> Shows</a>
                                <a class="dropdown-item active" href="Show_Time.aspx"><i class="fas fa-clock"></i> Show Times</a>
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
            <h1 class="text-center mb-4">Show Time Management</h1>
            <div class="card">
                <div class="card-body">
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="SHOW_TIME_ID" DataSourceID="SqlDataSource1" CssClass="table table-bordered table-hover">
                        <Columns>
                            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                            <asp:BoundField DataField="SHOW_TIME_ID" HeaderText="SHOW_TIME_ID" ReadOnly="True" SortExpression="SHOW_TIME_ID" />
                            <asp:BoundField DataField="SHOW_ID" HeaderText="SHOW_ID" SortExpression="SHOW_ID" />
                            <asp:BoundField DataField="SHOW_TIME" HeaderText="SHOW_TIME" SortExpression="SHOW_TIME" />
                        </Columns>
                    </asp:GridView>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM &quot;SHOW_TIME&quot; WHERE &quot;SHOW_TIME_ID&quot; = :SHOW_TIME_ID" InsertCommand="INSERT INTO &quot;SHOW_TIME&quot; (&quot;SHOW_TIME_ID&quot;, &quot;SHOW_ID&quot;, &quot;SHOW_TIME&quot;) VALUES (:SHOW_TIME_ID, :SHOW_ID, :SHOW_TIME)" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT &quot;SHOW_TIME_ID&quot;, &quot;SHOW_ID&quot;, &quot;SHOW_TIME&quot; FROM &quot;SHOW_TIME&quot;" UpdateCommand="UPDATE &quot;SHOW_TIME&quot; SET &quot;SHOW_ID&quot; = :SHOW_ID, &quot;SHOW_TIME&quot; = :SHOW_TIME WHERE &quot;SHOW_TIME_ID&quot; = :SHOW_TIME_ID">
                        <DeleteParameters>
                            <asp:Parameter Name="SHOW_TIME_ID" Type="Decimal" />
                        </DeleteParameters>
                        <InsertParameters>
                            <asp:Parameter Name="SHOW_TIME_ID" Type="Decimal" />
                            <asp:Parameter Name="SHOW_ID" Type="Decimal" />
                            <asp:Parameter Name="SHOW_TIME" Type="String" />
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="SHOW_ID" Type="Decimal" />
                            <asp:Parameter Name="SHOW_TIME" Type="String" />
                            <asp:Parameter Name="SHOW_TIME_ID" Type="Decimal" />
                        </UpdateParameters>
                    </asp:SqlDataSource>
                    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT &quot;SHOW_TIME_ID&quot;, &quot;SHOW_TIME&quot; FROM &quot;SHOW_TIME&quot;"></asp:SqlDataSource>
                    <asp:FormView ID="FormView1" runat="server" DataKeyNames="SHOW_TIME_ID" DataSourceID="SqlDataSource1" CssClass="mt-4">
                <EditItemTemplate>
                    <div class="form-group">
                        <label for="SHOW_TIME_IDLabel1">SHOW_TIME_ID:</label>
                        <asp:Label ID="SHOW_TIME_IDLabel1" runat="server" Text='<%# Eval("SHOW_TIME_ID") %>' CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label for="SHOW_IDTextBox">SHOW_ID:</label>
                        <asp:TextBox ID="SHOW_IDTextBox" runat="server" Text='<%# Bind("SHOW_ID") %>' CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label for="DropDownList1">SHOW_TIME:</label>
                        <asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="SqlDataSource2" DataTextField="SHOW_TIME" DataValueField="SHOW_TIME_ID" SelectedValue='<%# Bind("SHOW_TIME_ID") %>' CssClass="form-control">
                        </asp:DropDownList>
                    </div>
                    <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Update" CssClass="btn btn-primary" />
                    <asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary" />
                </EditItemTemplate>
                <InsertItemTemplate>
                    <div class="form-group">
                        <label for="SHOW_TIME_IDTextBox">SHOW_TIME_ID:</label>
                        <asp:TextBox ID="SHOW_TIME_IDTextBox" runat="server" Text='<%# Bind("SHOW_TIME_ID") %>' CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label for="SHOW_IDTextBox">SHOW_ID:</label>
                        <asp:TextBox ID="SHOW_IDTextBox" runat="server" Text='<%# Bind("SHOW_ID") %>' CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label for="DropDownList1">SHOW_TIME:</label>
                        <asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="SqlDataSource2" DataTextField="SHOW_TIME" DataValueField="SHOW_TIME_ID" SelectedValue='<%# Bind("SHOW_TIME_ID") %>' CssClass="form-control">
                        </asp:DropDownList>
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

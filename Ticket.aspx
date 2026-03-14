<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Ticket.aspx.cs" Inherits="MovieTicketing.Ticket" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Ticket Management</title>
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
                                <a class="dropdown-item" href="Show_Time.aspx"><i class="fas fa-clock"></i> Show Times</a>
                                <a class="dropdown-item" href="Customer.aspx"><i class="fas fa-users"></i> Customers</a>
                                <a class="dropdown-item active" href="Ticket.aspx"><i class="fas fa-ticket-alt"></i> Tickets</a>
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
            <h1 class="text-center mb-4">Ticket Management</h1>
            <div class="card">
                <div class="card-body">
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="TICKET_ID" DataSourceID="SqlDataSource1" CssClass="table table-bordered table-hover">
                        <Columns>
                            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                            <asp:BoundField DataField="TICKET_ID" HeaderText="TICKET_ID" ReadOnly="True" SortExpression="TICKET_ID" />
                            <asp:BoundField DataField="SHOW_TIME_ID" HeaderText="SHOW_TIME_ID" SortExpression="SHOW_TIME_ID" />
                            <asp:BoundField DataField="CUSTOMER_ID" HeaderText="CUSTOMER_ID" SortExpression="CUSTOMER_ID" />
                            <asp:BoundField DataField="TICKET_PRICE" HeaderText="TICKET_PRICE" SortExpression="TICKET_PRICE" />
                            <asp:BoundField DataField="TICKET_STATUS" HeaderText="TICKET_STATUS" SortExpression="TICKET_STATUS" />
                            <asp:BoundField DataField="BOOKING_TIME" HeaderText="BOOKING_TIME" SortExpression="BOOKING_TIME" />
                        </Columns>
                    </asp:GridView>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM &quot;TICKET&quot; WHERE &quot;TICKET_ID&quot; = :TICKET_ID" InsertCommand="INSERT INTO &quot;TICKET&quot; (&quot;TICKET_ID&quot;, &quot;SHOW_TIME_ID&quot;, &quot;CUSTOMER_ID&quot;, &quot;TICKET_PRICE&quot;, &quot;TICKET_STATUS&quot;, &quot;BOOKING_TIME&quot;) VALUES (:TICKET_ID, :SHOW_TIME_ID, :CUSTOMER_ID, :TICKET_PRICE, :TICKET_STATUS, :BOOKING_TIME)" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT &quot;TICKET_ID&quot;, &quot;SHOW_TIME_ID&quot;, &quot;CUSTOMER_ID&quot;, &quot;TICKET_PRICE&quot;, &quot;TICKET_STATUS&quot;, &quot;BOOKING_TIME&quot; FROM &quot;TICKET&quot;" UpdateCommand="UPDATE &quot;TICKET&quot; SET &quot;SHOW_TIME_ID&quot; = :SHOW_TIME_ID, &quot;CUSTOMER_ID&quot; = :CUSTOMER_ID, &quot;TICKET_PRICE&quot; = :TICKET_PRICE, &quot;TICKET_STATUS&quot; = :TICKET_STATUS, &quot;BOOKING_TIME&quot; = :BOOKING_TIME WHERE &quot;TICKET_ID&quot; = :TICKET_ID">
                        <DeleteParameters>
                            <asp:Parameter Name="TICKET_ID" Type="Decimal" />
                        </DeleteParameters>
                        <InsertParameters>
                            <asp:Parameter Name="TICKET_ID" Type="Decimal" />
                            <asp:Parameter Name="SHOW_TIME_ID" Type="Decimal" />
                            <asp:Parameter Name="CUSTOMER_ID" Type="Decimal" />
                            <asp:Parameter Name="TICKET_PRICE" Type="Decimal" />
                            <asp:Parameter Name="TICKET_STATUS" Type="String" />
                            <asp:Parameter Name="BOOKING_TIME" Type="DateTime" />
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="SHOW_TIME_ID" Type="Decimal" />
                            <asp:Parameter Name="CUSTOMER_ID" Type="Decimal" />
                            <asp:Parameter Name="TICKET_PRICE" Type="Decimal" />
                            <asp:Parameter Name="TICKET_STATUS" Type="String" />
                            <asp:Parameter Name="BOOKING_TIME" Type="DateTime" />
                            <asp:Parameter Name="TICKET_ID" Type="Decimal" />
                        </UpdateParameters>
                    </asp:SqlDataSource>
                    <asp:FormView ID="FormView1" runat="server" DataKeyNames="TICKET_ID" DataSourceID="SqlDataSource1" CssClass="mt-4">
                <EditItemTemplate>
                    <div class="form-group">
                        <label for="TICKET_IDLabel1">TICKET_ID:</label>
                        <asp:Label ID="TICKET_IDLabel1" runat="server" Text='<%# Eval("TICKET_ID") %>' CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label for="DropDownList1">SHOW_TIME_ID:</label>
                        <asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="SqlDataSource2" DataTextField="SHOW_TIME_ID" DataValueField="SHOW_TIME_ID" SelectedValue='<%# Bind("SHOW_TIME_ID") %>' CssClass="form-control">
                        </asp:DropDownList>
                        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT &quot;SHOW_TIME_ID&quot; FROM &quot;SHOW_TIME&quot;"></asp:SqlDataSource>
                    </div>
                    <div class="form-group">
                        <label for="DropDownList2">CUSTOMER_ID:</label>
                        <asp:DropDownList ID="DropDownList2" runat="server" DataSourceID="SqlDataSource3" DataTextField="CUSTOMER_NAME" DataValueField="CUSTOMER_ID" SelectedValue='<%# Bind("CUSTOMER_ID") %>' CssClass="form-control">
                        </asp:DropDownList>
                        <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT &quot;CUSTOMER_ID&quot;, &quot;CUSTOMER_NAME&quot; FROM &quot;CUSTOMER&quot;"></asp:SqlDataSource>
                    </div>
                    <div class="form-group">
                        <label for="TICKET_PRICETextBox">TICKET_PRICE:</label>
                        <asp:TextBox ID="TICKET_PRICETextBox" runat="server" Text='<%# Bind("TICKET_PRICE") %>' CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label for="TICKET_STATUSDropDownList">TICKET_STATUS:</label>
                        <asp:DropDownList ID="TICKET_STATUSDropDownList" runat="server" SelectedValue='<%# Bind("TICKET_STATUS") %>' CssClass="form-control">
                            <asp:ListItem Text="Confirmed" Value="Confirmed" />
                            <asp:ListItem Text="Pending" Value="Pending" />
                            <asp:ListItem Text="Cancelled" Value="Cancelled" />
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label for="BOOKING_TIMETextBox">BOOKING_TIME:</label>
                        <asp:TextBox ID="BOOKING_TIMETextBox" runat="server" Text='<%# Bind("BOOKING_TIME", "{0:yyyy-MM-ddTHH:mm}") %>' CssClass="form-control" TextMode="DateTimeLocal" />
                    </div>
                    <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Update" CssClass="btn btn-primary" />
                    <asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary" />
                </EditItemTemplate>
                <InsertItemTemplate>
                    <div class="form-group">
                        <label for="TICKET_IDTextBox">TICKET_ID:</label>
                        <asp:TextBox ID="TICKET_IDTextBox" runat="server" Text='<%# Bind("TICKET_ID") %>' CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label for="DropDownList1">SHOW_TIME_ID:</label>
                        <asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="SqlDataSource2" DataTextField="SHOW_TIME_ID" DataValueField="SHOW_TIME_ID" SelectedValue='<%# Bind("SHOW_TIME_ID") %>' CssClass="form-control">
                        </asp:DropDownList>
                        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT &quot;SHOW_TIME_ID&quot; FROM &quot;SHOW_TIME&quot;"></asp:SqlDataSource>
                    </div>
                    <div class="form-group">
                        <label for="DropDownList2">CUSTOMER_ID:</label>
                        <asp:DropDownList ID="DropDownList2" runat="server" DataSourceID="SqlDataSource3" DataTextField="CUSTOMER_NAME" DataValueField="CUSTOMER_ID" SelectedValue='<%# Bind("CUSTOMER_ID") %>' CssClass="form-control">
                        </asp:DropDownList>
                        <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT &quot;CUSTOMER_ID&quot;, &quot;CUSTOMER_NAME&quot; FROM &quot;CUSTOMER&quot;"></asp:SqlDataSource>
                    </div>
                    <div class="form-group">
                        <label for="TICKET_PRICETextBox">TICKET_PRICE:</label>
                        <asp:TextBox ID="TICKET_PRICETextBox" runat="server" Text='<%# Bind("TICKET_PRICE") %>' CssClass="form-control" />
                    </div>
                    <div class="form-group">
                        <label for="TICKET_STATUSDropDownList">TICKET_STATUS:</label>
                        <asp:DropDownList ID="TICKET_STATUSDropDownList" runat="server" SelectedValue='<%# Bind("TICKET_STATUS") %>' CssClass="form-control">
                            <asp:ListItem Text="Confirmed" Value="Confirmed" />
                            <asp:ListItem Text="Pending" Value="Pending" />
                            <asp:ListItem Text="Cancelled" Value="Cancelled" />
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label for="BOOKING_TIMETextBox">BOOKING_TIME:</label>
                        <asp:TextBox ID="BOOKING_TIMETextBox" runat="server" Text='<%# Bind("BOOKING_TIME", "{0:yyyy-MM-ddTHH:mm}") %>' CssClass="form-control" TextMode="DateTimeLocal" />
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

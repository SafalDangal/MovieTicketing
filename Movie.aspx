<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Movie.aspx.cs" Inherits="MovieTicketing.Movie" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Movie Management</title>
    <!-- Include Bootstrap CSS -->
    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Include Font Awesome for icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet" />
    <!-- Include Bootstrap JS -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.3/dist/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

    <!-- Include DateTimePicker CSS and JS -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/tempusdominus-bootstrap-4/5.39.0/css/tempusdominus-bootstrap-4.min.css" rel="stylesheet" />
    <script src="https://cdnjs.cloudflare.com/ajax/libs/moment.js/2.29.1/moment.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/tempusdominus-bootstrap-4/5.39.0/js/tempusdominus-bootstrap-4.min.js"></script>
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
                                <a class="dropdown-item active" href="Movie.aspx"><i class="fas fa-film"></i> Movies</a>
                                <a class="dropdown-item" href="Theatre.aspx"><i class="fas fa-building"></i> Theatres</a>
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
            <h1 class="text-center mb-4">Movie Management</h1>
            <div class="card">
                <div class="card-body">
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="MOVIE_ID" DataSourceID="SqlDataSource1" CssClass="table table-bordered table-hover">
                        <Columns>
                            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                            <asp:BoundField DataField="MOVIE_ID" HeaderText="MOVIE_ID" ReadOnly="True" SortExpression="MOVIE_ID" />
                            <asp:BoundField DataField="DURATION" HeaderText="DURATION" SortExpression="DURATION" />
                            <asp:BoundField DataField="MOVIE_TITLE" HeaderText="MOVIE_TITLE" SortExpression="MOVIE_TITLE" />
                            <asp:BoundField DataField="LANGUAGE" HeaderText="LANGUAGE" SortExpression="LANGUAGE" />
                            <asp:BoundField DataField="GENRE" HeaderText="GENRE" SortExpression="GENRE" />
                            <asp:BoundField DataField="RELEASE_DATE" HeaderText="RELEASE_DATE" SortExpression="RELEASE_DATE" />
                        </Columns>
                    </asp:GridView>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM &quot;MOVIE&quot; WHERE &quot;MOVIE_ID&quot; = :MOVIE_ID" InsertCommand="INSERT INTO &quot;MOVIE&quot; (&quot;MOVIE_ID&quot;, &quot;DURATION&quot;, &quot;MOVIE_TITLE&quot;, &quot;LANGUAGE&quot;, &quot;GENRE&quot;, &quot;RELEASE_DATE&quot;) VALUES (:MOVIE_ID, :DURATION, :MOVIE_TITLE, :LANGUAGE, :GENRE, :RELEASE_DATE)" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT &quot;MOVIE_ID&quot;, &quot;DURATION&quot;, &quot;MOVIE_TITLE&quot;, &quot;LANGUAGE&quot;, &quot;GENRE&quot;, &quot;RELEASE_DATE&quot; FROM &quot;MOVIE&quot;" UpdateCommand="UPDATE &quot;MOVIE&quot; SET &quot;DURATION&quot; = :DURATION, &quot;MOVIE_TITLE&quot; = :MOVIE_TITLE, &quot;LANGUAGE&quot; = :LANGUAGE, &quot;GENRE&quot; = :GENRE, &quot;RELEASE_DATE&quot; = :RELEASE_DATE WHERE &quot;MOVIE_ID&quot; = :MOVIE_ID">
                        <DeleteParameters>
                            <asp:Parameter Name="MOVIE_ID" Type="Decimal" />
                        </DeleteParameters>
                        <InsertParameters>
                            <asp:Parameter Name="MOVIE_ID" Type="Decimal" />
                            <asp:Parameter Name="DURATION" Type="String" />
                            <asp:Parameter Name="MOVIE_TITLE" Type="String" />
                            <asp:Parameter Name="LANGUAGE" Type="String" />
                            <asp:Parameter Name="GENRE" Type="String" />
                            <asp:Parameter Name="RELEASE_DATE" Type="DateTime" />
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="DURATION" Type="String" />
                            <asp:Parameter Name="MOVIE_TITLE" Type="String" />
                            <asp:Parameter Name="LANGUAGE" Type="String" />
                            <asp:Parameter Name="GENRE" Type="String" />
                            <asp:Parameter Name="RELEASE_DATE" Type="DateTime" />
                            <asp:Parameter Name="MOVIE_ID" Type="Decimal" />
                        </UpdateParameters>
                    </asp:SqlDataSource>
                    <asp:FormView ID="FormView1" runat="server" DataKeyNames="MOVIE_ID" DataSourceID="SqlDataSource1" CssClass="mt-4">
                        <EditItemTemplate>
                            <div class="form-group">
                                <label for="MOVIE_IDLabel1">MOVIE_ID:</label>
                                <asp:Label ID="MOVIE_IDLabel1" runat="server" Text='<%# Eval("MOVIE_ID") %>' CssClass="form-control" />
                            </div>
                            <div class="form-group">
                                <label for="DURATIONTextBox">DURATION:</label>
                                <asp:TextBox ID="DURATIONTextBox" runat="server" Text='<%# Bind("DURATION") %>' CssClass="form-control" />
                            </div>
                            <div class="form-group">
                                <label for="MOVIE_TITLETextBox">MOVIE_TITLE:</label>
                                <asp:TextBox ID="MOVIE_TITLETextBox" runat="server" Text='<%# Bind("MOVIE_TITLE") %>' CssClass="form-control" />
                            </div>
                            <div class="form-group">
                                <label for="LANGUAGETextBox">LANGUAGE:</label>
                                <asp:TextBox ID="LANGUAGETextBox" runat="server" Text='<%# Bind("LANGUAGE") %>' CssClass="form-control" />
                            </div>
                            <div class="form-group">
                                <label for="GENRETextBox">GENRE:</label>
                                <asp:TextBox ID="GENRETextBox" runat="server" Text='<%# Bind("GENRE") %>' CssClass="form-control" />
                            </div>
                            <div class="form-group">
                                <label for="RELEASE_DATEPicker">RELEASE_DATE:</label>
                                <div class="input-group date" id="RELEASE_DATEPicker" data-target-input="nearest">
                                    <asp:TextBox ID="RELEASE_DATETextBox" runat="server" Text='<%# Bind("RELEASE_DATE") %>' CssClass="form-control datetimepicker-input" data-target="#RELEASE_DATEPicker" />
                                    <div class="input-group-append" data-target="#RELEASE_DATEPicker" data-toggle="datetimepicker">
                                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                                    </div>
                                </div>
                            </div>
                            <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Update" CssClass="btn btn-primary" />
                            <asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary" />
                        </EditItemTemplate>
                        <InsertItemTemplate>
                            <div class="form-group">
                                <label for="MOVIE_IDTextBox">MOVIE_ID:</label>
                                <asp:TextBox ID="MOVIE_IDTextBox" runat="server" Text='<%# Bind("MOVIE_ID") %>' CssClass="form-control" />
                            </div>
                            <div class="form-group">
                                <label for="DURATIONTextBox">DURATION:</label>
                                <asp:TextBox ID="DURATIONTextBox" runat="server" Text='<%# Bind("DURATION") %>' CssClass="form-control" />
                            </div>
                            <div class="form-group">
                                <label for="MOVIE_TITLETextBox">MOVIE_TITLE:</label>
                                <asp:TextBox ID="MOVIE_TITLETextBox" runat="server" Text='<%# Bind("MOVIE_TITLE") %>' CssClass="form-control" />
                            </div>
                            <div class="form-group">
                                <label for="LANGUAGETextBox">LANGUAGE:</label>
                                <asp:TextBox ID="LANGUAGETextBox" runat="server" Text='<%# Bind("LANGUAGE") %>' CssClass="form-control" />
                            </div>
                            <div class="form-group">
                                <label for="GENRETextBox">GENRE:</label>
                                <asp:TextBox ID="GENRETextBox" runat="server" Text='<%# Bind("GENRE") %>' CssClass="form-control" />
                            </div>
                            <div class="form-group">
                                <label for="RELEASE_DATEPicker">RELEASE_DATE:</label>
                                <div class="input-group date" id="RELEASE_DATEPicker" data-target-input="nearest">
                                    <asp:TextBox ID="RELEASE_DATETextBox" runat="server" Text='<%# Bind("RELEASE_DATE") %>' CssClass="form-control datetimepicker-input" data-target="#RELEASE_DATEPicker" />
                                    <div class="input-group-append" data-target="#RELEASE_DATEPicker" data-toggle="datetimepicker">
                                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                                    </div>
                                </div>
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
        <script>
            $(function () {
                $('#RELEASE_DATEPicker').datetimepicker({
                    format: 'YYYY-MM-DD HH:mm'
                });
            });
        </script>
    </form>
</body>
</html>

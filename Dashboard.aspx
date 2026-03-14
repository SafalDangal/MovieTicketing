<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="MovieTicketing.Dashboard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Dashboard - Movie Ticketing</title>
    <!-- Include Bootstrap CSS -->
    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Include Font Awesome for icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet" />
    <!-- Include Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js@3.9.1/dist/chart.min.js"></script>
    <!-- Include jQuery and Bootstrap JS -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        /* Navigation Bar Styles */
        .navbar-custom {
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            padding: 15px 0;
        }

        .navbar-custom .navbar-brand {
            color: white;
            font-size: 1.5rem;
            font-weight: 700;
            display: flex;
            align-items: center;
        }

        .navbar-custom .navbar-brand i {
            margin-right: 10px;
            font-size: 1.8rem;
        }

        .navbar-custom .nav-link {
            color: rgba(255, 255, 255, 0.9);
            font-weight: 500;
            padding: 8px 15px;
            margin: 0 5px;
            border-radius: 6px;
            transition: all 0.3s ease;
        }

        .navbar-custom .nav-link:hover {
            background-color: rgba(255, 255, 255, 0.1);
            color: white;
            transform: translateY(-2px);
        }

        .navbar-custom .nav-link.active {
            background-color: rgba(255, 255, 255, 0.2);
            color: white;
        }

        .navbar-custom .dropdown-menu {
            background-color: #2a5298;
            border: none;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
        }

        .navbar-custom .dropdown-item {
            color: white;
            padding: 10px 20px;
            transition: all 0.3s ease;
        }

        .navbar-custom .dropdown-item:hover {
            background-color: rgba(255, 255, 255, 0.1);
        }

        .navbar-custom .dropdown-item i {
            margin-right: 10px;
            width: 20px;
        }

        .dashboard-container {
            background-color: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            padding: 30px;
            margin-top: 20px;
            margin-bottom: 30px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
        }

        .dashboard-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 25px;
            border-radius: 10px;
            margin-bottom: 30px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }

        .dashboard-header h1 {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 5px;
        }

        .dashboard-header p {
            font-size: 1rem;
            opacity: 0.9;
            margin: 0;
        }

        .stat-card {
            border: none;
            border-radius: 12px;
            margin-bottom: 20px;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        }

        .stat-card .card-body {
            padding: 25px;
            position: relative;
        }

        .stat-icon {
            position: absolute;
            right: 20px;
            top: 50%;
            transform: translateY(-50%);
            font-size: 3rem;
            opacity: 0.2;
        }

        .stat-number {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 5px;
        }

        .stat-label {
            font-size: 0.95rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-weight: 600;
            opacity: 0.8;
        }

        .card-blue {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .card-green {
            background: linear-gradient(135deg, #56ab2f 0%, #a8e063 100%);
            color: white;
        }

        .card-orange {
            background: linear-gradient(135deg, #f2994a 0%, #f2c94c 100%);
            color: white;
        }

        .card-red {
            background: linear-gradient(135deg, #eb3349 0%, #f45c43 100%);
            color: white;
        }

        .chart-card {
            border: none;
            border-radius: 12px;
            margin-bottom: 30px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
        }

        .chart-card:hover {
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        }

        .chart-card .card-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 12px 12px 0 0 !important;
            padding: 15px 20px;
        }

        .chart-card .card-header h4 {
            margin: 0;
            font-size: 1.3rem;
            font-weight: 600;
        }

        .chart-card .card-body {
            padding: 30px;
        }

        .chart-container {
            position: relative;
            height: 350px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Navigation Bar -->
        <nav class="navbar navbar-expand-lg navbar-custom">
            <div class="container">
                <a class="navbar-brand" href="Dashboard.aspx">
                    <i class="fas fa-film"></i>
                    Movie Ticketing System
                </a>
                <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav" style="background-color: rgba(255,255,255,0.1); border: none;">
                    <span style="color: white;"><i class="fas fa-bars"></i></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ml-auto">
                        <li class="nav-item">
                            <a class="nav-link active" href="Dashboard.aspx">
                                <i class="fas fa-home"></i> Dashboard
                            </a>
                        </li>
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-toggle="dropdown">
                                <i class="fas fa-database"></i> Manage Tables
                            </a>
                            <div class="dropdown-menu" aria-labelledby="navbarDropdown">
                                <a class="dropdown-item" href="Movie.aspx">
                                    <i class="fas fa-film"></i> Movies
                                </a>
                                <a class="dropdown-item" href="Theatre.aspx">
                                    <i class="fas fa-building"></i> Theatres
                                </a>
                                <a class="dropdown-item" href="Hall.aspx">
                                    <i class="fas fa-door-open"></i> Halls
                                </a>
                                <a class="dropdown-item" href="Show.aspx">
                                    <i class="fas fa-calendar-alt"></i> Shows
                                </a>
                                <a class="dropdown-item" href="Show_Time.aspx">
                                    <i class="fas fa-clock"></i> Show Times
                                </a>
                                <a class="dropdown-item" href="Customer.aspx">
                                    <i class="fas fa-users"></i> Customers
                                </a>
                                <a class="dropdown-item" href="Ticket.aspx">
                                    <i class="fas fa-ticket-alt"></i> Tickets
                                </a>
                                <a class="dropdown-item" href="Payment.aspx">
                                    <i class="fas fa-dollar-sign"></i> Payments
                                </a>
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

        <div class="container">
            <div class="dashboard-container">
                <!-- Dashboard Header -->
                <div class="dashboard-header">
                    <h1><i class="fas fa-film"></i> Movie Ticketing Dashboard</h1>
                    <p>Real-time Analytics & Insights</p>
                </div>

                <!-- Summary Statistics Cards -->
                <div class="row mb-4">
                    <div class="col-lg-3 col-md-6">
                        <div class="card stat-card card-blue">
                            <div class="card-body">
                                <i class="fas fa-ticket-alt stat-icon"></i>
                                <div class="stat-number">
                                    <asp:Label ID="lblTotalTickets" runat="server" Text="0"></asp:Label>
                                </div>
                                <div class="stat-label">Total Tickets Sold</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <div class="card stat-card card-green">
                            <div class="card-body">
                                <i class="fas fa-film stat-icon"></i>
                                <div class="stat-number">
                                    <asp:Label ID="lblTotalMovies" runat="server" Text="0"></asp:Label>
                                </div>
                                <div class="stat-label">Total Movies</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <div class="card stat-card card-orange">
                            <div class="card-body">
                                <i class="fas fa-calendar-alt stat-icon"></i>
                                <div class="stat-number">
                                    <asp:Label ID="lblTotalShows" runat="server" Text="0"></asp:Label>
                                </div>
                                <div class="stat-label">Total Shows</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <div class="card stat-card card-red">
                            <div class="card-body">
                                <i class="fas fa-users stat-icon"></i>
                                <div class="stat-number">
                                    <asp:Label ID="lblTotalCustomers" runat="server" Text="0"></asp:Label>
                                </div>
                                <div class="stat-label">Total Customers</div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Charts Section -->
                <div class="row">
                    <!-- Bar Chart - Tickets Sold Per Movie -->
                    <div class="col-lg-8 col-md-12">
                        <div class="card chart-card">
                            <div class="card-header">
                                <h4><i class="fas fa-chart-bar"></i> Top Movies by Ticket Sales</h4>
                            </div>
                            <div class="card-body">
                                <div class="chart-container">
                                    <canvas id="ticketsChart"></canvas>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Pie Chart - Genre Distribution -->
                    <div class="col-lg-4 col-md-12">
                        <div class="card chart-card">
                            <div class="card-header">
                                <h4><i class="fas fa-chart-pie"></i> Genre Distribution</h4>
                            </div>
                            <div class="card-body">
                                <div class="chart-container">
                                    <canvas id="genreChart"></canvas>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="row">
                    <!-- Line Chart - Theatre Performance -->
                    <div class="col-lg-6 col-md-12">
                        <div class="card chart-card">
                            <div class="card-header">
                                <h4><i class="fas fa-chart-line"></i> Theatre Performance</h4>
                            </div>
                            <div class="card-body">
                                <div class="chart-container">
                                    <canvas id="theatreChart"></canvas>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Doughnut Chart - Payment Status -->
                    <div class="col-lg-6 col-md-12">
                        <div class="card chart-card">
                            <div class="card-header">
                                <h4><i class="fas fa-dollar-sign"></i> Payment Status Overview</h4>
                            </div>
                            <div class="card-body">
                                <div class="chart-container">
                                    <canvas id="paymentChart"></canvas>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Hidden fields to store data for JavaScript -->
        <asp:HiddenField ID="hdnMovieTitles" runat="server" />
        <asp:HiddenField ID="hdnTicketCounts" runat="server" />
        <asp:HiddenField ID="hdnGenres" runat="server" />
        <asp:HiddenField ID="hdnGenreCounts" runat="server" />
        <asp:HiddenField ID="hdnTheatres" runat="server" />
        <asp:HiddenField ID="hdnTheatreTickets" runat="server" />
        <asp:HiddenField ID="hdnPaymentStatus" runat="server" />
        <asp:HiddenField ID="hdnPaymentCounts" runat="server" />

        <script>
            // Get data from hidden fields
            var movieTitles = document.getElementById('<%= hdnMovieTitles.ClientID %>').value.split(',');
            var ticketCounts = document.getElementById('<%= hdnTicketCounts.ClientID %>').value.split(',').map(Number);

            var genres = document.getElementById('<%= hdnGenres.ClientID %>').value.split(',');
            var genreCounts = document.getElementById('<%= hdnGenreCounts.ClientID %>').value.split(',').map(Number);

            var theatres = document.getElementById('<%= hdnTheatres.ClientID %>').value.split(',');
            var theatreTickets = document.getElementById('<%= hdnTheatreTickets.ClientID %>').value.split(',').map(Number);

            var paymentStatus = document.getElementById('<%= hdnPaymentStatus.ClientID %>').value.split(',');
            var paymentCounts = document.getElementById('<%= hdnPaymentCounts.ClientID %>').value.split(',').map(Number);

            // Bar Chart - Tickets Sold Per Movie
            var ctx1 = document.getElementById('ticketsChart').getContext('2d');
            var ticketsChart = new Chart(ctx1, {
                type: 'bar',
                data: {
                    labels: movieTitles,
                    datasets: [{
                        label: 'Tickets Sold',
                        data: ticketCounts,
                        backgroundColor: 'rgba(102, 126, 234, 0.8)',
                        borderColor: 'rgba(102, 126, 234, 1)',
                        borderWidth: 2,
                        borderRadius: 8
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    scales: {
                        y: {
                            beginAtZero: true,
                            ticks: {
                                stepSize: 1
                            }
                        }
                    },
                    plugins: {
                        legend: {
                            display: false
                        }
                    }
                }
            });

            // Pie Chart - Genre Distribution
            var ctx2 = document.getElementById('genreChart').getContext('2d');
            var genreChart = new Chart(ctx2, {
                type: 'pie',
                data: {
                    labels: genres,
                    datasets: [{
                        data: genreCounts,
                        backgroundColor: [
                            'rgba(102, 126, 234, 0.8)',
                            'rgba(118, 75, 162, 0.8)',
                            'rgba(86, 171, 47, 0.8)',
                            'rgba(242, 153, 74, 0.8)',
                            'rgba(235, 51, 73, 0.8)',
                            'rgba(52, 152, 219, 0.8)'
                        ],
                        borderWidth: 2,
                        borderColor: '#fff'
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            position: 'bottom'
                        }
                    }
                }
            });

            // Line Chart - Theatre Performance
            var ctx3 = document.getElementById('theatreChart').getContext('2d');
            var theatreChart = new Chart(ctx3, {
                type: 'line',
                data: {
                    labels: theatres,
                    datasets: [{
                        label: 'Tickets Sold',
                        data: theatreTickets,
                        backgroundColor: 'rgba(102, 126, 234, 0.2)',
                        borderColor: 'rgba(102, 126, 234, 1)',
                        borderWidth: 3,
                        fill: true,
                        tension: 0.4,
                        pointRadius: 5,
                        pointBackgroundColor: 'rgba(102, 126, 234, 1)',
                        pointBorderColor: '#fff',
                        pointBorderWidth: 2
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    scales: {
                        y: {
                            beginAtZero: true
                        }
                    },
                    plugins: {
                        legend: {
                            display: false
                        }
                    }
                }
            });

            // Doughnut Chart - Payment Status
            var ctx4 = document.getElementById('paymentChart').getContext('2d');
            var paymentChart = new Chart(ctx4, {
                type: 'doughnut',
                data: {
                    labels: paymentStatus,
                    datasets: [{
                        data: paymentCounts,
                        backgroundColor: [
                            'rgba(86, 171, 47, 0.8)',
                            'rgba(242, 153, 74, 0.8)',
                            'rgba(235, 51, 73, 0.8)'
                        ],
                        borderWidth: 2,
                        borderColor: '#fff'
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            position: 'bottom'
                        }
                    }
                }
            });
        </script>
    </form>
</body>
</html>

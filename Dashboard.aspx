<%@ Page Language="C#" MasterPageFile="~/Site.Master"
AutoEventWireup="true"
CodeBehind="Dashboard.aspx.cs"
Inherits="TicketManagement.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Page Header -->
    <div class="d-flex align-items-center justify-content-between border-bottom mb-4 pb-3">
        <div>
            <h4 class="fw-semibold text-dark mb-1">Dashboard</h4>
            <p class="text-muted small mb-0">Welcome back — select a module to get started</p>
        </div>
        <span class="badge bg-primary-subtle text-primary border-primary-subtle rounded-pill border px-3 py-2">
            <i class="fa-solid fa-circle-dot me-1"></i> Live
        </span>
    </div>

    <!-- Management Section -->
    <p class="text-uppercase text-muted fw-semibold mb-3" style="font-size:0.72rem; letter-spacing:1.5px;">Management</p>
    <div class="row g-3 mb-4">

        <div class="col-12 col-sm-6 col-xl-4">
            <a href="Users.aspx" class="text-decoration-none">
                <div class="card h-100 border shadow-sm">
                    <div class="card-body d-flex align-items-center gap-3 py-3">
                        <div class="bg-primary text-primary rounded-3 d-flex align-items-center justify-content-center bg-opacity-10" style="width:42px;height:42px;">
                            <i class="fa-solid fa-users"></i>
                        </div>
                        <div class="flex-grow-1">
                            <div class="text-muted" style="font-size:0.72rem;">Manage</div>
                            <div class="fw-semibold text-dark">Users</div>
                        </div>
                        <i class="fa-solid fa-chevron-right text-muted small"></i>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-12 col-sm-6 col-xl-4">
            <a href="Movies.aspx" class="text-decoration-none">
                <div class="card h-100 border shadow-sm">
                    <div class="card-body d-flex align-items-center gap-3 py-3">
                        <div class="bg-warning text-warning rounded-3 d-flex align-items-center justify-content-center bg-opacity-10" style="width:42px;height:42px;">
                            <i class="fa-solid fa-film"></i>
                        </div>
                        <div class="flex-grow-1">
                            <div class="text-muted" style="font-size:0.72rem;">Manage</div>
                            <div class="fw-semibold text-dark">Movies</div>
                        </div>
                        <i class="fa-solid fa-chevron-right text-muted small"></i>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-12 col-sm-6 col-xl-4">
            <a href="Theatre.aspx" class="text-decoration-none">
                <div class="card h-100 border shadow-sm">
                    <div class="card-body d-flex align-items-center gap-3 py-3">
                        <div class="bg-danger text-danger rounded-3 d-flex align-items-center justify-content-center bg-opacity-10" style="width:42px;height:42px;">
                            <i class="fa-solid fa-building"></i>
                        </div>
                        <div class="flex-grow-1">
                            <div class="text-muted" style="font-size:0.72rem;">Manage</div>
                            <div class="fw-semibold text-dark">Theatres</div>
                        </div>
                        <i class="fa-solid fa-chevron-right text-muted small"></i>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-12 col-sm-6 col-xl-4">
            <a href="Hall.aspx" class="text-decoration-none">
                <div class="card h-100 border shadow-sm">
                    <div class="card-body d-flex align-items-center gap-3 py-3">
                        <div class="bg-success text-success rounded-3 d-flex align-items-center justify-content-center bg-opacity-10" style="width:42px;height:42px;">
                            <i class="fa-solid fa-door-open"></i>
                        </div>
                        <div class="flex-grow-1">
                            <div class="text-muted" style="font-size:0.72rem;">Manage</div>
                            <div class="fw-semibold text-dark">Halls</div>
                        </div>
                        <i class="fa-solid fa-chevron-right text-muted small"></i>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-12 col-sm-6 col-xl-4">
            <a href="Show.aspx" class="text-decoration-none">
                <div class="card h-100 border shadow-sm">
                    <div class="card-body d-flex align-items-center gap-3 py-3">
                        <div class="bg-info text-info rounded-3 d-flex align-items-center justify-content-center bg-opacity-10" style="width:42px;height:42px;">
                            <i class="fa-solid fa-clapperboard"></i>
                        </div>
                        <div class="flex-grow-1">
                            <div class="text-muted" style="font-size:0.72rem;">Manage</div>
                            <div class="fw-semibold text-dark">Shows</div>
                        </div>
                        <i class="fa-solid fa-chevron-right text-muted small"></i>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-12 col-sm-6 col-xl-4">
            <a href="Ticket.aspx" class="text-decoration-none">
                <div class="card h-100 border shadow-sm">
                    <div class="card-body d-flex align-items-center gap-3 py-3">
                        <div class="bg-secondary text-secondary rounded-3 d-flex align-items-center justify-content-center bg-opacity-10" style="width:42px;height:42px;">
                            <i class="fa-solid fa-ticket"></i>
                        </div>
                        <div class="flex-grow-1">
                            <div class="text-muted" style="font-size:0.72rem;">Manage</div>
                            <div class="fw-semibold text-dark">Tickets</div>
                        </div>
                        <i class="fa-solid fa-chevron-right text-muted small"></i>
                    </div>
                </div>
            </a>
        </div>

    </div>

    <!-- Reports Section -->
    <p class="text-uppercase text-muted fw-semibold mb-3" style="font-size:0.72rem; letter-spacing:1.5px;">Reports &amp; Views</p>
    <div class="row g-3">

        <div class="col-12 col-sm-6 col-xl-4">
            <a href="UserTicket.aspx" class="text-decoration-none">
                <div class="card h-100 border shadow-sm">
                    <div class="card-body d-flex align-items-center gap-3 py-3">
                        <div class="bg-purple text-primary rounded-3 d-flex align-items-center justify-content-center bg-opacity-10" style="width:42px;height:42px;">
                            <i class="fa-solid fa-receipt"></i>
                        </div>
                        <div class="flex-grow-1">
                            <div class="text-muted" style="font-size:0.72rem;">View</div>
                            <div class="fw-semibold text-dark">User Tickets</div>
                        </div>
                        <i class="fa-solid fa-chevron-right text-muted small"></i>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-12 col-sm-6 col-xl-4">
            <a href="TheatreHall.aspx" class="text-decoration-none">
                <div class="card h-100 border shadow-sm">
                    <div class="card-body d-flex align-items-center gap-3 py-3">
                        <div class="bg-primary text-primary rounded-3 d-flex align-items-center justify-content-center bg-opacity-10" style="width:42px;height:42px;">
                            <i class="fa-solid fa-map-location-dot"></i>
                        </div>
                        <div class="flex-grow-1">
                            <div class="text-muted" style="font-size:0.72rem;">View</div>
                            <div class="fw-semibold text-dark">Theatre &amp; Halls</div>
                        </div>
                        <i class="fa-solid fa-chevron-right text-muted small"></i>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-12 col-xl-8">
            <a href="MovieTheatherCityHallOccupancyPerformer.aspx" class="text-decoration-none">
                <div class="card border-primary h-100 border shadow-sm">
                    <div class="card-body d-flex align-items-center gap-3 py-3">
                        <div class="bg-primary rounded-3 d-flex align-items-center justify-content-center text-white" style="width:42px;height:42px;">
                            <i class="fa-solid fa-chart-bar"></i>
                        </div>
                        <div class="flex-grow-1">
                            <div class="text-muted" style="font-size:0.72rem;">Analytics</div>
                            <div class="fw-semibold text-dark">Theatre &amp; Hall Occupancy Performance</div>
                            <div class="text-muted small">Top 3 halls per movie ranked by paid ticket fill rate</div>
                        </div>
                        <i class="fa-solid fa-chevron-right text-primary small"></i>
                    </div>
                </div>
            </a>
        </div>

    </div>

</asp:Content>
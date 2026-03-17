<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.Master" CodeBehind="MovieTheatherCityHallOccupancyPerformer.aspx.cs" Inherits="TicketManagement.MovieTheatherCityHallOccupancyPerformer" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="d-flex align-items-center justify-content-between border-bottom mb-4 pb-3">
        <div>
            <h4 class="fw-semibold mb-1">Theatre &amp; Hall Occupancy</h4>
            <p class="text-muted small mb-0">Top 3 halls per movie ranked by paid ticket fill rate</p>
        </div>
        <span class="badge bg-primary-subtle text-primary border-primary-subtle rounded-pill border px-3 py-2">
            <i class="fa-solid fa-chart-bar me-1"></i> Analytics
        </span>
    </div>

    <div class="card mb-4 border shadow-sm">
        <div class="card-body d-flex align-items-center gap-3 py-3">
            <label class="form-label fw-semibold small mb-0 text-nowrap">Filter by Movie</label>
            <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True"
                DataSourceID="SqlDataSource2" DataTextField="MOVIE_TITLE" DataValueField="MOVIE_ID"
                CssClass="form-select w-auto" />
            <asp:SqlDataSource ID="SqlDataSource2" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT &quot;MOVIE_ID&quot;, &quot;MOVIE_TITLE&quot; FROM &quot;MOVIE&quot;" />
        </div>
    </div>

    <div class="card border shadow-sm">
        <div class="card-header fw-semibold bg-white py-3">
            <i class="fa-solid fa-trophy text-warning me-2"></i>Top 3 Occupancy Rankings
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataSourceID="SqlDataSource1"
                    CssClass="table-hover table-bordered mb-0 table align-middle"
                    HeaderStyle-CssClass="table-light fw-semibold" BorderStyle="None">
                    <Columns>
                        <asp:BoundField DataField="OCCUPANCY_RANK" HeaderText="Rank"         SortExpression="OCCUPANCY_RANK" />
                        <asp:BoundField DataField="MOVIE_TITLE"    HeaderText="Movie"         SortExpression="MOVIE_TITLE" />
                        <asp:BoundField DataField="THEATRE_NAME"   HeaderText="Theatre"       SortExpression="THEATRE_NAME" />
                        <asp:BoundField DataField="THEATRE_CITY"   HeaderText="City"          SortExpression="THEATRE_CITY" />
                        <asp:BoundField DataField="HALL_NAME"      HeaderText="Hall"          SortExpression="HALL_NAME" />
                        <asp:BoundField DataField="HALL_CAPACITY"  HeaderText="Capacity"      SortExpression="HALL_CAPACITY" />
                        <asp:BoundField DataField="PAID_TICKETS"   HeaderText="Paid Tickets"  SortExpression="PAID_TICKETS" />
                        <asp:BoundField DataField="OCCUPANCY_PCT"  HeaderText="Occupancy %"   SortExpression="OCCUPANCY_PCT" DataFormatString="{0:N2}%" />
                    </Columns>
                    <PagerStyle CssClass="d-flex justify-content-end p-2" />
                </asp:GridView>
            </div>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT movie_id, movie_title, theatre_name, theatre_city, hall_name, hall_capacity, paid_tickets, occupancy_pct, occupancy_rank FROM (SELECT m.movie_id, m.movie_title, th.theatre_name, th.theatre_city, h.hall_name, h.hall_capacity, COUNT(t.ticket_id) AS paid_tickets, ROUND(COUNT(t.ticket_id) / h.hall_capacity * 100, 2) AS occupancy_pct, RANK() OVER (PARTITION BY m.movie_id ORDER BY COUNT(t.ticket_id) / h.hall_capacity DESC) AS occupancy_rank FROM Users_Ticket_Hall_Show_Movie uth JOIN Theatre th ON uth.theatre_id = th.theatre_id JOIN Hall h ON uth.hall_id = h.hall_id AND uth.theatre_id = h.theatre_id JOIN Movie m ON uth.movie_id = m.movie_id JOIN Ticket t ON uth.ticket_id = t.ticket_id WHERE t.purchase_status = 'Paid' and m.movie_id = :movie GROUP BY m.movie_id, m.movie_title, th.theatre_name, th.theatre_city, h.hall_name, h.hall_capacity) ranked WHERE ranked.occupancy_rank &lt;= 3 ORDER BY ranked.movie_id, ranked.occupancy_rank">
        <SelectParameters>
            <asp:ControlParameter ControlID="DropDownList1" Name="movie" PropertyName="SelectedValue" />
        </SelectParameters>
    </asp:SqlDataSource>

</asp:Content>
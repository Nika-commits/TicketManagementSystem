<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.Master" CodeBehind="UserTicket.aspx.cs" Inherits="TicketManagement.UserTicket" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Page Header -->
    <div class="d-flex align-items-center justify-content-between border-bottom mb-4 pb-3">
        <div>
            <h4 class="fw-semibold mb-1">User Tickets</h4>
            <p class="text-muted small mb-0">Ticket history for the last 6 months</p>
        </div>
    </div>

    <!-- Filter -->
    <div class="card mb-4 border shadow-sm">
        <div class="card-body d-flex align-items-center gap-3 py-3">
            <label class="form-label fw-semibold small mb-0 text-nowrap">Filter by User</label>
            <asp:DropDownList ID="DropDownList1" runat="server"
                AutoPostBack="True"
                DataSourceID="SqlDataSource2"
                DataTextField="USERNAME"
                DataValueField="USER_ID"
                CssClass="form-select w-auto" />
            <asp:SqlDataSource ID="SqlDataSource2" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT &quot;USER_ID&quot;, &quot;USERNAME&quot; FROM &quot;USERS&quot;" />
        </div>
    </div>

    <!-- Grid -->
    <div class="card border shadow-sm">
        <div class="card-header fw-semibold text-dark bg-white py-3">
            <i class="fa-solid fa-receipt text-primary me-2"></i>Ticket Results
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server"
                    AllowPaging="True"
                    AllowSorting="True"
                    AutoGenerateColumns="False"
                    DataKeyNames="USER_ID,TICKET_ID"
                    DataSourceID="SqlDataSource1"
                    CssClass="table-hover table-bordered mb-0 table align-middle"
                    HeaderStyle-CssClass="table-light fw-semibold"
                    BorderStyle="None">
                    <Columns>
                        <asp:BoundField DataField="USER_ID"         HeaderText="User ID"        ReadOnly="True"  SortExpression="USER_ID" />
                        <asp:BoundField DataField="USERNAME"        HeaderText="Username"        SortExpression="USERNAME" />
                        <asp:BoundField DataField="ADDRESS"         HeaderText="Address"         SortExpression="ADDRESS" />
                        <asp:BoundField DataField="PHONE"           HeaderText="Phone"           SortExpression="PHONE" />
                        <asp:BoundField DataField="TICKET_ID"       HeaderText="Ticket ID"       ReadOnly="True"  SortExpression="TICKET_ID" />
                        <asp:BoundField DataField="SEAT_NUMBER"     HeaderText="Seat"            SortExpression="SEAT_NUMBER" />
                        <asp:BoundField DataField="BOOKING_TIME"    HeaderText="Booked"          SortExpression="BOOKING_TIME" DataFormatString="{0:dd MMM yyyy HH:mm}" />
                        <asp:BoundField DataField="PURCHASE_STATUS" HeaderText="Purchase"        SortExpression="PURCHASE_STATUS" />
                        <asp:BoundField DataField="TICKET_STATUS"   HeaderText="Status"          SortExpression="TICKET_STATUS" />
                        <asp:BoundField DataField="MOVIE_TITLE"     HeaderText="Movie"           SortExpression="MOVIE_TITLE" />
                        <asp:BoundField DataField="SHOW_DATE"       HeaderText="Show Date"       SortExpression="SHOW_DATE" DataFormatString="{0:dd MMM yyyy}" />
                        <asp:BoundField DataField="SHOW_TIME"       HeaderText="Show Time"       SortExpression="SHOW_TIME" />
                        <asp:BoundField DataField="THEATRE_NAME"    HeaderText="Theatre"         SortExpression="THEATRE_NAME" />
                        <asp:BoundField DataField="THEATRE_CITY"    HeaderText="City"            SortExpression="THEATRE_CITY" />
                        <asp:BoundField DataField="HALL_NAME"       HeaderText="Hall"            SortExpression="HALL_NAME" />
                    </Columns>
                    <PagerStyle CssClass="d-flex justify-content-end p-2" />
                </asp:GridView>
            </div>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="select u.user_id, u.username, u.address, u.phone, t.ticket_id, t.seat_number, t.booking_time, t.purchase_status, t.ticket_status, m.movie_title, s.show_date, s.show_time, th.theatre_name, th.theatre_city, h.hall_name from users u join Users_Ticket_Hall_Show_Movie uths on u.user_id = uths.user_id join ticket t on uths.ticket_id = t.ticket_id join movie m on uths.movie_id = m.movie_id join show s on uths.show_id = s.show_id join theatre th on uths.theatre_id = th.theatre_id join hall h on uths.hall_id = h.hall_id and uths.theatre_id = h.theatre_id where t.booking_time &gt;= ADD_MONTHS(SYSDATE, -6) and u.user_id =:users order by t.booking_time desc">
        <SelectParameters>
            <asp:ControlParameter ControlID="DropDownList1" Name="users" PropertyName="SelectedValue" />
        </SelectParameters>
    </asp:SqlDataSource>

</asp:Content>
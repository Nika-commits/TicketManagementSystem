<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.Master" CodeBehind="TheatreHall.aspx.cs" Inherits="TicketManagement.TheatreHall" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="d-flex align-items-center justify-content-between border-bottom mb-4 pb-3">
        <div>
            <h4 class="fw-semibold mb-1">Theatre &amp; Hall Schedule</h4>
            <p class="text-muted small mb-0">View shows and pricing by theatre</p>
        </div>
    </div>

    <div class="card mb-4 border shadow-sm">
        <div class="card-body d-flex align-items-center gap-3 py-3">
            <label class="form-label fw-semibold small mb-0 text-nowrap">Filter by Theatre</label>
            <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True"
                DataSourceID="SqlDataSource2" DataTextField="THEATRE_NAME" DataValueField="THEATRE_ID"
                CssClass="form-select w-auto" />
            <asp:SqlDataSource ID="SqlDataSource2" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT &quot;THEATRE_ID&quot;, &quot;THEATRE_NAME&quot; FROM &quot;THEATRE&quot;" />
        </div>
    </div>

    <div class="card border shadow-sm">
        <div class="card-header fw-semibold bg-white py-3">
            <i class="fa-solid fa-map-location-dot text-primary me-2"></i>Schedule Results
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataSourceID="SqlDataSource1"
                    CssClass="table-hover table-bordered mb-0 table align-middle"
                    HeaderStyle-CssClass="table-light fw-semibold" BorderStyle="None">
                    <Columns>
                        <asp:BoundField DataField="THEATRE_NAME"    HeaderText="Theatre"  SortExpression="THEATRE_NAME" />
                        <asp:BoundField DataField="THEATRE_CITY"    HeaderText="City"     SortExpression="THEATRE_CITY" />
                        <asp:BoundField DataField="THEATRE_ADDRESS" HeaderText="Address"  SortExpression="THEATRE_ADDRESS" />
                        <asp:BoundField DataField="HALL_NAME"       HeaderText="Hall"     SortExpression="HALL_NAME" />
                        <asp:BoundField DataField="HALL_CAPACITY"   HeaderText="Capacity" SortExpression="HALL_CAPACITY" />
                        <asp:BoundField DataField="MOVIE_TITLE"     HeaderText="Movie"    SortExpression="MOVIE_TITLE" />
                        <asp:BoundField DataField="RUNTIME"         HeaderText="Runtime"  SortExpression="RUNTIME" />
                        <asp:BoundField DataField="LANGUAGE"        HeaderText="Language" SortExpression="LANGUAGE" />
                        <asp:BoundField DataField="SHOW_DATE"       HeaderText="Date"     SortExpression="SHOW_DATE"  DataFormatString="{0:dd MMM yyyy}" />
                        <asp:BoundField DataField="SHOW_TIME"       HeaderText="Time"     SortExpression="SHOW_TIME" />
                        <asp:BoundField DataField="TICKET_PRICE"    HeaderText="Price"    SortExpression="TICKET_PRICE" DataFormatString="{0:C}" />
                    </Columns>
                    <PagerStyle CssClass="d-flex justify-content-end p-2" />
                </asp:GridView>
            </div>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT th.theatre_name, th.theatre_city, th.theatre_address, h.hall_name, h.hall_capacity, m.movie_title, m.runtime, m.language, s.show_date, s.show_time, s.ticket_price FROM Theatre th JOIN Hall h ON th.theatre_id = h.theatre_id JOIN Hall_Theatre_Movie_User htmu ON h.hall_id = htmu.hall_id AND h.theatre_id = htmu.theatre_id JOIN Movie m ON htmu.movie_id = m.movie_id JOIN Users_Ticket_Hall_Show_Movie uth ON htmu.hall_id = uth.hall_id AND htmu.theatre_id = uth.theatre_id AND htmu.movie_id = uth.movie_id JOIN Show s ON uth.show_id = s.show_id where th.theatre_id = :theatre ORDER BY th.theatre_name, h.hall_name, s.show_date, s.show_time">
        <SelectParameters>
            <asp:ControlParameter ControlID="DropDownList1" Name="theatre" PropertyName="SelectedValue" />
        </SelectParameters>
    </asp:SqlDataSource>

</asp:Content>
<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.Master" CodeBehind="Ticket.aspx.cs" Inherits="TicketManagement.Ticket" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="d-flex align-items-center justify-content-between border-bottom mb-4 pb-3">
        <div>
            <h4 class="fw-semibold mb-1">Tickets</h4>
            <p class="text-muted small mb-0">Manage ticket records</p>
        </div>
    </div>

    <div class="card mb-4 border shadow-sm">
        <div class="card-header fw-semibold bg-white py-3">
            <i class="fa-solid fa-ticket text-primary me-2"></i>Ticket Form
        </div>
        <div class="card-body">
            <asp:FormView ID="FormView1" runat="server" DataKeyNames="TICKET_ID" DataSourceID="SqlDataSource1" Width="100%">
                <ItemTemplate>
                    <div class="row g-3">
                        <div class="col-md-2">
                            <label class="form-label text-muted small">Ticket ID</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="TICKET_IDLabel" runat="server" Text='<%# Eval("TICKET_ID") %>' /></p>
                        </div>
                        <div class="col-md-2">
                            <label class="form-label text-muted small">Seat</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="SEAT_NUMBERLabel" runat="server" Text='<%# Bind("SEAT_NUMBER") %>' /></p>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label text-muted small">Booking Time</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="BOOKING_TIMELabel" runat="server" Text='<%# Bind("BOOKING_TIME") %>' /></p>
                        </div>
                        <div class="col-md-2">
                            <label class="form-label text-muted small">Purchase Status</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="PURCHASE_STATUSLabel" runat="server" Text='<%# Bind("PURCHASE_STATUS") %>' /></p>
                        </div>
                        <div class="col-md-2">
                            <label class="form-label text-muted small">Ticket Status</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="TICKET_STATUSLabel" runat="server" Text='<%# Bind("TICKET_STATUS") %>' /></p>
                        </div>
                    </div>
                    <div class="d-flex mt-3 gap-2">
                        <asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit" Text="Edit" CssClass="btn btn-sm btn-outline-primary" />
                        <asp:LinkButton ID="DeleteButton" runat="server" CausesValidation="False" CommandName="Delete" Text="Delete" CssClass="btn btn-sm btn-outline-danger" />
                        <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="+ New Ticket" CssClass="btn btn-sm btn-primary" />
                    </div>
                </ItemTemplate>
                <EditItemTemplate>
                    <div class="row g-3">
                        <div class="col-md-2">
                            <label class="form-label small fw-semibold">Ticket ID</label>
                            <asp:Label ID="TICKET_IDLabel1" runat="server" Text='<%# Eval("TICKET_ID") %>' CssClass="form-control bg-light" />
                        </div>
                        <div class="col-md-2">
                            <label class="form-label small fw-semibold">Seat</label>
                            <asp:TextBox ID="SEAT_NUMBERTextBox" runat="server" Text='<%# Bind("SEAT_NUMBER") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Booking Time</label>
                            <asp:TextBox ID="BOOKING_TIMETextBox" runat="server" Text='<%# Bind("BOOKING_TIME") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-2">
                            <label class="form-label small fw-semibold">Purchase Status</label>
                            <asp:TextBox ID="PURCHASE_STATUSTextBox" runat="server" Text='<%# Bind("PURCHASE_STATUS") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-2">
                            <label class="form-label small fw-semibold">Ticket Status</label>
                            <asp:TextBox ID="TICKET_STATUSTextBox" runat="server" Text='<%# Bind("TICKET_STATUS") %>' CssClass="form-control" />
                        </div>
                    </div>
                    <div class="d-flex mt-3 gap-2">
                        <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Save Changes" CssClass="btn btn-sm btn-primary" />
                        <asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-sm btn-outline-secondary" />
                    </div>
                </EditItemTemplate>
                <InsertItemTemplate>
                    <div class="row g-3">
                        <div class="col-md-2">
                            <label class="form-label small fw-semibold">Ticket ID</label>
                            <asp:TextBox ID="TICKET_IDTextBox" runat="server" Text='<%# Bind("TICKET_ID") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-2">
                            <label class="form-label small fw-semibold">Seat</label>
                            <asp:TextBox ID="SEAT_NUMBERTextBox" runat="server" Text='<%# Bind("SEAT_NUMBER") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Booking Time</label>
                            <asp:TextBox ID="BOOKING_TIMETextBox" runat="server" Text='<%# Bind("BOOKING_TIME") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-2">
                            <label class="form-label small fw-semibold">Purchase Status</label>
                            <asp:TextBox ID="PURCHASE_STATUSTextBox" runat="server" Text='<%# Bind("PURCHASE_STATUS") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-2">
                            <label class="form-label small fw-semibold">Ticket Status</label>
                            <asp:TextBox ID="TICKET_STATUSTextBox" runat="server" Text='<%# Bind("TICKET_STATUS") %>' CssClass="form-control" />
                        </div>
                    </div>
                    <div class="d-flex mt-3 gap-2">
                        <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert Ticket" CssClass="btn btn-sm btn-success" />
                        <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-sm btn-outline-secondary" />
                    </div>
                </InsertItemTemplate>
            </asp:FormView>
        </div>
    </div>

    <div class="card border shadow-sm">
        <div class="card-header fw-semibold bg-white py-3">
            <i class="fa-solid fa-table text-primary me-2"></i>All Tickets
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="TICKET_ID" DataSourceID="SqlDataSource1"
                    CssClass="table-hover table-bordered mb-0 table align-middle"
                    HeaderStyle-CssClass="table-light fw-semibold" BorderStyle="None">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                        <asp:BoundField DataField="TICKET_ID"       HeaderText="ID"              ReadOnly="True" SortExpression="TICKET_ID" />
                        <asp:BoundField DataField="SEAT_NUMBER"     HeaderText="Seat"            SortExpression="SEAT_NUMBER" />
                        <asp:BoundField DataField="BOOKING_TIME"    HeaderText="Booked"          SortExpression="BOOKING_TIME" DataFormatString="{0:dd MMM yyyy HH:mm}" />
                        <asp:BoundField DataField="PURCHASE_STATUS" HeaderText="Purchase Status" SortExpression="PURCHASE_STATUS" />
                        <asp:BoundField DataField="TICKET_STATUS"   HeaderText="Ticket Status"   SortExpression="TICKET_STATUS" />
                    </Columns>
                    <PagerStyle CssClass="d-flex justify-content-end p-2" />
                </asp:GridView>
            </div>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT * FROM &quot;TICKET&quot;"
        DeleteCommand="DELETE FROM &quot;TICKET&quot; WHERE &quot;TICKET_ID&quot; = :TICKET_ID"
        InsertCommand="INSERT INTO &quot;TICKET&quot; (&quot;TICKET_ID&quot;, &quot;SEAT_NUMBER&quot;, &quot;BOOKING_TIME&quot;, &quot;PURCHASE_STATUS&quot;, &quot;TICKET_STATUS&quot;) VALUES (:TICKET_ID, :SEAT_NUMBER, :BOOKING_TIME, :PURCHASE_STATUS, :TICKET_STATUS)"
        UpdateCommand="UPDATE &quot;TICKET&quot; SET &quot;SEAT_NUMBER&quot; = :SEAT_NUMBER, &quot;BOOKING_TIME&quot; = :BOOKING_TIME, &quot;PURCHASE_STATUS&quot; = :PURCHASE_STATUS, &quot;TICKET_STATUS&quot; = :TICKET_STATUS WHERE &quot;TICKET_ID&quot; = :TICKET_ID">
        <DeleteParameters><asp:Parameter Name="TICKET_ID" Type="Decimal" /></DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="TICKET_ID" Type="Decimal" />
            <asp:Parameter Name="SEAT_NUMBER" Type="Decimal" />
            <asp:Parameter Name="BOOKING_TIME" Type="DateTime" />
            <asp:Parameter Name="PURCHASE_STATUS" Type="String" />
            <asp:Parameter Name="TICKET_STATUS" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="SEAT_NUMBER" Type="Decimal" />
            <asp:Parameter Name="BOOKING_TIME" Type="DateTime" />
            <asp:Parameter Name="PURCHASE_STATUS" Type="String" />
            <asp:Parameter Name="TICKET_STATUS" Type="String" />
            <asp:Parameter Name="TICKET_ID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>

</asp:Content>
<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.Master" CodeBehind="Show.aspx.cs" Inherits="TicketManagement.Show" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="d-flex align-items-center justify-content-between border-bottom mb-4 pb-3">
        <div>
            <h4 class="fw-semibold mb-1">Shows</h4>
            <p class="text-muted small mb-0">Manage show schedules and pricing</p>
        </div>
    </div>

    <div class="card mb-4 border shadow-sm">
        <div class="card-header fw-semibold bg-white py-3">
            <i class="fa-solid fa-clapperboard text-primary me-2"></i>Show Form
        </div>
        <div class="card-body">
            <asp:FormView ID="FormView1" runat="server" DataKeyNames="SHOW_ID" DataSourceID="SqlDataSource1" Width="100%">
                <ItemTemplate>
                    <div class="row g-3">
                        <div class="col-md-2">
                            <label class="form-label text-muted small">Show ID</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="SHOW_IDLabel" runat="server" Text='<%# Eval("SHOW_ID") %>' /></p>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label text-muted small">Date</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="SHOW_DATELabel" runat="server" Text='<%# Bind("SHOW_DATE") %>' /></p>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label text-muted small">Time</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="SHOW_TIMELabel" runat="server" Text='<%# Bind("SHOW_TIME") %>' /></p>
                        </div>
                        <div class="col-md-2">
                            <label class="form-label text-muted small">Ticket Price</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="TICKET_PRICELabel" runat="server" Text='<%# Bind("TICKET_PRICE") %>' /></p>
                        </div>
                    </div>
                    <div class="d-flex mt-3 gap-2">
                        <asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit" Text="Edit" CssClass="btn btn-sm btn-outline-primary" />
                        <asp:LinkButton ID="DeleteButton" runat="server" CausesValidation="False" CommandName="Delete" Text="Delete" CssClass="btn btn-sm btn-outline-danger" />
                        <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="+ New Show" CssClass="btn btn-sm btn-primary" />
                    </div>
                </ItemTemplate>
                <EditItemTemplate>
                    <div class="row g-3">
                        <div class="col-md-2">
                            <label class="form-label small fw-semibold">Show ID</label>
                            <asp:Label ID="SHOW_IDLabel1" runat="server" Text='<%# Eval("SHOW_ID") %>' CssClass="form-control bg-light" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Date</label>
                            <asp:TextBox ID="SHOW_DATETextBox" runat="server" Text='<%# Bind("SHOW_DATE") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Time</label>
                            <asp:TextBox ID="SHOW_TIMETextBox" runat="server" Text='<%# Bind("SHOW_TIME") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-2">
                            <label class="form-label small fw-semibold">Ticket Price</label>
                            <asp:TextBox ID="TICKET_PRICETextBox" runat="server" Text='<%# Bind("TICKET_PRICE") %>' CssClass="form-control" />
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
                            <label class="form-label small fw-semibold">Show ID</label>
                            <asp:TextBox ID="SHOW_IDTextBox" runat="server" Text='<%# Bind("SHOW_ID") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Date</label>
                            <asp:TextBox ID="SHOW_DATETextBox" runat="server" Text='<%# Bind("SHOW_DATE") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Time</label>
                            <asp:TextBox ID="SHOW_TIMETextBox" runat="server" Text='<%# Bind("SHOW_TIME") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-2">
                            <label class="form-label small fw-semibold">Ticket Price</label>
                            <asp:TextBox ID="TICKET_PRICETextBox" runat="server" Text='<%# Bind("TICKET_PRICE") %>' CssClass="form-control" />
                        </div>
                    </div>
                    <div class="d-flex mt-3 gap-2">
                        <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert Show" CssClass="btn btn-sm btn-success" />
                        <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-sm btn-outline-secondary" />
                    </div>
                </InsertItemTemplate>
            </asp:FormView>
        </div>
    </div>

    <div class="card border shadow-sm">
        <div class="card-header fw-semibold bg-white py-3">
            <i class="fa-solid fa-table text-primary me-2"></i>All Shows
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="SHOW_ID" DataSourceID="SqlDataSource1"
                    CssClass="table-hover table-bordered mb-0 table align-middle"
                    HeaderStyle-CssClass="table-light fw-semibold" BorderStyle="None">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                        <asp:BoundField DataField="SHOW_ID"      HeaderText="ID"     ReadOnly="True" SortExpression="SHOW_ID" />
                        <asp:BoundField DataField="SHOW_DATE"    HeaderText="Date"   SortExpression="SHOW_DATE"   DataFormatString="{0:dd MMM yyyy}" />
                        <asp:BoundField DataField="SHOW_TIME"    HeaderText="Time"   SortExpression="SHOW_TIME" />
                        <asp:BoundField DataField="TICKET_PRICE" HeaderText="Price"  SortExpression="TICKET_PRICE" DataFormatString="{0:C}" />
                    </Columns>
                    <PagerStyle CssClass="d-flex justify-content-end p-2" />
                </asp:GridView>
            </div>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT * FROM &quot;SHOW&quot;"
        DeleteCommand="DELETE FROM &quot;SHOW&quot; WHERE &quot;SHOW_ID&quot; = :SHOW_ID"
        InsertCommand="INSERT INTO &quot;SHOW&quot; (&quot;SHOW_ID&quot;, &quot;SHOW_DATE&quot;, &quot;SHOW_TIME&quot;, &quot;TICKET_PRICE&quot;) VALUES (:SHOW_ID, :SHOW_DATE, :SHOW_TIME, :TICKET_PRICE)"
        UpdateCommand="UPDATE &quot;SHOW&quot; SET &quot;SHOW_DATE&quot; = :SHOW_DATE, &quot;SHOW_TIME&quot; = :SHOW_TIME, &quot;TICKET_PRICE&quot; = :TICKET_PRICE WHERE &quot;SHOW_ID&quot; = :SHOW_ID">
        <DeleteParameters><asp:Parameter Name="SHOW_ID" Type="Decimal" /></DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="SHOW_ID" Type="Decimal" />
            <asp:Parameter Name="SHOW_DATE" Type="DateTime" />
            <asp:Parameter Name="SHOW_TIME" Type="DateTime" />
            <asp:Parameter Name="TICKET_PRICE" Type="Decimal" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="SHOW_DATE" Type="DateTime" />
            <asp:Parameter Name="SHOW_TIME" Type="DateTime" />
            <asp:Parameter Name="TICKET_PRICE" Type="Decimal" />
            <asp:Parameter Name="SHOW_ID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>

</asp:Content>
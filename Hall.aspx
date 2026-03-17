<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.Master" CodeBehind="Hall.aspx.cs" Inherits="TicketManagement.Hall" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="d-flex align-items-center justify-content-between border-bottom mb-4 pb-3">
        <div>
            <h4 class="fw-semibold mb-1">Halls</h4>
            <p class="text-muted small mb-0">Manage halls within theatres</p>
        </div>
    </div>

    <div class="card mb-4 border shadow-sm">
        <div class="card-header fw-semibold bg-white py-3">
            <i class="fa-solid fa-door-open text-primary me-2"></i>Hall Form
        </div>
        <div class="card-body">
            <asp:FormView ID="FormView1" runat="server" DataKeyNames="HALL_ID,THEATRE_ID" DataSourceID="SqlDataSource1" Width="100%">
                <ItemTemplate>
                    <div class="row g-3">
                        <div class="col-md-2">
                            <label class="form-label text-muted small">Hall ID</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="HALL_IDLabel" runat="server" Text='<%# Eval("HALL_ID") %>' /></p>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label text-muted small">Name</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="HALL_NAMELabel" runat="server" Text='<%# Bind("HALL_NAME") %>' /></p>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label text-muted small">Capacity</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="HALL_CAPACITYLabel" runat="server" Text='<%# Bind("HALL_CAPACITY") %>' /></p>
                        </div>
                        <div class="col-md-2">
                            <label class="form-label text-muted small">Theatre ID</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="THEATRE_IDLabel" runat="server" Text='<%# Eval("THEATRE_ID") %>' /></p>
                        </div>
                    </div>
                    <div class="d-flex mt-3 gap-2">
                        <asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit" Text="Edit" CssClass="btn btn-sm btn-outline-primary" />
                        <asp:LinkButton ID="DeleteButton" runat="server" CausesValidation="False" CommandName="Delete" Text="Delete" CssClass="btn btn-sm btn-outline-danger" />
                        <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="+ New Hall" CssClass="btn btn-sm btn-primary" />
                    </div>
                </ItemTemplate>
                <EditItemTemplate>
                    <div class="row g-3">
                        <div class="col-md-2">
                            <label class="form-label small fw-semibold">Hall ID</label>
                            <asp:Label ID="HALL_IDLabel1" runat="server" Text='<%# Eval("HALL_ID") %>' CssClass="form-control bg-light" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Name</label>
                            <asp:TextBox ID="HALL_NAMETextBox" runat="server" Text='<%# Bind("HALL_NAME") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Capacity</label>
                            <asp:TextBox ID="HALL_CAPACITYTextBox" runat="server" Text='<%# Bind("HALL_CAPACITY") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-2">
                            <label class="form-label small fw-semibold">Theatre ID</label>
                            <asp:Label ID="THEATRE_IDLabel1" runat="server" Text='<%# Eval("THEATRE_ID") %>' CssClass="form-control bg-light" />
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
                            <label class="form-label small fw-semibold">Hall ID</label>
                            <asp:TextBox ID="HALL_IDTextBox" runat="server" Text='<%# Bind("HALL_ID") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Name</label>
                            <asp:TextBox ID="HALL_NAMETextBox" runat="server" Text='<%# Bind("HALL_NAME") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Capacity</label>
                            <asp:TextBox ID="HALL_CAPACITYTextBox" runat="server" Text='<%# Bind("HALL_CAPACITY") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-2">
                            <label class="form-label small fw-semibold">Theatre ID</label>
                            <asp:TextBox ID="THEATRE_IDTextBox" runat="server" Text='<%# Bind("THEATRE_ID") %>' CssClass="form-control" />
                        </div>
                    </div>
                    <div class="d-flex mt-3 gap-2">
                        <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert Hall" CssClass="btn btn-sm btn-success" />
                        <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-sm btn-outline-secondary" />
                    </div>
                </InsertItemTemplate>
            </asp:FormView>
        </div>
    </div>

    <div class="card border shadow-sm">
        <div class="card-header fw-semibold bg-white py-3">
            <i class="fa-solid fa-table text-primary me-2"></i>All Halls
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="HALL_ID,THEATRE_ID" DataSourceID="SqlDataSource1"
                    CssClass="table-hover table-bordered mb-0 table align-middle"
                    HeaderStyle-CssClass="table-light fw-semibold" BorderStyle="None">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                        <asp:BoundField DataField="HALL_ID"       HeaderText="Hall ID"    ReadOnly="True" SortExpression="HALL_ID" />
                        <asp:BoundField DataField="HALL_NAME"     HeaderText="Name"       SortExpression="HALL_NAME" />
                        <asp:BoundField DataField="HALL_CAPACITY" HeaderText="Capacity"   SortExpression="HALL_CAPACITY" />
                        <asp:BoundField DataField="THEATRE_ID"    HeaderText="Theatre ID" ReadOnly="True" SortExpression="THEATRE_ID" />
                    </Columns>
                    <PagerStyle CssClass="d-flex justify-content-end p-2" />
                </asp:GridView>
            </div>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT * FROM &quot;HALL&quot;"
        DeleteCommand="DELETE FROM &quot;HALL&quot; WHERE &quot;HALL_ID&quot; = :HALL_ID AND &quot;THEATRE_ID&quot; = :THEATRE_ID"
        InsertCommand="INSERT INTO &quot;HALL&quot; (&quot;HALL_ID&quot;, &quot;HALL_NAME&quot;, &quot;HALL_CAPACITY&quot;, &quot;THEATRE_ID&quot;) VALUES (:HALL_ID, :HALL_NAME, :HALL_CAPACITY, :THEATRE_ID)"
        UpdateCommand="UPDATE &quot;HALL&quot; SET &quot;HALL_NAME&quot; = :HALL_NAME, &quot;HALL_CAPACITY&quot; = :HALL_CAPACITY WHERE &quot;HALL_ID&quot; = :HALL_ID AND &quot;THEATRE_ID&quot; = :THEATRE_ID">
        <DeleteParameters>
            <asp:Parameter Name="HALL_ID" Type="Decimal" />
            <asp:Parameter Name="THEATRE_ID" Type="Decimal" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="HALL_ID" Type="Decimal" />
            <asp:Parameter Name="HALL_NAME" Type="String" />
            <asp:Parameter Name="HALL_CAPACITY" Type="Decimal" />
            <asp:Parameter Name="THEATRE_ID" Type="Decimal" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="HALL_NAME" Type="String" />
            <asp:Parameter Name="HALL_CAPACITY" Type="Decimal" />
            <asp:Parameter Name="HALL_ID" Type="Decimal" />
            <asp:Parameter Name="THEATRE_ID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>

</asp:Content>
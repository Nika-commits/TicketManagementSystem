<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.Master" CodeBehind="Theatre.aspx.cs" Inherits="TicketManagement.Theatre" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="d-flex align-items-center justify-content-between border-bottom mb-4 pb-3">
        <div>
            <h4 class="fw-semibold mb-1">Theatres</h4>
            <p class="text-muted small mb-0">Manage theatre locations</p>
        </div>
    </div>

    <div class="card mb-4 border shadow-sm">
        <div class="card-header fw-semibold bg-white py-3">
            <i class="fa-solid fa-building text-primary me-2"></i>Theatre Form
        </div>
        <div class="card-body">
            <asp:FormView ID="FormView1" runat="server" DataKeyNames="THEATRE_ID" DataSourceID="SqlDataSource1" Width="100%">
                <ItemTemplate>
                    <div class="row g-3">
                        <div class="col-md-2">
                            <label class="form-label text-muted small">Theatre ID</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="THEATRE_IDLabel" runat="server" Text='<%# Eval("THEATRE_ID") %>' /></p>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label text-muted small">Name</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="THEATRE_NAMELabel" runat="server" Text='<%# Bind("THEATRE_NAME") %>' /></p>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label text-muted small">City</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="THEATRE_CITYLabel" runat="server" Text='<%# Bind("THEATRE_CITY") %>' /></p>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label text-muted small">Address</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="THEATRE_ADDRESSLabel" runat="server" Text='<%# Bind("THEATRE_ADDRESS") %>' /></p>
                        </div>
                    </div>
                    <div class="d-flex mt-3 gap-2">
                        <asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit" Text="Edit" CssClass="btn btn-sm btn-outline-primary" />
                        <asp:LinkButton ID="DeleteButton" runat="server" CausesValidation="False" CommandName="Delete" Text="Delete" CssClass="btn btn-sm btn-outline-danger" />
                        <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="+ New Theatre" CssClass="btn btn-sm btn-primary" />
                    </div>
                </ItemTemplate>
                <EditItemTemplate>
                    <div class="row g-3">
                        <div class="col-md-2">
                            <label class="form-label small fw-semibold">Theatre ID</label>
                            <asp:Label ID="THEATRE_IDLabel1" runat="server" Text='<%# Eval("THEATRE_ID") %>' CssClass="form-control bg-light" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Name</label>
                            <asp:TextBox ID="THEATRE_NAMETextBox" runat="server" Text='<%# Bind("THEATRE_NAME") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">City</label>
                            <asp:TextBox ID="THEATRE_CITYTextBox" runat="server" Text='<%# Bind("THEATRE_CITY") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-4">
                            <label class="form-label small fw-semibold">Address</label>
                            <asp:TextBox ID="THEATRE_ADDRESSTextBox" runat="server" Text='<%# Bind("THEATRE_ADDRESS") %>' CssClass="form-control" />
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
                            <label class="form-label small fw-semibold">Theatre ID</label>
                            <asp:TextBox ID="THEATRE_IDTextBox" runat="server" Text='<%# Bind("THEATRE_ID") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Name</label>
                            <asp:TextBox ID="THEATRE_NAMETextBox" runat="server" Text='<%# Bind("THEATRE_NAME") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">City</label>
                            <asp:TextBox ID="THEATRE_CITYTextBox" runat="server" Text='<%# Bind("THEATRE_CITY") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-4">
                            <label class="form-label small fw-semibold">Address</label>
                            <asp:TextBox ID="THEATRE_ADDRESSTextBox" runat="server" Text='<%# Bind("THEATRE_ADDRESS") %>' CssClass="form-control" />
                        </div>
                    </div>
                    <div class="d-flex mt-3 gap-2">
                        <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert Theatre" CssClass="btn btn-sm btn-success" />
                        <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-sm btn-outline-secondary" />
                    </div>
                </InsertItemTemplate>
            </asp:FormView>
        </div>
    </div>

    <div class="card border shadow-sm">
        <div class="card-header fw-semibold bg-white py-3">
            <i class="fa-solid fa-table text-primary me-2"></i>All Theatres
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="THEATRE_ID" DataSourceID="SqlDataSource1"
                    CssClass="table-hover table-bordered mb-0 table align-middle"
                    HeaderStyle-CssClass="table-light fw-semibold" BorderStyle="None">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                        <asp:BoundField DataField="THEATRE_ID"      HeaderText="ID"      ReadOnly="True" SortExpression="THEATRE_ID" />
                        <asp:BoundField DataField="THEATRE_NAME"    HeaderText="Name"    SortExpression="THEATRE_NAME" />
                        <asp:BoundField DataField="THEATRE_CITY"    HeaderText="City"    SortExpression="THEATRE_CITY" />
                        <asp:BoundField DataField="THEATRE_ADDRESS" HeaderText="Address" SortExpression="THEATRE_ADDRESS" />
                    </Columns>
                    <PagerStyle CssClass="d-flex justify-content-end p-2" />
                </asp:GridView>
            </div>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT * FROM &quot;THEATRE&quot;"
        DeleteCommand="DELETE FROM &quot;THEATRE&quot; WHERE &quot;THEATRE_ID&quot; = :THEATRE_ID"
        InsertCommand="INSERT INTO &quot;THEATRE&quot; (&quot;THEATRE_ID&quot;, &quot;THEATRE_NAME&quot;, &quot;THEATRE_CITY&quot;, &quot;THEATRE_ADDRESS&quot;) VALUES (:THEATRE_ID, :THEATRE_NAME, :THEATRE_CITY, :THEATRE_ADDRESS)"
        UpdateCommand="UPDATE &quot;THEATRE&quot; SET &quot;THEATRE_NAME&quot; = :THEATRE_NAME, &quot;THEATRE_CITY&quot; = :THEATRE_CITY, &quot;THEATRE_ADDRESS&quot; = :THEATRE_ADDRESS WHERE &quot;THEATRE_ID&quot; = :THEATRE_ID">
        <DeleteParameters><asp:Parameter Name="THEATRE_ID" Type="Decimal" /></DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="THEATRE_ID" Type="Decimal" />
            <asp:Parameter Name="THEATRE_NAME" Type="String" />
            <asp:Parameter Name="THEATRE_CITY" Type="String" />
            <asp:Parameter Name="THEATRE_ADDRESS" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="THEATRE_NAME" Type="String" />
            <asp:Parameter Name="THEATRE_CITY" Type="String" />
            <asp:Parameter Name="THEATRE_ADDRESS" Type="String" />
            <asp:Parameter Name="THEATRE_ID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>

</asp:Content>
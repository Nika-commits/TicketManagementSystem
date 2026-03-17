<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.Master" CodeBehind="Users.aspx.cs" Inherits="TicketManagement.Users" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Page Header -->
    <div class="d-flex align-items-center justify-content-between border-bottom mb-4 pb-3">
        <div>
            <h4 class="fw-semibold mb-1">Users</h4>
            <p class="text-muted small mb-0">Manage registered users</p>
        </div>
    </div>

    <!-- Insert / Edit Form -->
    <div class="card mb-4 border shadow-sm">
        <div class="card-header fw-semibold text-dark bg-white py-3">
            <i class="fa-solid fa-user-pen text-primary me-2"></i>User Form
        </div>
        <div class="card-body">
            <asp:FormView ID="FormView1" runat="server" DataKeyNames="USER_ID" DataSourceID="SqlDataSource1" Width="100%">

                <ItemTemplate>
                    <div class="row g-3">
                        <div class="col-md-3">
                            <label class="form-label text-muted small">User ID</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="USER_IDLabel" runat="server" Text='<%# Eval("USER_ID") %>' /></p>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label text-muted small">Username</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="USERNAMELabel" runat="server" Text='<%# Bind("USERNAME") %>' /></p>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label text-muted small">Address</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="ADDRESSLabel" runat="server" Text='<%# Bind("ADDRESS") %>' /></p>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label text-muted small">Phone</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="PHONELabel" runat="server" Text='<%# Bind("PHONE") %>' /></p>
                        </div>
                    </div>
                    <div class="d-flex mt-3 gap-2">
                        <asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit" Text="Edit" CssClass="btn btn-sm btn-outline-primary" />
                        <asp:LinkButton ID="DeleteButton" runat="server" CausesValidation="False" CommandName="Delete" Text="Delete" CssClass="btn btn-sm btn-outline-danger" />
                        <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="+ New User" CssClass="btn btn-sm btn-primary" />
                    </div>
                </ItemTemplate>

                <EditItemTemplate>
                    <div class="row g-3">
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">User ID</label>
                            <asp:Label ID="USER_IDLabel1" runat="server" Text='<%# Eval("USER_ID") %>' CssClass="form-control bg-light" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Username</label>
                            <asp:TextBox ID="USERNAMETextBox" runat="server" Text='<%# Bind("USERNAME") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Address</label>
                            <asp:TextBox ID="ADDRESSTextBox" runat="server" Text='<%# Bind("ADDRESS") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Phone</label>
                            <asp:TextBox ID="PHONETextBox" runat="server" Text='<%# Bind("PHONE") %>' CssClass="form-control" />
                        </div>
                    </div>
                    <div class="d-flex mt-3 gap-2">
                        <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Save Changes" CssClass="btn btn-sm btn-primary" />
                        <asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-sm btn-outline-secondary" />
                    </div>
                </EditItemTemplate>

                <InsertItemTemplate>
                    <div class="row g-3">
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">User ID</label>
                            <asp:TextBox ID="USER_IDTextBox" runat="server" Text='<%# Bind("USER_ID") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Username</label>
                            <asp:TextBox ID="USERNAMETextBox" runat="server" Text='<%# Bind("USERNAME") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Address</label>
                            <asp:TextBox ID="ADDRESSTextBox" runat="server" Text='<%# Bind("ADDRESS") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Phone</label>
                            <asp:TextBox ID="PHONETextBox" runat="server" Text='<%# Bind("PHONE") %>' CssClass="form-control" />
                        </div>
                    </div>
                    <div class="d-flex mt-3 gap-2">
                        <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert User" CssClass="btn btn-sm btn-success" />
                        <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-sm btn-outline-secondary" />
                    </div>
                </InsertItemTemplate>

            </asp:FormView>
        </div>
    </div>

    <!-- Grid -->
    <div class="card border shadow-sm">
        <div class="card-header fw-semibold text-dark bg-white py-3">
            <i class="fa-solid fa-table text-primary me-2"></i>All Users
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server"
                    AllowPaging="True"
                    AutoGenerateColumns="False"
                    DataKeyNames="USER_ID"
                    DataSourceID="SqlDataSource1"
                    CssClass="table-hover table-bordered mb-0 table align-middle"
                    HeaderStyle-CssClass="table-light fw-semibold"
                    BorderStyle="None">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True"
                            ControlStyle-CssClass="btn btn-sm btn-outline-primary me-1"
                            DeleteImageUrl="" />
                        <asp:BoundField DataField="USER_ID"   HeaderText="User ID"   ReadOnly="True" SortExpression="USER_ID" />
                        <asp:BoundField DataField="USERNAME"  HeaderText="Username"  SortExpression="USERNAME" />
                        <asp:BoundField DataField="ADDRESS"   HeaderText="Address"   SortExpression="ADDRESS" />
                        <asp:BoundField DataField="PHONE"     HeaderText="Phone"     SortExpression="PHONE" />
                    </Columns>
                    <PagerStyle CssClass="d-flex justify-content-end p-2" />
                </asp:GridView>
            </div>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT &quot;USER_ID&quot;, &quot;USERNAME&quot;, &quot;ADDRESS&quot;, &quot;PHONE&quot; FROM &quot;USERS&quot;"
        DeleteCommand="DELETE FROM &quot;USERS&quot; WHERE &quot;USER_ID&quot; = :USER_ID"
        InsertCommand="INSERT INTO &quot;USERS&quot; (&quot;USER_ID&quot;, &quot;USERNAME&quot;, &quot;ADDRESS&quot;, &quot;PHONE&quot;) VALUES (:USER_ID, :USERNAME, :ADDRESS, :PHONE)"
        UpdateCommand="UPDATE &quot;USERS&quot; SET &quot;USERNAME&quot; = :USERNAME, &quot;ADDRESS&quot; = :ADDRESS, &quot;PHONE&quot; = :PHONE WHERE &quot;USER_ID&quot; = :USER_ID">
        <DeleteParameters><asp:Parameter Name="USER_ID" Type="Decimal" /></DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="USER_ID" Type="Decimal" />
            <asp:Parameter Name="USERNAME" Type="String" />
            <asp:Parameter Name="ADDRESS" Type="String" />
            <asp:Parameter Name="PHONE" Type="Decimal" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="USERNAME" Type="String" />
            <asp:Parameter Name="ADDRESS" Type="String" />
            <asp:Parameter Name="PHONE" Type="Decimal" />
            <asp:Parameter Name="USER_ID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>

</asp:Content>
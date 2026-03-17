<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.Master" CodeBehind="Movies.aspx.cs" Inherits="TicketManagement.Movies" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="d-flex align-items-center justify-content-between border-bottom mb-4 pb-3">
        <div>
            <h4 class="fw-semibold mb-1">Movies</h4>
            <p class="text-muted small mb-0">Manage movie catalogue</p>
        </div>
    </div>

    <div class="card mb-4 border shadow-sm">
        <div class="card-header fw-semibold bg-white py-3">
            <i class="fa-solid fa-film text-primary me-2"></i>Movie Form
        </div>
        <div class="card-body">
            <asp:FormView ID="FormView1" runat="server" DataKeyNames="MOVIE_ID" DataSourceID="SqlDataSource1" Width="100%">
                <ItemTemplate>
                    <div class="row g-3">
                        <div class="col-md-2">
                            <label class="form-label text-muted small">Movie ID</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="MOVIE_IDLabel" runat="server" Text='<%# Eval("MOVIE_ID") %>' /></p>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label text-muted small">Title</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="MOVIE_TITLELabel" runat="server" Text='<%# Bind("MOVIE_TITLE") %>' /></p>
                        </div>
                        <div class="col-md-2">
                            <label class="form-label text-muted small">Runtime</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="RUNTIMELabel" runat="server" Text='<%# Bind("RUNTIME") %>' /></p>
                        </div>
                        <div class="col-md-2">
                            <label class="form-label text-muted small">Language</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="LANGUAGELabel" runat="server" Text='<%# Bind("LANGUAGE") %>' /></p>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label text-muted small">Release Date</label>
                            <p class="fw-semibold mb-0"><asp:Label ID="RELEASE_DATELabel" runat="server" Text='<%# Bind("RELEASE_DATE") %>' /></p>
                        </div>
                    </div>
                    <div class="d-flex mt-3 gap-2">
                        <asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit" Text="Edit" CssClass="btn btn-sm btn-outline-primary" />
                        <asp:LinkButton ID="DeleteButton" runat="server" CausesValidation="False" CommandName="Delete" Text="Delete" CssClass="btn btn-sm btn-outline-danger" />
                        <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="+ New Movie" CssClass="btn btn-sm btn-primary" />
                    </div>
                </ItemTemplate>
                <EditItemTemplate>
                    <div class="row g-3">
                        <div class="col-md-2">
                            <label class="form-label small fw-semibold">Movie ID</label>
                            <asp:Label ID="MOVIE_IDLabel1" runat="server" Text='<%# Eval("MOVIE_ID") %>' CssClass="form-control bg-light" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Title</label>
                            <asp:TextBox ID="MOVIE_TITLETextBox" runat="server" Text='<%# Bind("MOVIE_TITLE") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-2">
                            <label class="form-label small fw-semibold">Runtime</label>
                            <asp:TextBox ID="RUNTIMETextBox" runat="server" Text='<%# Bind("RUNTIME") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-2">
                            <label class="form-label small fw-semibold">Language</label>
                            <asp:TextBox ID="LANGUAGETextBox" runat="server" Text='<%# Bind("LANGUAGE") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Release Date</label>
                            <asp:TextBox ID="RELEASE_DATETextBox" runat="server" Text='<%# Bind("RELEASE_DATE") %>' CssClass="form-control" />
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
                            <label class="form-label small fw-semibold">Movie ID</label>
                            <asp:TextBox ID="MOVIE_IDTextBox" runat="server" Text='<%# Bind("MOVIE_ID") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Title</label>
                            <asp:TextBox ID="MOVIE_TITLETextBox" runat="server" Text='<%# Bind("MOVIE_TITLE") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-2">
                            <label class="form-label small fw-semibold">Runtime</label>
                            <asp:TextBox ID="RUNTIMETextBox" runat="server" Text='<%# Bind("RUNTIME") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-2">
                            <label class="form-label small fw-semibold">Language</label>
                            <asp:TextBox ID="LANGUAGETextBox" runat="server" Text='<%# Bind("LANGUAGE") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Release Date</label>
                            <asp:TextBox ID="RELEASE_DATETextBox" runat="server" Text='<%# Bind("RELEASE_DATE") %>' CssClass="form-control" />
                        </div>
                    </div>
                    <div class="d-flex mt-3 gap-2">
                        <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert Movie" CssClass="btn btn-sm btn-success" />
                        <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-sm btn-outline-secondary" />
                    </div>
                </InsertItemTemplate>
            </asp:FormView>
        </div>
    </div>

    <div class="card border shadow-sm">
        <div class="card-header fw-semibold bg-white py-3">
            <i class="fa-solid fa-table text-primary me-2"></i>All Movies
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="MOVIE_ID" DataSourceID="SqlDataSource1"
                    CssClass="table-hover table-bordered mb-0 table align-middle"
                    HeaderStyle-CssClass="table-light fw-semibold" BorderStyle="None">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                        <asp:BoundField DataField="MOVIE_ID"     HeaderText="ID"           ReadOnly="True" SortExpression="MOVIE_ID" />
                        <asp:BoundField DataField="MOVIE_TITLE"  HeaderText="Title"         SortExpression="MOVIE_TITLE" />
                        <asp:BoundField DataField="RUNTIME"      HeaderText="Runtime"       SortExpression="RUNTIME" />
                        <asp:BoundField DataField="LANGUAGE"     HeaderText="Language"      SortExpression="LANGUAGE" />
                        <asp:BoundField DataField="RELEASE_DATE" HeaderText="Release Date"  SortExpression="RELEASE_DATE" DataFormatString="{0:dd MMM yyyy}" />
                    </Columns>
                    <PagerStyle CssClass="d-flex justify-content-end p-2" />
                </asp:GridView>
            </div>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT * FROM &quot;MOVIE&quot;"
        DeleteCommand="DELETE FROM &quot;MOVIE&quot; WHERE &quot;MOVIE_ID&quot; = :MOVIE_ID"
        InsertCommand="INSERT INTO &quot;MOVIE&quot; (&quot;MOVIE_ID&quot;, &quot;MOVIE_TITLE&quot;, &quot;RUNTIME&quot;, &quot;LANGUAGE&quot;, &quot;RELEASE_DATE&quot;) VALUES (:MOVIE_ID, :MOVIE_TITLE, :RUNTIME, :LANGUAGE, :RELEASE_DATE)"
        UpdateCommand="UPDATE &quot;MOVIE&quot; SET &quot;MOVIE_TITLE&quot; = :MOVIE_TITLE, &quot;RUNTIME&quot; = :RUNTIME, &quot;LANGUAGE&quot; = :LANGUAGE, &quot;RELEASE_DATE&quot; = :RELEASE_DATE WHERE &quot;MOVIE_ID&quot; = :MOVIE_ID">
        <DeleteParameters><asp:Parameter Name="MOVIE_ID" Type="Decimal" /></DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="MOVIE_ID" Type="Decimal" />
            <asp:Parameter Name="MOVIE_TITLE" Type="String" />
            <asp:Parameter Name="RUNTIME" Type="Decimal" />
            <asp:Parameter Name="LANGUAGE" Type="String" />
            <asp:Parameter Name="RELEASE_DATE" Type="DateTime" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="MOVIE_TITLE" Type="String" />
            <asp:Parameter Name="RUNTIME" Type="Decimal" />
            <asp:Parameter Name="LANGUAGE" Type="String" />
            <asp:Parameter Name="RELEASE_DATE" Type="DateTime" />
            <asp:Parameter Name="MOVIE_ID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>

</asp:Content>
<%@ Page Title="Manage packages" Language="C#" MasterPageFile="~/AdminPortal/Admin.Master" AutoEventWireup="true"
    CodeFile="ManagePackages.aspx.cs" Inherits="AdminPortal_ManagePackages" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid px-4">
        <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 gap-2">
            <h1 class="h3 mb-0">Manage packages</h1>
            <asp:Button ID="btnShowAdd" runat="server" Text="+ Add new package"
                CssClass="btn iea-btn-coral" OnClick="btnShowAdd_Click" CausesValidation="false" />
        </div>

        <asp:Label ID="lblMsg" runat="server" Visible="false"
            CssClass="alert alert-success iea-autohide d-block" />

        <asp:Panel ID="pnlAdd" runat="server" Visible="false" CssClass="iea-panel mb-4" DefaultButton="btnInsert">
            <h2 class="h5 mb-3">New package</h2>
            <div class="row g-3">
                <div class="col-md-6">
                    <label class="form-label" for="<%= txtNewTitle.ClientID %>">Title</label>
                    <asp:TextBox ID="txtNewTitle" runat="server" CssClass="form-control" MaxLength="120" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtNewTitle" ValidationGroup="add"
                        CssClass="iea-validator" Display="Dynamic" ErrorMessage="A title is required." />
                </div>
                <div class="col-md-3">
                    <label class="form-label" for="<%= ddlNewCategory.ClientID %>">Category</label>
                    <asp:DropDownList ID="ddlNewCategory" runat="server" CssClass="form-select"
                        DataSourceID="sdsCategories" DataTextField="CategoryName" DataValueField="CategoryID" />
                </div>
                <div class="col-md-3">
                    <label class="form-label" for="<%= txtNewPrice.ClientID %>">Price (Rs)</label>
                    <asp:TextBox ID="txtNewPrice" runat="server" CssClass="form-control" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtNewPrice" ValidationGroup="add"
                        CssClass="iea-validator" Display="Dynamic" ErrorMessage="A price is required." />
                    <asp:RangeValidator runat="server" ControlToValidate="txtNewPrice" ValidationGroup="add"
                        Type="Double" MinimumValue="0" MaximumValue="1000000"
                        CssClass="iea-validator" Display="Dynamic" ErrorMessage="Price must be 0 - 1,000,000." />
                </div>
                <div class="col-md-4">
                    <label class="form-label" for="<%= txtNewLocation.ClientID %>">Location</label>
                    <asp:TextBox ID="txtNewLocation" runat="server" CssClass="form-control" MaxLength="100" />
                </div>
                <div class="col-md-4">
                    <label class="form-label" for="<%= txtNewDuration.ClientID %>">Duration label</label>
                    <asp:TextBox ID="txtNewDuration" runat="server" CssClass="form-control" MaxLength="50" placeholder="e.g. 3 nights, Half day" />
                </div>
                <div class="col-md-4">
                    <label class="form-label" for="<%= txtNewImageUrl.ClientID %>">Photo path</label>
                    <asp:TextBox ID="txtNewImageUrl" runat="server" CssClass="form-control" MaxLength="255"
                        placeholder="~/Assets/img/packages/example.jpg" />
                </div>
                <div class="col-md-4 d-flex align-items-end">
                    <div class="form-check">
                        <asp:CheckBox ID="chkNewFeatured" runat="server" CssClass="form-check-input" />
                        <label class="form-check-label" for="<%= chkNewFeatured.ClientID %>">Show as featured on the home page</label>
                    </div>
                </div>
                <div class="col-12">
                    <label class="form-label" for="<%= txtNewShortDesc.ClientID %>">Short description</label>
                    <asp:TextBox ID="txtNewShortDesc" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" MaxLength="250" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtNewShortDesc" ValidationGroup="add"
                        CssClass="iea-validator" Display="Dynamic" ErrorMessage="A short description is required." />
                </div>
                <div class="col-12">
                    <label class="form-label" for="<%= txtNewFullDesc.ClientID %>">Full description (optional)</label>
                    <asp:TextBox ID="txtNewFullDesc" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control" />
                </div>
                <div class="col-12 d-flex gap-2">
                    <asp:Button ID="btnInsert" runat="server" Text="Save package" CssClass="btn iea-btn-lagoon"
                        OnClick="btnInsert_Click" ValidationGroup="add" />
                    <asp:Button runat="server" Text="Cancel" CssClass="btn btn-outline-secondary"
                        OnClick="btnCancelAdd_Click" CausesValidation="false" />
                </div>
            </div>
        </asp:Panel>

        <%-- Requirement: declarative data binding - GridView + SqlDataSource with inline edit,
             and a soft delete (IsActive = 0) so past orders keep their package reference. --%>
        <asp:SqlDataSource ID="sdsPackages" runat="server"
            ConnectionString="<%$ ConnectionStrings:IslandEscapeDb %>"
            SelectCommand="SELECT p.PackageID, p.Title, p.CategoryID, c.CategoryName, p.Price,
                                  p.Location, p.DurationLabel, p.IsFeatured, p.IsActive, p.ImageUrl
                           FROM Packages p INNER JOIN Categories c ON c.CategoryID = p.CategoryID
                           ORDER BY p.IsActive DESC, c.DisplayOrder, p.Title"
            UpdateCommand="UPDATE Packages SET Title=@Title, CategoryID=@CategoryID, Price=@Price,
                                  Location=@Location, DurationLabel=@DurationLabel,
                                  IsFeatured=@IsFeatured, ImageUrl=@ImageUrl, ModifiedOn=SYSDATETIME()
                           WHERE PackageID=@PackageID"
            DeleteCommand="UPDATE Packages SET IsActive = 0, ModifiedOn = SYSDATETIME() WHERE PackageID=@PackageID">
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="sdsCategories" runat="server"
            ConnectionString="<%$ ConnectionStrings:IslandEscapeDb %>"
            SelectCommand="SELECT CategoryID, CategoryName FROM Categories ORDER BY DisplayOrder" />

        <%-- Requirement: sortable, data-bound GridView. Click a column header to sort. --%>
        <div class="iea-grid-scroll">
        <asp:GridView ID="gvPackages" runat="server" DataSourceID="sdsPackages" DataKeyNames="PackageID"
            AutoGenerateColumns="false" CssClass="table iea-grid align-middle" GridLines="None"
            AllowSorting="true"
            OnRowCommand="gvPackages_RowCommand" OnRowDeleted="gvPackages_RowDeleted" OnRowUpdated="gvPackages_RowUpdated">
            <Columns>
                <asp:BoundField DataField="PackageID" HeaderText="ID" SortExpression="PackageID" ReadOnly="true" />
                <asp:BoundField DataField="Title" HeaderText="Title" SortExpression="Title" />
                <asp:TemplateField HeaderText="Category" SortExpression="CategoryName">
                    <ItemTemplate><%# Eval("CategoryName") %></ItemTemplate>
                    <EditItemTemplate>
                        <asp:DropDownList ID="ddlCat" runat="server" CssClass="form-select form-select-sm"
                            DataSourceID="sdsCategories" DataTextField="CategoryName" DataValueField="CategoryID"
                            SelectedValue='<%# Bind("CategoryID") %>' />
                    </EditItemTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="Price" HeaderText="Price (Rs)" DataFormatString="{0:N0}" SortExpression="Price"
                    ItemStyle-CssClass="text-end" HeaderStyle-CssClass="text-end" />
                <asp:BoundField DataField="Location" HeaderText="Location" />
                <asp:BoundField DataField="DurationLabel" HeaderText="Duration" />
                <asp:BoundField DataField="ImageUrl" HeaderText="Photo path" />
                <asp:CheckBoxField DataField="IsFeatured" HeaderText="Featured" SortExpression="IsFeatured"
                    ItemStyle-CssClass="text-center" HeaderStyle-CssClass="text-center" />
                <asp:TemplateField HeaderText="Status" SortExpression="IsActive" ItemStyle-CssClass="text-center" HeaderStyle-CssClass="text-center">
                    <ItemTemplate>
                        <span class='<%# "iea-status-text " + ((bool)Eval("IsActive") ? "iea-status-active" : "iea-status-retired") %>'>
                            <%# (bool)Eval("IsActive") ? "Active" : "Retired" %>
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField ItemStyle-CssClass="text-end">
                    <ItemTemplate>
                        <asp:LinkButton runat="server" CommandName="Edit" CssClass="btn btn-sm btn-outline-secondary iea-admin-action-btn" CausesValidation="false">Edit</asp:LinkButton>
                        <asp:LinkButton runat="server" CommandName="Delete" Visible='<%# (bool)Eval("IsActive") %>'
                            CssClass="btn btn-sm btn-outline-danger iea-confirm iea-admin-action-btn"
                            data-confirm="Retire this package? It disappears from the shop but stays in order history."
                            CausesValidation="false">Retire</asp:LinkButton>
                        <asp:LinkButton runat="server" CommandName="Reactivate" CommandArgument='<%# Eval("PackageID") %>'
                            Visible='<%# !(bool)Eval("IsActive") %>'
                            CssClass="btn btn-sm btn-outline-success iea-admin-action-btn" CausesValidation="false">Reactivate</asp:LinkButton>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:LinkButton runat="server" CommandName="Update" CssClass="btn btn-sm iea-btn-lagoon">Save</asp:LinkButton>
                        <asp:LinkButton runat="server" CommandName="Cancel" CssClass="btn btn-sm btn-outline-secondary" CausesValidation="false">Cancel</asp:LinkButton>
                    </EditItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
            </div>
    </div>
</asp:Content>

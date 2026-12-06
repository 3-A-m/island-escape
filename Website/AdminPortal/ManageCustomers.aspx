<%@ Page Title="Manage customers" Language="C#" MasterPageFile="~/AdminPortal/Admin.Master" AutoEventWireup="true"
    CodeFile="ManageCustomers.aspx.cs" Inherits="AdminPortal_ManageCustomers" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid px-4">
        <h1 class="h3 mb-4">Manage customers</h1>

        <asp:Label ID="lblMsg" runat="server" Visible="false"
            CssClass="alert alert-success iea-autohide d-block" />

        <%-- Requirement: admins can deactivate accounts. Uses the membership API
             (IsApproved / UnlockUser) rather than raw SQL on the aspnet_ tables. --%>
        <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="false"
            CssClass="table iea-grid align-middle" GridLines="None"
            OnRowCommand="gvUsers_RowCommand">
            <Columns>
                <asp:BoundField DataField="UserName" HeaderText="Username" />
                <asp:BoundField DataField="Email" HeaderText="Email" />
                <asp:BoundField DataField="CreationDate" HeaderText="Joined" DataFormatString="{0:dd MMM yyyy}" />
                <asp:BoundField DataField="LastLoginDate" HeaderText="Last sign in" DataFormatString="{0:dd MMM yyyy, HH:mm}" />
                <asp:TemplateField HeaderText="Role" ItemStyle-CssClass="text-center" HeaderStyle-CssClass="text-center">
                    <ItemTemplate>
                        <span class='<%# (bool)Eval("IsAdmin") ? "badge text-bg-dark" : "badge text-bg-light border" %>'>
                            <%# (bool)Eval("IsAdmin") ? "Admin" : "Customer" %>
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Status" ItemStyle-CssClass="text-center" HeaderStyle-CssClass="text-center">
                    <ItemTemplate>
                        <span class='<%# StatusBadge((bool)Eval("IsApproved"), (bool)Eval("IsLockedOut")) %>'>
                            <%# StatusText((bool)Eval("IsApproved"), (bool)Eval("IsLockedOut")) %>
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField ItemStyle-CssClass="text-end">
                    <ItemTemplate>
                        <asp:LinkButton runat="server" CommandName="Deactivate" CommandArgument='<%# Eval("UserName") %>'
                            Visible='<%# (bool)Eval("IsApproved") && !(bool)Eval("IsSelf") %>'
                            CssClass="btn btn-sm btn-outline-danger iea-confirm"
                            data-confirm="Deactivate this account? The customer will no longer be able to sign in.">Deactivate</asp:LinkButton>
                        <asp:LinkButton runat="server" CommandName="Activate" CommandArgument='<%# Eval("UserName") %>'
                            Visible='<%# !(bool)Eval("IsApproved") %>'
                            CssClass="btn btn-sm btn-outline-success">Activate</asp:LinkButton>
                        <asp:LinkButton runat="server" CommandName="Unlock" CommandArgument='<%# Eval("UserName") %>'
                            Visible='<%# (bool)Eval("IsLockedOut") %>'
                            CssClass="btn btn-sm btn-outline-warning">Unlock</asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>

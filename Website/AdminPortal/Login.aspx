<%@ Page Title="Admin sign in" Language="C#" MasterPageFile="~/AdminPortal/Admin.Master" AutoEventWireup="true"
    CodeFile="Login.aspx.cs" Inherits="AdminPortal_Login" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <div class="container" style="max-width:440px">
        <div class="iea-panel mt-5">
            <h1 class="h4 mb-1">Administrator sign in</h1>
            <p class="text-muted small mb-4">This area is restricted to Island Escape staff.</p>

            <asp:Panel runat="server" DefaultButton="btnLogin">
                <div class="mb-3">
                    <label class="form-label" for="<%= txtUserName.ClientID %>">Username</label>
                    <asp:TextBox ID="txtUserName" runat="server" CssClass="form-control" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtUserName"
                        CssClass="iea-validator" Display="Dynamic" ErrorMessage="Enter your username." />
                </div>
                <div class="mb-3">
                    <label class="form-label" for="<%= txtPassword.ClientID %>">Password</label>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPassword"
                        CssClass="iea-validator" Display="Dynamic" ErrorMessage="Enter your password." />
                </div>
                <asp:Button ID="btnLogin" runat="server" Text="Sign in"
                    CssClass="btn iea-btn-lagoon w-100" OnClick="btnLogin_Click" />
            </asp:Panel>

            <asp:Label ID="lblError" runat="server" Visible="false" CssClass="alert alert-danger d-block mt-3 mb-0" />
        </div>
    </div>
</asp:Content>

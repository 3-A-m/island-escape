<%@ Page Title="Sign in" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeFile="Login.aspx.cs" Inherits="Account_Login" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <section class="iea-section">
        <div class="container" style="max-width:460px">
            <div class="iea-panel">
                <h1 class="h3 mb-1">Welcome back</h1>
                <p class="text-muted mb-4">Sign in to book packages and see your history.</p>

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
                    <div class="form-check mb-3">
                        <asp:CheckBox ID="chkRemember" runat="server" CssClass="form-check-input" />
                        <label class="form-check-label" for="<%= chkRemember.ClientID %>">Keep me signed in</label>
                    </div>
                    <asp:Button ID="btnLogin" runat="server" Text="Sign in"
                        CssClass="btn iea-btn-lagoon w-100" OnClick="btnLogin_Click" />
                </asp:Panel>

                <asp:Label ID="lblError" runat="server" Visible="false" CssClass="alert alert-danger d-block mt-3 mb-0" />

                <hr class="my-4" />
                <p class="small mb-1"><a runat="server" href="~/Account/Recovery.aspx">Forgot your password?</a></p>
                <p class="small mb-0">New here? <a runat="server" href="~/Account/Register.aspx">Create a free account</a>.</p>
            </div>
        </div>
    </section>
</asp:Content>

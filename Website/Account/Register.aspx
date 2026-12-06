<%@ Page Title="Create account" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeFile="Register.aspx.cs" Inherits="Account_Register" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <section class="iea-section">
        <div class="container" style="max-width:720px">
            <div class="iea-panel">
                <h1 class="h3 mb-1">Create your free account</h1>
                <p class="text-muted mb-4">Members can book packages, pay online and download purchase history.</p>

                <asp:Panel runat="server" DefaultButton="btnRegister">
                <div class="row g-3">
                    <div class="col-md-6">
    <label class="form-label" for="<%= txtFirstName.ClientID %>">First name</label>
    <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" MaxLength="60" />
    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtFirstName"
        CssClass="iea-validator" Display="Dynamic" ErrorMessage="Your first name is required." />
</div>
<div class="col-md-6">
    <label class="form-label" for="<%= txtLastName.ClientID %>">Last name</label>
    <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" MaxLength="60" />
    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtLastName"
        CssClass="iea-validator" Display="Dynamic" ErrorMessage="Your last name is required." />
</div>
                    <div class="col-md-6">
                        <label class="form-label" for="<%= txtUserName.ClientID %>">Username</label>
                        <asp:TextBox ID="txtUserName" runat="server" CssClass="form-control" MaxLength="60" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtUserName"
                            CssClass="iea-validator" Display="Dynamic" ErrorMessage="Choose a username." />
                        <asp:RegularExpressionValidator runat="server" ControlToValidate="txtUserName"
                            ValidationExpression="^[a-zA-Z0-9_.-]{3,60}$" CssClass="iea-validator" Display="Dynamic"
                            ErrorMessage="3-60 letters, digits, dots, dashes or underscores." />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label" for="<%= txtEmail.ClientID %>">Email address</label>
                        <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control" MaxLength="120" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail"
                            CssClass="iea-validator" Display="Dynamic" ErrorMessage="An email address is required." />
                        <asp:RegularExpressionValidator runat="server" ControlToValidate="txtEmail"
                            ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" CssClass="iea-validator" Display="Dynamic"
                            ErrorMessage="That email does not look valid." />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label" for="<%= txtPhone.ClientID %>">Phone (optional)</label>
                        <asp:TextBox ID="txtPhone" runat="server" TextMode="Phone" CssClass="form-control" MaxLength="20" />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label" for="<%= txtPassword.ClientID %>">Password</label>
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPassword"
                            CssClass="iea-validator" Display="Dynamic" ErrorMessage="Choose a password." />
                        <small class="text-muted">At least 8 characters including one symbol, e.g. Lagoon@2026</small>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label" for="<%= txtConfirm.ClientID %>">Confirm password</label>
                        <asp:TextBox ID="txtConfirm" runat="server" TextMode="Password" CssClass="form-control" />
                        <asp:CompareValidator runat="server" ControlToValidate="txtConfirm" ControlToCompare="txtPassword"
                            CssClass="iea-validator" Display="Dynamic" ErrorMessage="Passwords do not match." />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label" for="<%= ddlQuestion.ClientID %>">Security question</label>
                        <asp:DropDownList ID="ddlQuestion" runat="server" CssClass="form-select">
                            <asp:ListItem>What was the name of your first pet?</asp:ListItem>
                            <asp:ListItem>In which town was your mother born?</asp:ListItem>
                            <asp:ListItem>What was your first school called?</asp:ListItem>
                            <asp:ListItem>What is your favourite Mauritian dish?</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label" for="<%= txtAnswer.ClientID %>">Your answer</label>
                        <asp:TextBox ID="txtAnswer" runat="server" CssClass="form-control" MaxLength="120" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtAnswer"
                            CssClass="iea-validator" Display="Dynamic" ErrorMessage="Needed for password recovery." />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label" for="<%= txtDob.ClientID %>">Date of birth (optional)</label>
                        <asp:TextBox ID="txtDob" runat="server" TextMode="Date" CssClass="form-control" />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label" for="<%= txtCity.ClientID %>">City / village (optional)</label>
                        <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" MaxLength="60" />
                    </div>
                    <div class="col-12">
                        <div class="form-check">
                            <asp:CheckBox ID="chkTerms" runat="server" CssClass="form-check-input" />
                            <label class="form-check-label" for="<%= chkTerms.ClientID %>">
                                I agree to the booking terms and the privacy policy.
                            </label>
                        </div>
                        <asp:CustomValidator ID="cvTerms" runat="server" CssClass="iea-validator" Display="Dynamic"
                            ErrorMessage="You must accept the terms to register." OnServerValidate="cvTerms_ServerValidate" />
                    </div>
                    <div class="col-12">
                        <asp:Button ID="btnRegister" runat="server" Text="Create account"
                            CssClass="btn iea-btn-coral px-4" OnClick="btnRegister_Click" />
                    </div>
                </div>
                </asp:Panel>

                <asp:Label ID="lblError" runat="server" Visible="false" CssClass="alert alert-danger d-block mt-3 mb-0" />
            </div>
        </div>
    </section>
</asp:Content>

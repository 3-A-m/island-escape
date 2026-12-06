<%@ Page Title="Password recovery" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeFile="Recovery.aspx.cs" Inherits="Account_Recovery" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <section class="iea-section">
        <div class="container" style="max-width:520px">
            <div class="iea-panel">
                <h1 class="h3 mb-1">Reset your password</h1>
                <p class="text-muted mb-4">
                    Enter your username, answer your security question and we will email
                    you a new temporary password.
                </p>

                <%-- Built-in ASP.NET control: username -> security question -> emails a new password.
                     SMTP is configured to drop .eml files into C:\IslandEscapeMail for the demo. --%>
                <asp:PasswordRecovery ID="pwdRecovery" runat="server" RenderOuterTable="false"
                    SuccessText="Done! A new temporary password has been emailed to you. Check C:\IslandEscapeMail during the demo, sign in, then change it from your profile page."
                    GeneralFailureText="We could not reset the password. Check your username and answer, then try again.">
                    <MailDefinition From="no-reply@islandescape.mu"
                        Subject="Island Escape Adventures - your new password" />
                    <UserNameTemplate>
                        <label class="form-label">Username</label>
                        <asp:TextBox ID="UserName" runat="server" CssClass="form-control mb-2" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="UserName"
                            CssClass="iea-validator" Display="Dynamic" ErrorMessage="Enter your username."
                            ValidationGroup="pwdRecovery" />
                        <asp:Button ID="SubmitButton" runat="server" CommandName="Submit" Text="Continue"
                            CssClass="btn iea-btn-lagoon w-100 mt-2" ValidationGroup="pwdRecovery" />
                        <p class="iea-validator mt-2 mb-0"><asp:Literal ID="FailureText" runat="server" /></p>
                    </UserNameTemplate>
                    <QuestionTemplate>
                        <p class="mb-1"><strong>Your question:</strong></p>
                        <p class="mb-3"><asp:Literal ID="Question" runat="server" /></p>
                        <label class="form-label">Answer</label>
                        <asp:TextBox ID="Answer" runat="server" CssClass="form-control mb-2" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="Answer"
                            CssClass="iea-validator" Display="Dynamic" ErrorMessage="An answer is required."
                            ValidationGroup="pwdRecovery" />
                        <asp:Button ID="SubmitButton" runat="server" CommandName="Submit" Text="Reset my password"
                            CssClass="btn iea-btn-coral w-100 mt-2" ValidationGroup="pwdRecovery" />
                        <p class="iea-validator mt-2 mb-0"><asp:Literal ID="FailureText" runat="server" /></p>
                    </QuestionTemplate>
                </asp:PasswordRecovery>

                <hr class="my-4" />
                <p class="small mb-0"><a runat="server" href="~/Account/Login.aspx">Back to sign in</a></p>
            </div>
        </div>
    </section>
</asp:Content>

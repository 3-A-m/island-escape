<%@ Page Title="Contact us" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeFile="Contact.aspx.cs" Inherits="ContactPage" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <section class="iea-page-head">
        <div class="container py-4">
            <p class="iea-eyebrow mb-1">We reply within one working day</p>
            <h1 class="mb-0">Contact us</h1>
        </div>
    </section>

    <section class="iea-section pt-4">
        <div class="container" style="max-width:760px">
            <asp:Panel runat="server" DefaultButton="btnSend" CssClass="iea-panel">
                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label" for="<%= txtName.ClientID %>">Your name</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" MaxLength="100" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtName"
                            CssClass="iea-validator" Display="Dynamic" ErrorMessage="Please tell us your name." />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label" for="<%= txtEmail.ClientID %>">Email address</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" MaxLength="120" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail"
                            CssClass="iea-validator" Display="Dynamic" ErrorMessage="We need an email to reply to." />
                        <asp:RegularExpressionValidator runat="server" ControlToValidate="txtEmail"
                            ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                            CssClass="iea-validator" Display="Dynamic" ErrorMessage="That email does not look valid." />
                    </div>
                    <div class="col-12">
                        <label class="form-label" for="<%= ddlSubject.ClientID %>">Subject</label>
                        <asp:DropDownList ID="ddlSubject" runat="server" CssClass="form-select">
                            <asp:ListItem Value="">Choose a subject...</asp:ListItem>
                            <asp:ListItem>Question about a package</asp:ListItem>
                            <asp:ListItem>Problem with a booking or payment</asp:ListItem>
                            <asp:ListItem>My account</asp:ListItem>
                            <asp:ListItem>Something else</asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="ddlSubject"
                            CssClass="iea-validator" Display="Dynamic" ErrorMessage="Choose a subject." />
                    </div>
                    <div class="col-12">
                        <label class="form-label" for="<%= txtMessage.ClientID %>">Message</label>
                        <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="6"
                            CssClass="form-control iea-count-me" MaxLength="2000" />
                        <div class="d-flex justify-content-between">
                            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtMessage"
                                CssClass="iea-validator" Display="Dynamic" ErrorMessage="Please write a message." />
                            <small id="msgCounter" class="text-muted"></small>
                        </div>
                    </div>
                    <div class="col-12">
                        <asp:Button ID="btnSend" runat="server" Text="Send message"
                            CssClass="btn iea-btn-lagoon px-4" OnClick="btnSend_Click" />
                    </div>
                </div>
            </asp:Panel>
            <asp:Label ID="lblDone" runat="server" Visible="false"
                CssClass="alert alert-success d-block mt-3"
                Text="Thank you - your message has been received. Our team will get back to you shortly." />
        </div>
    </section>
</asp:Content>

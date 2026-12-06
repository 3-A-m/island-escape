<%@ Page Title="Checkout" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeFile="Checkout.aspx.cs" Inherits="CheckoutPage" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <section class="iea-page-head">
        <div class="container py-4">
            <p class="iea-eyebrow mb-1">Secure payment (simulated for this project)</p>
            <h1 class="mb-0">Checkout</h1>
        </div>
    </section>

    <section class="iea-section pt-4">
        <div class="container">
            <div class="row g-4">
                <div class="col-lg-7">
                    <asp:Panel runat="server" DefaultButton="btnPay" CssClass="iea-panel">
                        <h2 class="h5 mb-3">Payment details</h2>

                        <div class="mb-3">
                            <span class="form-label d-block">Payment method</span>
                            <asp:RadioButtonList ID="rblMethod" runat="server" RepeatDirection="Horizontal"
                                CssClass="iea-radio-row">
                                <asp:ListItem Selected="True">Credit / debit card</asp:ListItem>
                                <asp:ListItem>MCB Juice</asp:ListItem>
                                <asp:ListItem>my.t money</asp:ListItem>
                            </asp:RadioButtonList>
                        </div>

                        <div class="row g-3">
                            <div class="col-12">
                                <label class="form-label" for="<%= txtCardName.ClientID %>">Name on card / account</label>
                                <asp:TextBox ID="txtCardName" runat="server" CssClass="form-control" MaxLength="100" />
                                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtCardName"
                                    CssClass="iea-validator" Display="Dynamic" ErrorMessage="Cardholder name is required." />
                            </div>
                            <div class="col-md-6">
                                <label class="form-label" for="<%= txtCardNumber.ClientID %>">Card number</label>
                                <asp:TextBox ID="txtCardNumber" runat="server" CssClass="form-control"
                                    placeholder="4111 1111 1111 1111" MaxLength="19" />
                                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtCardNumber"
                                    CssClass="iea-validator" Display="Dynamic" ErrorMessage="Card number is required." />
                                <asp:RegularExpressionValidator runat="server" ControlToValidate="txtCardNumber"
                                    ValidationExpression="^[0-9 ]{13,19}$" CssClass="iea-validator" Display="Dynamic"
                                    ErrorMessage="Digits only, 13-19 characters." />
                            </div>
                            <div class="col-md-3">
                                <label class="form-label" for="<%= txtExpiry.ClientID %>">Expiry (MM/YY)</label>
                                <asp:TextBox ID="txtExpiry" runat="server" CssClass="form-control" placeholder="08/27" MaxLength="5" />
                                <asp:RegularExpressionValidator runat="server" ControlToValidate="txtExpiry"
                                    ValidationExpression="^(0[1-9]|1[0-2])\/\d{2}$" CssClass="iea-validator" Display="Dynamic"
                                    ErrorMessage="Use MM/YY." />
                            </div>
                            <div class="col-md-3">
                                <label class="form-label" for="<%= txtCvv.ClientID %>">CVV</label>
                                <asp:TextBox ID="txtCvv" runat="server" TextMode="Password" CssClass="form-control" MaxLength="4" />
                                <asp:RegularExpressionValidator runat="server" ControlToValidate="txtCvv"
                                    ValidationExpression="^\d{3,4}$" CssClass="iea-validator" Display="Dynamic"
                                    ErrorMessage="3 or 4 digits." />
                            </div>
                        </div>

                        <p class="small text-muted mt-3 mb-0">
                            <i class="bi bi-info-circle" aria-hidden="true"></i>
                            No real charge is made - this checkout simulates a payment gateway for the coursework demo.
                        </p>
                    </asp:Panel>
                </div>

                <div class="col-lg-5">
                    <div class="iea-panel">
                        <h2 class="h5 mb-3">Order summary</h2>
                        <asp:Repeater ID="rptSummary" runat="server">
                            <ItemTemplate>
                                <div class="d-flex justify-content-between small mb-2">
                                    <span><%# Server.HtmlEncode((string)Eval("Title")) %> &times; <%# Eval("Quantity") %></span>
                                    <span>Rs <%# ((decimal)Eval("LineTotal")).ToString("N0") %></span>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                        <hr />
                        <div class="d-flex justify-content-between">
                            <span class="fw-semibold">Total to pay</span>
                            <span class="h5 mb-0">Rs <asp:Literal ID="litTotal" runat="server" /></span>
                        </div>
                        <asp:Button ID="btnPay" runat="server" Text="Pay now"
                            CssClass="btn iea-btn-coral w-100 mt-4" OnClick="btnPay_Click" />
                        <asp:Label ID="lblError" runat="server" Visible="false"
                            CssClass="alert alert-danger d-block mt-3 mb-0" />
                    </div>
                </div>
            </div>
        </div>
    </section>
</asp:Content>

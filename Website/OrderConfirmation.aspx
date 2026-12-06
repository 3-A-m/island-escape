<%@ Page Title="Order confirmed" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeFile="OrderConfirmation.aspx.cs" Inherits="OrderConfirmationPage" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <section class="iea-section text-center">
        <div class="container" style="max-width:560px">
            <i class="bi bi-patch-check-fill display-3" style="color:var(--iea-lagoon)" aria-hidden="true"></i>
            <h1 class="mt-3">Bon voyage!</h1>
            <p class="lead">
                Your payment was accepted and your booking is confirmed.<br />
                Order reference: <strong>#IEA-<asp:Literal ID="litOrderId" runat="server" /></strong>
            </p>
            <div class="d-flex justify-content-center gap-2 mt-4 flex-wrap">
                <a runat="server" href="~/PurchaseHistory.aspx" class="btn iea-btn-lagoon">View purchase history</a>
                <a runat="server" href="~/Packages.aspx" class="btn btn-outline-secondary">Keep browsing</a>
            </div>
        </div>
    </section>
</asp:Content>

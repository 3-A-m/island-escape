<%@ Control Language="C#" CodeFile="PackageCard.ascx.cs" Inherits="Controls_PackageCard" %>

<%-- Reusable package card. Used inside Repeaters on Default.aspx and Packages.aspx
     (assignment requirement 11: component reuse via User Controls). --%>

<div class="card iea-card iea-filterable">
    <div class="position-relative">
        <asp:Image ID="imgPackage" runat="server" CssClass="card-img-top" AlternateText="" />
        <asp:Label ID="lblFeatured" runat="server" CssClass="iea-featured" Text="Featured" Visible="false" />
    </div>
    <div class="card-body d-flex flex-column">
        <div class="d-flex justify-content-between align-items-center mb-2">
            <span class="iea-chip"><asp:Literal ID="litCategory" runat="server" /></span>
            <small class="text-muted"><i class="bi bi-clock" aria-hidden="true"></i> <asp:Literal ID="litDuration" runat="server" /></small>
        </div>
        <h3 class="h6 mb-1"><asp:Literal ID="litTitle" runat="server" /></h3>
        <p class="small text-muted mb-1"><i class="bi bi-geo-alt" aria-hidden="true"></i> <asp:Literal ID="litLocation" runat="server" /></p>
        <p class="card-text small flex-grow-1"><asp:Literal ID="litShortDescription" runat="server" /></p>
        <div class="d-flex justify-content-between align-items-center mt-2">
            <span class="iea-price">Rs <asp:Literal ID="litPrice" runat="server" /></span>
            <asp:HyperLink ID="lnkDetails" runat="server" CssClass="btn iea-btn-lagoon btn-sm">
                View <i class="bi bi-arrow-right" aria-hidden="true"></i>
            </asp:HyperLink>
        </div>
    </div>
</div>

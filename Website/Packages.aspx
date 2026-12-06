<%@ Page Title="Packages" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeFile="Packages.aspx.cs" Inherits="PackagesPage" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <section class="iea-page-head">
        <div class="container py-4">
            <p class="iea-eyebrow mb-1">Our catalogue</p>
            <h1 class="mb-0">Packages &amp; deals</h1>
        </div>
    </section>

    <section class="iea-section pt-4">
        <div class="container">
            <div class="d-flex flex-wrap align-items-center gap-2 mb-4">
                <asp:Repeater ID="rptCatPills" runat="server" OnItemDataBound="rptCatPills_ItemDataBound">
                    <HeaderTemplate>
                        <asp:PlaceHolder runat="server" />
                    </HeaderTemplate>
                    <ItemTemplate>
                        <asp:HyperLink ID="lnkPill" runat="server" CssClass="iea-pill" />
                    </ItemTemplate>
                </asp:Repeater>
                <div class="ms-auto" style="min-width:230px">
                    <label class="visually-hidden" for="txtLiveFilter">Filter packages</label>
                    <input type="search" id="txtLiveFilter" class="form-control"
                           placeholder="Type to filter, e.g. catamaran" />
                </div>
            </div>

            <div class="row g-4">
                <asp:Repeater ID="rptPackages" runat="server">
                    <ItemTemplate>
                        <div class="col-md-6 col-lg-4 iea-filterable">
                            <uc:PackageCard runat="server"
                                PackageId='<%# Convert.ToInt32(Eval("PackageID")) %>'
                                Title='<%# Eval("Title") %>'
                                Category='<%# Eval("CategoryName") %>'
                                ShortDescription='<%# Eval("ShortDescription") %>'
                                Location='<%# Eval("Location") %>'
                                Duration='<%# Eval("DurationLabel") %>'
                                Price='<%# Convert.ToDecimal(Eval("Price")) %>'
                                ImageUrl='<%# Eval("ImageUrl") %>'
                                Featured='<%# Convert.ToBoolean(Eval("IsFeatured")) %>' />
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <p id="noFilterResults" class="text-muted mt-4 d-none">
                No packages match your filter - try another word.
            </p>
            <asp:Label ID="lblEmpty" runat="server" Visible="false" CssClass="text-muted"
                Text="No packages are available in this category yet - check back soon." />
        </div>
    </section>
</asp:Content>

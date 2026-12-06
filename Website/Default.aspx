<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeFile="Default.aspx.cs" Inherits="_Default" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <section class="iea-hero iea-hero-photo">
    <div class="container py-5">
        <div class="row">
            <div class="col-lg-7">
                <p class="iea-eyebrow mb-2">Mauritius, all in one place</p>
                <h1>Your island <em>escape</em> starts here.</h1>
                <p class="lead mt-3">
                    Hotels, Creole dining, airport transfers, guided excursions and sea
                    activities - discover, compare and book everything for your Mauritian
                    holiday from a single account.
                </p>
                <div class="d-flex gap-2 mt-4 flex-wrap">
                    <a runat="server" href="~/Packages.aspx" class="btn iea-btn-coral btn-lg px-4">Browse packages</a>
                    <a runat="server" href="~/Account/Register.aspx" class="btn btn-outline-light btn-lg px-4">Join free</a>
                </div>
            </div>
        </div>
    </div>
</section>

    <section class="iea-section">
        <div class="container">
            <p class="iea-eyebrow mb-1">Five ways to explore</p>
            <h2 class="mb-4">What would you like to do?</h2>
            <div class="row g-3">
                <asp:Repeater ID="rptCategories" runat="server">
                    <ItemTemplate>
                        <div class="col-6 col-md-4 col-lg">
                            <a href='Packages.aspx?cat=<%# Eval("CategoryID") %>' class="text-decoration-none">
                                <div class="iea-panel text-center h-100 py-4">
                                    <i class='bi <%# Eval("IconCss") %> fs-2 d-block mb-2' style="color:var(--iea-lagoon)" aria-hidden="true"></i>
                                    <span class="fw-semibold" style="color:var(--iea-ink)"><%# Eval("CategoryName") %></span>
                                </div>
                            </a>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>

    <section class="iea-section iea-bg-soft">
        <div class="container">
            <div class="d-flex justify-content-between align-items-end mb-4 flex-wrap gap-2">
                <div>
                    <p class="iea-eyebrow mb-1">Hand-picked for you</p>
                    <h2 class="mb-0">Featured escapes</h2>
                </div>
                <a runat="server" href="~/Packages.aspx" class="btn iea-btn-lagoon">See all packages</a>
            </div>
            <div class="row g-4">
                <asp:Repeater ID="rptFeatured" runat="server">
                    <ItemTemplate>
                        <div class="col-md-6 col-lg-3">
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
        </div>
    </section>

    <section class="iea-section">
        <div class="container">
            <div class="row g-4 text-center">
                <div class="col-md-4">
                    <i class="bi bi-shield-check fs-1" style="color:var(--iea-lagoon)" aria-hidden="true"></i>
                    <h3 class="h5 mt-2">Secure accounts</h3>
                    <p class="small text-muted mb-0">Hashed passwords, protected checkout and a private purchase history for every member.</p>
                </div>
                <div class="col-md-4">
                    <i class="bi bi-phone fs-1" style="color:var(--iea-lagoon)" aria-hidden="true"></i>
                    <h3 class="h5 mt-2">Any device</h3>
                    <p class="small text-muted mb-0">Fully responsive - plan your escape from a desktop, tablet or phone.</p>
                </div>
                <div class="col-md-4">
                    <i class="bi bi-file-earmark-pdf fs-1" style="color:var(--iea-lagoon)" aria-hidden="true"></i>
                    <h3 class="h5 mt-2">PDF receipts</h3>
                    <p class="small text-muted mb-0">Download your last three months of bookings as a tidy PDF at any time.</p>
                </div>
            </div>
        </div>
    </section>

</asp:Content>

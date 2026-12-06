<%@ Page Title="Package details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeFile="PackageDetails.aspx.cs" Inherits="PackageDetailsPage" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <section class="iea-section">
        <div class="container">

            <%-- Requirement: data-bound display control. FormView shows one package record. --%>
            <asp:FormView ID="fvPackage" runat="server" RenderOuterTable="false">
                <ItemTemplate>
                    <div class="row g-5">
                        <div class="col-lg-6">
                            <img src='<%# ResolveUrl(string.IsNullOrEmpty(Eval("ImageUrl") as string) ? "~/Assets/img/hero.svg" : (string)Eval("ImageUrl")) %>'
                                 class="img-fluid rounded-4 iea-detail-img" alt='<%# Server.HtmlEncode((string)Eval("Title")) %>' />
                        </div>
                        <div class="col-lg-6">
                            <span class="iea-chip"><%# Server.HtmlEncode((string)Eval("CategoryName")) %></span>
                            <h1 class="mt-2"><%# Server.HtmlEncode((string)Eval("Title")) %></h1>
                            <p class="text-muted">
                                <i class="bi bi-geo-alt" aria-hidden="true"></i> <%# Server.HtmlEncode(Eval("Location") as string ?? "") %>
                                &nbsp;&middot;&nbsp;
                                <i class="bi bi-clock" aria-hidden="true"></i> <%# Server.HtmlEncode(Eval("DurationLabel") as string ?? "") %>
                            </p>
                            <p class="iea-price-lg mb-4">Rs <%# ((decimal)Eval("Price")).ToString("N0") %> <span class="text-muted fs-6">per booking</span></p>
                            <p><%# Server.HtmlEncode(Eval("FullDescription") as string ?? (string)Eval("ShortDescription")) %></p>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:FormView>

            <asp:Panel ID="pnlBook" runat="server" CssClass="iea-panel mt-5" DefaultButton="btnAddToCart">
                <h2 class="h4 mb-3">Book this escape</h2>
                <div class="row g-3 align-items-end">
                    <div class="col-sm-4 col-lg-3">
                        <label class="form-label" for="<%= txtTravelDate.ClientID %>">Travel date</label>
                        <asp:TextBox ID="txtTravelDate" runat="server" TextMode="Date" CssClass="form-control" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtTravelDate"
                            CssClass="iea-validator" Display="Dynamic" ErrorMessage="Choose a travel date." />
                    </div>
                    <div class="col-sm-4 col-lg-3">
                        <label class="form-label" for="<%= txtQty.ClientID %>">Guests / units</label>
                        <div class="input-group iea-qty-group">
                            <button type="button" class="btn btn-outline-secondary iea-qty-minus" aria-label="Decrease quantity">-</button>
                            <asp:TextBox ID="txtQty" runat="server" Text="1" CssClass="form-control text-center" />
                            <button type="button" class="btn btn-outline-secondary iea-qty-plus" aria-label="Increase quantity">+</button>
                        </div>
                        <asp:RangeValidator runat="server" ControlToValidate="txtQty" Type="Integer"
                            MinimumValue="1" MaximumValue="20" CssClass="iea-validator" Display="Dynamic"
                            ErrorMessage="Quantity must be between 1 and 20." />
                    </div>
                    <div class="col-sm-4 col-lg-3">
                        <asp:Button ID="btnAddToCart" runat="server" Text="Add to cart"
                            CssClass="btn iea-btn-coral w-100" OnClick="btnAddToCart_Click" />
                    </div>
                </div>
                <asp:Label ID="lblMsg" runat="server" Visible="false" CssClass="alert alert-success iea-autohide d-inline-block mt-3 mb-0" />
            </asp:Panel>

        </div>
    </section>
</asp:Content>

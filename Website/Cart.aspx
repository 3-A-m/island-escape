<%@ Page Title="My cart" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeFile="Cart.aspx.cs" Inherits="CartPage" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <section class="iea-page-head">
        <div class="container py-4">
            <p class="iea-eyebrow mb-1">Almost there</p>
            <h1 class="mb-0">My cart</h1>
        </div>
    </section>

    <section class="iea-section pt-4">
        <div class="container">
            <asp:Label ID="lblMsg" runat="server" Visible="false"
                CssClass="alert alert-success iea-autohide d-block" />

            <%-- Requirement: data-bound GridView with per-row commands and CRUD to SQL Server. --%>
            <asp:GridView ID="gvCart" runat="server" AutoGenerateColumns="false" CssClass="table iea-grid align-middle"
                DataKeyNames="CartItemID" GridLines="None"
                OnRowCommand="gvCart_RowCommand" OnRowDataBound="gvCart_RowDataBound">
                <Columns>
                    <asp:BoundField DataField="Title" HeaderText="Package" />
                    <asp:BoundField DataField="CategoryName" HeaderText="Category" />
                    <asp:BoundField DataField="TravelDate" HeaderText="Travel date" DataFormatString="{0:dd MMM yyyy}" />
                    <asp:BoundField DataField="Price" HeaderText="Unit price (Rs)" DataFormatString="{0:N0}"
                        ItemStyle-CssClass="text-end" HeaderStyle-CssClass="text-end" />
                    <asp:TemplateField HeaderText="Qty" ItemStyle-Width="140px">
                        <ItemTemplate>
                            <div class="input-group input-group-sm iea-qty-group">
                                <button type="button" class="btn btn-outline-secondary iea-qty-minus" aria-label="Decrease">-</button>
                                <asp:TextBox ID="txtQty" runat="server" Text='<%# Eval("Quantity") %>' CssClass="form-control text-center" />
                                <button type="button" class="btn btn-outline-secondary iea-qty-plus" aria-label="Increase">+</button>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="LineTotal" HeaderText="Line total (Rs)" DataFormatString="{0:N0}"
                        ItemStyle-CssClass="text-end fw-semibold" HeaderStyle-CssClass="text-end" />
                    <asp:TemplateField>
                        <ItemTemplate>
                            <asp:LinkButton runat="server" CommandName="RemoveLine"
                                CommandArgument='<%# Eval("CartItemID") %>'
                                CssClass="btn btn-sm btn-outline-danger iea-confirm"
                                data-confirm="Remove this package from your cart?"
                                ToolTip="Remove"><i class="bi bi-trash" aria-hidden="true"></i> Remove</asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="text-center py-5">
                        <i class="bi bi-cart-x fs-1 d-block mb-2" style="color:var(--iea-lagoon)" aria-hidden="true"></i>
                        <p class="mb-3">Your cart is empty - the lagoon is waiting!</p>
                        <a href="Packages.aspx" class="btn iea-btn-coral">Browse packages</a>
                    </div>
                </EmptyDataTemplate>
            </asp:GridView>

            <asp:Panel ID="pnlSummary" runat="server" CssClass="d-flex flex-wrap justify-content-end align-items-center gap-3 mt-4">
                <p class="h4 mb-0">Total: Rs <asp:Literal ID="litTotal" runat="server" /></p>
                <asp:Button ID="btnUpdate" runat="server" Text="Update quantities"
                    CssClass="btn btn-outline-secondary" OnClick="btnUpdate_Click" />
                <asp:Button ID="btnCheckout" runat="server" Text="Proceed to checkout"
                    CssClass="btn iea-btn-coral px-4" OnClick="btnCheckout_Click" />
            </asp:Panel>
        </div>
    </section>
</asp:Content>

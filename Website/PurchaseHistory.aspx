<%@ Page Title="Purchase history" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeFile="PurchaseHistory.aspx.cs" Inherits="PurchaseHistoryPage" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <section class="iea-page-head">
        <div class="container py-4 d-flex flex-wrap justify-content-between align-items-end gap-3">
            <div>
                <p class="iea-eyebrow mb-1">Last three months</p>
                <h1 class="mb-0">Purchase history</h1>
            </div>
            <asp:Button ID="btnPdf" runat="server" Text="Download as PDF"
                CssClass="btn iea-btn-coral" OnClick="btnPdf_Click" />
        </div>
    </section>

    <section class="iea-section pt-4">
        <div class="container">
            <asp:GridView ID="gvHistory" runat="server" AutoGenerateColumns="false"
                CssClass="table iea-grid align-middle" GridLines="None">
                <Columns>
                    <asp:TemplateField HeaderText="Order">
                        <ItemTemplate>#IEA-<%# Eval("OrderID") %></ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="OrderDate" HeaderText="Purchased on" DataFormatString="{0:dd MMM yyyy, HH:mm}" />
                    <asp:BoundField DataField="PackageTitle" HeaderText="Package" />
                    <asp:BoundField DataField="CategoryName" HeaderText="Category" />
                    <asp:BoundField DataField="TravelDate" HeaderText="Travel date" DataFormatString="{0:dd MMM yyyy}" NullDisplayText="-" />
                    <asp:BoundField DataField="Quantity" HeaderText="Qty" ItemStyle-CssClass="text-center" HeaderStyle-CssClass="text-center" />
                    <asp:BoundField DataField="UnitPrice" HeaderText="Unit (Rs)" DataFormatString="{0:N0}" ItemStyle-CssClass="text-end" HeaderStyle-CssClass="text-end" />
                    <asp:BoundField DataField="LineTotal" HeaderText="Total (Rs)" DataFormatString="{0:N0}" ItemStyle-CssClass="text-end fw-semibold" HeaderStyle-CssClass="text-end" />
                </Columns>
                <EmptyDataTemplate>
                    <div class="text-center py-5">
                        <i class="bi bi-receipt fs-1 d-block mb-2" style="color:var(--iea-lagoon)" aria-hidden="true"></i>
                        <p class="mb-3">No purchases in the last three months.</p>
                        <a href="Packages.aspx" class="btn iea-btn-coral">Find your first escape</a>
                    </div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </section>
</asp:Content>

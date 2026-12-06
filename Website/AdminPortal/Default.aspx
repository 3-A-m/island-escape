<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/AdminPortal/Admin.Master" AutoEventWireup="true"
    CodeFile="Default.aspx.cs" Inherits="AdminPortal_Default" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid px-4">
        <h1 class="h3 mb-4">Dashboard</h1>

        <div class="row g-3 mb-4">
            <div class="col-sm-6 col-xl-3">
                <div class="iea-panel">
                    <p class="text-muted small mb-1"><i class="bi bi-box-seam" aria-hidden="true"></i> Active packages</p>
                    <p class="iea-stat mb-0"><asp:Literal ID="litPackages" runat="server" /></p>
                </div>
            </div>
            <div class="col-sm-6 col-xl-3">
                <div class="iea-panel">
                    <p class="text-muted small mb-1"><i class="bi bi-bag-check" aria-hidden="true"></i> Orders (30 days)</p>
                    <p class="iea-stat mb-0"><asp:Literal ID="litOrders" runat="server" /></p>
                </div>
            </div>
            <div class="col-sm-6 col-xl-3">
                <div class="iea-panel">
                    <p class="text-muted small mb-1"><i class="bi bi-chat-left-text" aria-hidden="true"></i> Open queries</p>
                    <p class="iea-stat mb-0"><asp:Literal ID="litQueries" runat="server" /></p>
                </div>
            </div>
            <div class="col-sm-6 col-xl-3">
                <div class="iea-panel">
                    <p class="text-muted small mb-1"><i class="bi bi-people" aria-hidden="true"></i> Registered customers</p>
                    <p class="iea-stat mb-0"><asp:Literal ID="litCustomers" runat="server" /></p>
                </div>
            </div>
        </div>

        <div class="d-flex justify-content-between align-items-center mb-3">
            <h2 class="h5 mb-0">Latest orders</h2>
            <a runat="server" href="~/AdminPortal/ManageOrders.aspx" class="small" style="text-decoration: none;">See all orders &rarr;</a>
        </div>
        <asp:GridView ID="gvRecent" runat="server" AutoGenerateColumns="false"
            CssClass="table iea-grid align-middle" GridLines="None">
            <Columns>
                <asp:TemplateField HeaderText="Order"><ItemTemplate>#IEA-<%# Eval("OrderID") %></ItemTemplate></asp:TemplateField>
                <asp:BoundField DataField="UserName" HeaderText="Customer" />
                <asp:BoundField DataField="OrderDate" HeaderText="Placed on" DataFormatString="{0:dd MMM yyyy, HH:mm}" />
                <asp:BoundField DataField="TotalAmount" HeaderText="Total (Rs)" DataFormatString="{0:N0}"
                    ItemStyle-CssClass="text-end" HeaderStyle-CssClass="text-end" />
                <asp:BoundField DataField="Status" HeaderText="Status" />
                <asp:TemplateField ItemStyle-CssClass="text-end">
                    <ItemTemplate>
                        <asp:HyperLink runat="server" CssClass="btn btn-sm btn-outline-secondary"
                            NavigateUrl='<%# "OrderDetails.aspx?id=" + Eval("OrderID") %>'>View</asp:HyperLink>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <EmptyDataTemplate><p class="text-muted mb-0">No orders yet.</p></EmptyDataTemplate>
        </asp:GridView>
    </div>
</asp:Content>

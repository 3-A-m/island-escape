<%@ Page Title="Order details" Language="C#" MasterPageFile="~/AdminPortal/Admin.Master" AutoEventWireup="true"
    CodeFile="OrderDetails.aspx.cs" Inherits="AdminPortal_OrderDetails" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid px-4">
        <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 gap-2">
            <h1 class="h3 mb-0">Order #IEA-<asp:Literal ID="litOrderId" runat="server" /></h1>
            <a class="btn btn-outline-secondary" runat="server" href="~/AdminPortal/ManageOrders.aspx">&larr; Back to orders</a>
        </div>

        <asp:Panel ID="pnlNotFound" runat="server" Visible="false" CssClass="alert alert-danger">
            Order not found.
        </asp:Panel>

        <asp:Panel ID="pnlOrder" runat="server">
            <div class="row g-4 mb-4">
                <div class="col-md-3">
                    <div class="iea-panel h-100">
                        <p class="text-muted small mb-1">Customer</p>
                        <p class="mb-0 fw-semibold"><asp:Literal ID="litCustomer" runat="server" /></p>
                        <p class="small text-muted mb-0"><asp:Literal ID="litEmail" runat="server" /></p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="iea-panel h-100">
                        <p class="text-muted small mb-1">Placed on</p>
                        <p class="mb-0 fw-semibold"><asp:Literal ID="litDate" runat="server" /></p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="iea-panel h-100">
                        <p class="text-muted small mb-1">Status</p>
                        <p class="mb-0 fw-semibold"><asp:Literal ID="litStatus" runat="server" /></p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="iea-panel h-100">
                        <p class="text-muted small mb-1">Total paid</p>
                        <p class="mb-0 fw-semibold">Rs <asp:Literal ID="litTotal" runat="server" /></p>
                    </div>
                </div>
            </div>

            <h2 class="h5 mb-3">Booked packages</h2>
            <asp:GridView ID="gvLines" runat="server" AutoGenerateColumns="false"
                CssClass="table iea-grid align-middle" GridLines="None">
                <Columns>
                    <asp:BoundField DataField="PackageTitle" HeaderText="Package" />
                    <asp:BoundField DataField="TravelDate" HeaderText="Travel date" DataFormatString="{0:dd MMM yyyy}" NullDisplayText="-" />
                    <asp:BoundField DataField="Quantity" HeaderText="Qty" ItemStyle-CssClass="text-center" HeaderStyle-CssClass="text-center" />
                    <asp:BoundField DataField="UnitPrice" HeaderText="Unit (Rs)" DataFormatString="{0:N0}" ItemStyle-CssClass="text-end" HeaderStyle-CssClass="text-end" />
                    <asp:BoundField DataField="LineTotal" HeaderText="Total (Rs)" DataFormatString="{0:N0}" ItemStyle-CssClass="text-end fw-semibold" HeaderStyle-CssClass="text-end" />
                </Columns>
            </asp:GridView>

            <h2 class="h5 mb-3 mt-4">Payment</h2>
            <asp:GridView ID="gvPayment" runat="server" AutoGenerateColumns="false"
                CssClass="table iea-grid align-middle" GridLines="None">
                <Columns>
                    <asp:BoundField DataField="PaymentMethod" HeaderText="Method" />
                    <asp:BoundField DataField="TransactionRef" HeaderText="Reference" />
                    <asp:BoundField DataField="PaidOn" HeaderText="Paid on" DataFormatString="{0:dd MMM yyyy, HH:mm}" />
                    <asp:BoundField DataField="Amount" HeaderText="Amount (Rs)" DataFormatString="{0:N0}" ItemStyle-CssClass="text-end" HeaderStyle-CssClass="text-end" />
                </Columns>
            </asp:GridView>
        </asp:Panel>
    </div>
</asp:Content>

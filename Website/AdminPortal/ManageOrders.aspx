<%@ Page Title="Orders" Language="C#" MasterPageFile="~/AdminPortal/Admin.Master" AutoEventWireup="true"
    CodeFile="ManageOrders.aspx.cs" Inherits="AdminPortal_ManageOrders" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid px-4">
        <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 gap-2">
            <h1 class="h3 mb-0">Orders</h1>
            <div class="d-flex align-items-center gap-2">
                <label class="form-label mb-0" for="<%= ddlFilter.ClientID %>">Show:</label>
                <asp:DropDownList ID="ddlFilter" runat="server" CssClass="form-select" AutoPostBack="true"
                    OnSelectedIndexChanged="ddlFilter_Changed">
                    <asp:ListItem Value="">All</asp:ListItem>
                    <asp:ListItem>Paid</asp:ListItem>
                    <asp:ListItem>Pending</asp:ListItem>
                    <asp:ListItem>Cancelled</asp:ListItem>
                </asp:DropDownList>
            </div>
        </div>

        <%-- Requirement: sortable, data-bound GridView. Click a column header to sort. --%>
        <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="false"
            CssClass="table iea-grid align-middle" GridLines="None"
            AllowSorting="true" OnSorting="gvOrders_Sorting" DataKeyNames="OrderID">
            <Columns>
                <asp:TemplateField HeaderText="Order" SortExpression="OrderID">
                    <ItemTemplate>#IEA-<%# Eval("OrderID") %></ItemTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="UserName" HeaderText="Customer" SortExpression="UserName" />
                <asp:BoundField DataField="OrderDate" HeaderText="Placed on" DataFormatString="{0:dd MMM yyyy, HH:mm}" SortExpression="OrderDate" />
                <asp:BoundField DataField="TotalAmount" HeaderText="Total (Rs)" DataFormatString="{0:N0}" SortExpression="TotalAmount"
                    ItemStyle-CssClass="text-end" HeaderStyle-CssClass="text-end" />
                <asp:BoundField DataField="Status" HeaderText="Status" SortExpression="Status" />
                <asp:TemplateField ItemStyle-CssClass="text-end">
                    <ItemTemplate>
                        <asp:HyperLink runat="server" CssClass="btn btn-sm iea-btn-lagoon"
                            NavigateUrl='<%# "OrderDetails.aspx?id=" + Eval("OrderID") %>'>View details</asp:HyperLink>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <EmptyDataTemplate><p class="text-muted mb-0">No orders match this filter.</p></EmptyDataTemplate>
        </asp:GridView>
    </div>
</asp:Content>

<%@ Page Title="Customer queries" Language="C#" MasterPageFile="~/AdminPortal/Admin.Master" AutoEventWireup="true"
    CodeFile="ManageQueries.aspx.cs" Inherits="AdminPortal_ManageQueries" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid px-4">
        <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 gap-2">
            <h1 class="h3 mb-0">Customer queries</h1>
            <div class="d-flex align-items-center gap-2">
                <label class="form-label mb-0" for="<%= ddlFilter.ClientID %>">Show:</label>
                <asp:DropDownList ID="ddlFilter" runat="server" CssClass="form-select" AutoPostBack="true"
                    OnSelectedIndexChanged="ddlFilter_Changed">
                    <asp:ListItem Value="">All</asp:ListItem>
                    <asp:ListItem Value="Open" Selected="True">Open</asp:ListItem>
                    <asp:ListItem Value="InProgress">In progress</asp:ListItem>
                    <asp:ListItem Value="Resolved">Resolved</asp:ListItem>
                </asp:DropDownList>
            </div>
        </div>

        <asp:Label ID="lblMsg" runat="server" Visible="false"
            CssClass="alert alert-success iea-autohide d-block" />

        <asp:Repeater ID="rptQueries" runat="server" OnItemCommand="rptQueries_ItemCommand">
            <ItemTemplate>
                <div class="iea-panel mb-3">
                    <div class="d-flex flex-wrap justify-content-between gap-2 mb-2">
                        <div>
                            <strong><%# Server.HtmlEncode((string)Eval("Subject")) %></strong>
                            <span class='<%# StatusBadge((string)Eval("Status")) %>'><%# Eval("Status") %></span>
                            <div class="small text-muted">
                                From <%# Server.HtmlEncode((string)Eval("Name")) %>
                                &lt;<%# Server.HtmlEncode((string)Eval("Email")) %>&gt;
                                on <%# ((DateTime)Eval("SubmittedOn")).ToString("dd MMM yyyy, HH:mm") %>
                                <%# Eval("UserId") == DBNull.Value ? " (visitor)" : " (registered customer)" %>
                            </div>
                        </div>
                    </div>
                    <p class="mb-3"><%# Server.HtmlEncode((string)Eval("Message")) %></p>

                    <asp:Panel runat="server" Visible='<%# Eval("AdminReply") != DBNull.Value %>' CssClass="iea-reply-block mb-3">
                        <p class="small text-muted mb-1">Reply sent <%# Eval("RepliedOn") == DBNull.Value ? "" : ((DateTime)Eval("RepliedOn")).ToString("dd MMM yyyy, HH:mm") %>:</p>
                        <p class="mb-0"><%# Server.HtmlEncode(Eval("AdminReply") as string ?? "") %></p>
                    </asp:Panel>

                    <div class="row g-2 align-items-end">
                        <div class="col-md-7">
                            <label class="form-label small">Reply</label>
                            <asp:TextBox ID="txtReply" runat="server" TextMode="MultiLine" Rows="2"
                                CssClass="form-control" Text='<%# Eval("AdminReply") %>' />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small">Set status</label>
                            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select">
                                <asp:ListItem>Open</asp:ListItem>
                                <asp:ListItem Value="InProgress">In progress</asp:ListItem>
                                <asp:ListItem>Resolved</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="col-md-2">
                            <asp:Button runat="server" Text="Save" CommandName="SaveReply"
                                CommandArgument='<%# Eval("QueryID") %>' CssClass="btn iea-btn-lagoon w-100" />
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>

        <asp:Label ID="lblEmpty" runat="server" Visible="false" CssClass="text-muted"
            Text="No queries match this filter." />
    </div>
</asp:Content>

<%@ Page Title="My profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeFile="Profile.aspx.cs" Inherits="Account_Profile" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <section class="iea-page-head">
        <div class="container py-4">
            <p class="iea-eyebrow mb-1">Your account</p>
            <h1 class="mb-0">My profile</h1>
        </div>
    </section>

    <section class="iea-section pt-4">
        <div class="container" style="max-width:820px">

            <asp:Label ID="lblSaved" runat="server" Visible="false"
                CssClass="alert alert-success iea-autohide d-block" Text="Profile updated." />

            <%-- Requirement: data-bound FormView with Item + Edit templates and full update cycle. --%>
            <div class="iea-panel mb-4">
                <h2 class="h5 mb-3">Personal details</h2>
                <asp:FormView ID="fvProfile" runat="server" RenderOuterTable="false" DataKeyNames="UserId"
                    OnModeChanging="fvProfile_ModeChanging" OnItemUpdating="fvProfile_ItemUpdating">
                    <ItemTemplate>
                        <dl class="row mb-0">
                            <dt class="col-sm-3">Full name</dt><dd class="col-sm-9"><%# Server.HtmlEncode((string)Eval("FullName")) %></dd>
                            <dt class="col-sm-3">Phone</dt><dd class="col-sm-9"><%# Server.HtmlEncode(Eval("Phone") as string ?? "-") %></dd>
                            <dt class="col-sm-3">Address</dt><dd class="col-sm-9"><%# Server.HtmlEncode(Eval("Address") as string ?? "-") %></dd>
                            <dt class="col-sm-3">City</dt><dd class="col-sm-9"><%# Server.HtmlEncode(Eval("City") as string ?? "-") %></dd>
                            <dt class="col-sm-3">Country</dt><dd class="col-sm-9"><%# Server.HtmlEncode((string)Eval("Country")) %></dd>
                            <dt class="col-sm-3">Date of birth</dt>
                            <dd class="col-sm-9"><%# Eval("DateOfBirth") == DBNull.Value ? "-" : ((DateTime)Eval("DateOfBirth")).ToString("dd MMM yyyy") %></dd>
                        </dl>
                        <asp:Button runat="server" CommandName="Edit" Text="Edit details" CssClass="btn iea-btn-lagoon mt-3" />
                    </ItemTemplate>
                    <EditItemTemplate>
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">Full name</label>
                                <asp:TextBox ID="txtFullName" runat="server" Text='<%# Bind("FullName") %>' CssClass="form-control" MaxLength="100" />
                                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtFullName"
                                    CssClass="iea-validator" Display="Dynamic" ErrorMessage="Name is required." ValidationGroup="prof" />
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Phone</label>
                                <asp:TextBox ID="txtPhone" runat="server" Text='<%# Bind("Phone") %>' CssClass="form-control" MaxLength="20" />
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Address</label>
                                <asp:TextBox ID="txtAddress" runat="server" Text='<%# Bind("Address") %>' CssClass="form-control" MaxLength="200" />
                            </div>
                            <div class="col-md-3">
                                <label class="form-label">City</label>
                                <asp:TextBox ID="txtCity" runat="server" Text='<%# Bind("City") %>' CssClass="form-control" MaxLength="60" />
                            </div>
                            <div class="col-md-3">
                                <label class="form-label">Country</label>
                                <asp:TextBox ID="txtCountry" runat="server" Text='<%# Bind("Country") %>' CssClass="form-control" MaxLength="60" />
                            </div>
                        </div>
                        <div class="mt-3 d-flex gap-2">
                            <asp:Button runat="server" CommandName="Update" Text="Save changes" CssClass="btn iea-btn-coral" ValidationGroup="prof" />
                            <asp:Button runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-outline-secondary" CausesValidation="false" />
                        </div>
                    </EditItemTemplate>
                </asp:FormView>
            </div>

            <div class="iea-panel">
                <h2 class="h5 mb-3">Change password</h2>
                <asp:Panel runat="server" DefaultButton="btnChangePwd">
                <div class="row g-3">
                    <div class="col-md-4">
                        <label class="form-label" for="<%= txtOldPwd.ClientID %>">Current password</label>
                        <asp:TextBox ID="txtOldPwd" runat="server" TextMode="Password" CssClass="form-control" />
                    </div>
                    <div class="col-md-4">
                        <label class="form-label" for="<%= txtNewPwd.ClientID %>">New password</label>
                        <asp:TextBox ID="txtNewPwd" runat="server" TextMode="Password" CssClass="form-control" />
                    </div>
                    <div class="col-md-4">
                        <label class="form-label" for="<%= txtNewPwd2.ClientID %>">Confirm new password</label>
                        <asp:TextBox ID="txtNewPwd2" runat="server" TextMode="Password" CssClass="form-control" />
                        <asp:CompareValidator runat="server" ControlToValidate="txtNewPwd2" ControlToCompare="txtNewPwd"
                            CssClass="iea-validator" Display="Dynamic" ErrorMessage="New passwords do not match." ValidationGroup="pwd" />
                    </div>
                    <div class="col-12">
                        <asp:Button ID="btnChangePwd" runat="server" Text="Update password"
                            CssClass="btn iea-btn-lagoon" OnClick="btnChangePwd_Click" ValidationGroup="pwd" />
                    </div>
                </div>
                </asp:Panel>
                <asp:Label ID="lblPwdMsg" runat="server" Visible="false" CssClass="d-block mt-3 mb-0" />
            </div>

        </div>
    </section>
</asp:Content>

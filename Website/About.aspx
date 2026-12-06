<%@ Page Title="About" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeFile="About.aspx.cs" Inherits="AboutPage" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">
    <section class="iea-page-head">
        <div class="container py-4">
            <p class="iea-eyebrow mb-1">Who we are</p>
            <h1 class="mb-0">About Island Escape Adventures</h1>
        </div>
    </section>

    <section class="iea-section pt-4">
        <div class="container" style="max-width:820px">
            <p class="lead">
                Island Escape Adventures is a Mauritian travel company bringing the whole
                island under one roof: hotel stays, dining experiences, airport transfers,
                guided excursions and sea activities.
            </p>
            <p>
                Instead of juggling brochures and phone calls, our customers create a free
                account, browse live packages, add them to a cart and pay online in a few
                clicks. Every booking is stored safely, and members can download their last
                three months of purchases as a PDF whenever they need a record.
            </p>
            <div class="row g-4 mt-2 text-center">
                <div class="col-md-4">
                    <p class="iea-stat mb-0">16+</p>
                    <p class="text-muted small">curated packages</p>
                </div>
                <div class="col-md-4">
                    <p class="iea-stat mb-0">5</p>
                    <p class="text-muted small">activity categories</p>
                </div>
                <div class="col-md-4">
                    <p class="iea-stat mb-0">1</p>
                    <p class="text-muted small">island paradise</p>
                </div>
            </div>
        </div>
    </section>
</asp:Content>

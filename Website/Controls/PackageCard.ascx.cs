using System;
using System.Web.UI;

/// <summary>
/// Code-behind for the reusable package card user control.
/// Pages set the public properties (usually with Eval(...) inside a Repeater)
/// and PreRender pushes the values into the child controls.
/// </summary>
public partial class Controls_PackageCard : UserControl
{
    public int PackageId { get; set; }
    public string Title { get; set; }
    public string Category { get; set; }
    public string ShortDescription { get; set; }
    public string Location { get; set; }
    public string Duration { get; set; }
    public decimal Price { get; set; }
    public string ImageUrl { get; set; }
    public bool Featured { get; set; }

    protected void Page_PreRender(object sender, EventArgs e)
    {
        litTitle.Text = Server.HtmlEncode(Title ?? "");
        litCategory.Text = Server.HtmlEncode(Category ?? "");
        litShortDescription.Text = Server.HtmlEncode(ShortDescription ?? "");
        litLocation.Text = Server.HtmlEncode(Location ?? "");
        litDuration.Text = Server.HtmlEncode(Duration ?? "");
        litPrice.Text = Price.ToString("N0");

        imgPackage.ImageUrl = string.IsNullOrEmpty(ImageUrl) ? "~/Assets/img/hero.svg" : ImageUrl;
        imgPackage.AlternateText = Title;

        lblFeatured.Visible = Featured;
        lnkDetails.NavigateUrl = "~/PackageDetails.aspx?id=" + PackageId;
    }
}

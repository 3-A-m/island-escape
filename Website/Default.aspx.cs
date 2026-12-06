using System;
using System.Web.UI;

public partial class _Default : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (IsPostBack) return;

        rptCategories.DataSource = DataHelper.GetTable(
            "SELECT CategoryID, CategoryName, IconCss FROM Categories ORDER BY DisplayOrder");
        rptCategories.DataBind();

        rptFeatured.DataSource = DataHelper.GetTable(@"
            SELECT TOP 4 p.PackageID, p.Title, p.ShortDescription, p.Location,
                   p.DurationLabel, p.Price, p.ImageUrl, p.IsFeatured, c.CategoryName
            FROM   Packages p INNER JOIN Categories c ON c.CategoryID = p.CategoryID
            WHERE  p.IsActive = 1 AND p.IsFeatured = 1
            ORDER  BY p.CreatedOn DESC");
        rptFeatured.DataBind();
    }
}

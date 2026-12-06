using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class PackagesPage : Page
{
    private int? CategoryFilter
    {
        get
        {
            int id;
            if (int.TryParse(Request.QueryString["cat"], out id)) return id;
            return null;
        }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (IsPostBack) return;

        rptCatPills.DataSource = DataHelper.GetTable(
            "SELECT CategoryID, CategoryName FROM Categories ORDER BY DisplayOrder");
        rptCatPills.DataBind();

        DataTable packages;
        if (CategoryFilter.HasValue)
            packages = DataHelper.GetTable(@"
                SELECT p.PackageID, p.Title, p.ShortDescription, p.Location, p.DurationLabel,
                       p.Price, p.ImageUrl, p.IsFeatured, c.CategoryName
                FROM   Packages p INNER JOIN Categories c ON c.CategoryID = p.CategoryID
                WHERE  p.IsActive = 1 AND p.CategoryID = @Cat
                ORDER  BY p.Title",
                DataHelper.P("@Cat", CategoryFilter.Value));
        else
            packages = DataHelper.GetTable(@"
                SELECT p.PackageID, p.Title, p.ShortDescription, p.Location, p.DurationLabel,
                       p.Price, p.ImageUrl, p.IsFeatured, c.CategoryName
                FROM   Packages p INNER JOIN Categories c ON c.CategoryID = p.CategoryID
                WHERE  p.IsActive = 1
                ORDER  BY c.DisplayOrder, p.Title");

        rptPackages.DataSource = packages;
        rptPackages.DataBind();
        lblEmpty.Visible = packages.Rows.Count == 0;
    }

    protected void rptCatPills_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType != ListItemType.Item && e.Item.ItemType != ListItemType.AlternatingItem)
            return;

        var row = (DataRowView)e.Item.DataItem;
        var lnk = (HyperLink)e.Item.FindControl("lnkPill");
        int id = Convert.ToInt32(row["CategoryID"]);

        lnk.Text = Server.HtmlEncode(row["CategoryName"].ToString());
        lnk.NavigateUrl = "~/Packages.aspx?cat=" + id;
        if (CategoryFilter == id) lnk.CssClass = "iea-pill iea-pill-active";

        if (e.Item.ItemIndex == 0)
        {
            // Prepend an "All" pill by injecting it before the first item.
            var all = new HyperLink
            {
                Text = "All",
                NavigateUrl = "~/Packages.aspx",
                CssClass = CategoryFilter.HasValue ? "iea-pill" : "iea-pill iea-pill-active"
            };
            e.Item.Controls.AddAt(0, all);
        }
    }
}

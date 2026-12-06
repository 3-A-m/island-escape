using System;
using System.Data;
using System.Web.Security;
using System.Web.UI;

public partial class PackageDetailsPage : Page
{
    private int PackageId
    {
        get { int id; int.TryParse(Request.QueryString["id"], out id); return id; }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (PackageId == 0) { Response.Redirect("~/Packages.aspx"); return; }
        if (!IsPostBack) BindPackage();
    }

    private void BindPackage()
    {
        DataTable dt = DataHelper.GetTable(@"
            SELECT p.*, c.CategoryName
            FROM   Packages p INNER JOIN Categories c ON c.CategoryID = p.CategoryID
            WHERE  p.PackageID = @Id AND p.IsActive = 1",
            DataHelper.P("@Id", PackageId));

        if (dt.Rows.Count == 0) { Response.Redirect("~/Packages.aspx"); return; }

        Page.Title = dt.Rows[0]["Title"] + " | Island Escape Adventures";
        fvPackage.DataSource = dt;
        fvPackage.DataBind();
    }

    protected void btnAddToCart_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        // Visitors can browse; the cart needs an account.
        if (!Request.IsAuthenticated)
        {
            FormsAuthentication.RedirectToLoginPage();
            return;
        }

        var user = Membership.GetUser();
        if (user == null) { FormsAuthentication.RedirectToLoginPage(); return; }
        Guid userId = (Guid)user.ProviderUserKey;

        int qty = int.Parse(txtQty.Text.Trim());
        DateTime travelDate = DateTime.Parse(txtTravelDate.Text.Trim());

        // Upsert: one cart line per user + package (UQ constraint in the DB).
        DataHelper.Execute(@"
            IF EXISTS (SELECT 1 FROM CartItems WHERE UserId = @U AND PackageID = @P)
                UPDATE CartItems
                SET    Quantity = CASE WHEN Quantity + @Q > 20 THEN 20 ELSE Quantity + @Q END,
                       TravelDate = @D
                WHERE  UserId = @U AND PackageID = @P
            ELSE
                INSERT INTO CartItems (UserId, PackageID, Quantity, TravelDate)
                VALUES (@U, @P, @Q, @D)",
            DataHelper.P("@U", userId), DataHelper.P("@P", PackageId),
            DataHelper.P("@Q", qty), DataHelper.P("@D", travelDate));

        lblMsg.Text = "Added to your cart. <a href='" + ResolveUrl("~/Cart.aspx") + "'>View cart</a>.";
        lblMsg.Visible = true;
    }
}

using System;
using System.Web.Security;
using System.Web.UI.WebControls;

/// <summary>
/// Code-behind for the public master page.
/// Its only job is to show how many items the signed-in customer has in the cart.
/// </summary>
public partial class SiteMaster : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Request.IsAuthenticated) return;

        MembershipUser user = Membership.GetUser();
        if (user == null) return;

        object count = DataHelper.Scalar(
            "SELECT ISNULL(SUM(Quantity), 0) FROM CartItems WHERE UserId = @UserId",
            DataHelper.P("@UserId", (Guid)user.ProviderUserKey));

        int items = Convert.ToInt32(count);
        Label badge = (Label)lvMain.FindControl("lblCartCount");
        if (badge != null && items > 0)
        {
            badge.Text = items.ToString();
            badge.Visible = true;
        }
    }
}

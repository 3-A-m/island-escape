using System;
using System.Data;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class CartPage : Page
{
    private Guid CurrentUserId
    {
        get { return (Guid)Membership.GetUser().ProviderUserKey; }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) BindCart();
    }

    private void BindCart()
    {
        DataTable dt = DataHelper.GetTable(@"
            SELECT ci.CartItemID, ci.Quantity, ci.TravelDate,
                   p.Title, p.Price, c.CategoryName,
                   CAST(p.Price * ci.Quantity AS DECIMAL(12,2)) AS LineTotal
            FROM   CartItems ci
                   INNER JOIN Packages p  ON p.PackageID  = ci.PackageID
                   INNER JOIN Categories c ON c.CategoryID = p.CategoryID
            WHERE  ci.UserId = @U
            ORDER  BY ci.AddedOn",
            DataHelper.P("@U", CurrentUserId));

        gvCart.DataSource = dt;
        gvCart.DataBind();

        decimal total = 0;
        foreach (DataRow r in dt.Rows) total += (decimal)r["LineTotal"];
        litTotal.Text = total.ToString("N0");
        pnlSummary.Visible = dt.Rows.Count > 0;
    }

    protected void gvCart_RowDataBound(object sender, GridViewRowEventArgs e) { }

    protected void gvCart_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName != "RemoveLine") return;

        int cartItemId = Convert.ToInt32(e.CommandArgument);
        DataHelper.Execute("DELETE FROM CartItems WHERE CartItemID = @Id AND UserId = @U",
            DataHelper.P("@Id", cartItemId), DataHelper.P("@U", CurrentUserId));

        lblMsg.Text = "Package removed from your cart.";
        lblMsg.Visible = true;
        BindCart();
    }

    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        foreach (GridViewRow row in gvCart.Rows)
        {
            if (row.RowType != DataControlRowType.DataRow) continue;

            var txt = (TextBox)row.FindControl("txtQty");
            int qty;
            if (!int.TryParse(txt.Text.Trim(), out qty)) continue;
            if (qty < 1) qty = 1;
            if (qty > 20) qty = 20;

            int cartItemId = Convert.ToInt32(gvCart.DataKeys[row.RowIndex].Value);
            DataHelper.Execute("UPDATE CartItems SET Quantity = @Q WHERE CartItemID = @Id AND UserId = @U",
                DataHelper.P("@Q", qty), DataHelper.P("@Id", cartItemId), DataHelper.P("@U", CurrentUserId));
        }

        lblMsg.Text = "Quantities updated.";
        lblMsg.Visible = true;
        BindCart();
    }

    protected void btnCheckout_Click(object sender, EventArgs e)
    {
        btnUpdate_Click(sender, e);        // persist any edited quantities first
        Response.Redirect("~/Checkout.aspx");
    }
}

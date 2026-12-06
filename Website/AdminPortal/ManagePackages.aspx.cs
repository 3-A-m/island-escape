using System;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AdminPortal_ManagePackages : Page
{
    protected void btnShowAdd_Click(object sender, EventArgs e) { pnlAdd.Visible = true; }
    protected void btnCancelAdd_Click(object sender, EventArgs e) { pnlAdd.Visible = false; }

    protected void btnInsert_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        DataHelper.Execute(@"
            INSERT INTO Packages (CategoryID, Title, ShortDescription, FullDescription,
                                  Location, DurationLabel, Price, IsFeatured)
            VALUES (@Cat, @T, @S, @F, @L, @D, @P, @Feat)",
            DataHelper.P("@Cat", int.Parse(ddlNewCategory.SelectedValue)),
            DataHelper.P("@T", txtNewTitle.Text.Trim()),
            DataHelper.P("@S", txtNewShortDesc.Text.Trim()),
            DataHelper.P("@F", string.IsNullOrEmpty(txtNewFullDesc.Text) ? (object)DBNull.Value : txtNewFullDesc.Text.Trim()),
            DataHelper.P("@L", string.IsNullOrEmpty(txtNewLocation.Text) ? (object)DBNull.Value : txtNewLocation.Text.Trim()),
            DataHelper.P("@D", string.IsNullOrEmpty(txtNewDuration.Text) ? (object)DBNull.Value : txtNewDuration.Text.Trim()),
            DataHelper.P("@P", decimal.Parse(txtNewPrice.Text.Trim())),
            DataHelper.P("@Feat", chkNewFeatured.Checked));

        pnlAdd.Visible = false;
        txtNewTitle.Text = txtNewShortDesc.Text = txtNewFullDesc.Text =
            txtNewLocation.Text = txtNewDuration.Text = txtNewPrice.Text = "";
        chkNewFeatured.Checked = false;

        lblMsg.Text = "Package created.";
        lblMsg.Visible = true;
        gvPackages.DataBind();
    }

    protected void gvPackages_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName != "Reactivate") return;

        DataHelper.Execute("UPDATE Packages SET IsActive = 1, ModifiedOn = SYSDATETIME() WHERE PackageID = @Id",
            DataHelper.P("@Id", Convert.ToInt32(e.CommandArgument)));

        lblMsg.Text = "Package reactivated.";
        lblMsg.Visible = true;
        gvPackages.DataBind();
    }

    protected void gvPackages_RowUpdated(object sender, GridViewUpdatedEventArgs e)
    {
        lblMsg.Text = "Package updated.";
        lblMsg.Visible = true;
    }

    protected void gvPackages_RowDeleted(object sender, GridViewDeletedEventArgs e)
    {
        lblMsg.Text = "Package retired - it no longer appears in the shop.";
        lblMsg.Visible = true;
    }
}

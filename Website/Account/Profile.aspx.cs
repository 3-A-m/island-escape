using System;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Account_Profile : Page
{
    private Guid CurrentUserId
    {
        get { return (Guid)Membership.GetUser().ProviderUserKey; }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) BindProfile();
    }

    private void BindProfile()
    {
        fvProfile.DataSource = DataHelper.GetTable(
            "SELECT * FROM UserProfiles WHERE UserId = @U", DataHelper.P("@U", CurrentUserId));
        fvProfile.DataBind();
    }

    protected void fvProfile_ModeChanging(object sender, FormViewModeEventArgs e)
    {
        fvProfile.ChangeMode(e.NewMode);
        BindProfile();
    }

    protected void fvProfile_ItemUpdating(object sender, FormViewUpdateEventArgs e)
    {
        DataHelper.Execute(@"
            UPDATE UserProfiles
            SET    FullName = @N, Phone = @P, Address = @A, City = @C, Country = @Co
            WHERE  UserId = @U",
            DataHelper.P("@N", (e.NewValues["FullName"] ?? "").ToString().Trim()),
            DataHelper.P("@P", Nullify(e.NewValues["Phone"])),
            DataHelper.P("@A", Nullify(e.NewValues["Address"])),
            DataHelper.P("@C", Nullify(e.NewValues["City"])),
            DataHelper.P("@Co", (e.NewValues["Country"] ?? "Mauritius").ToString().Trim()),
            DataHelper.P("@U", CurrentUserId));

        e.Cancel = true;                       // we did the update ourselves
        fvProfile.ChangeMode(FormViewMode.ReadOnly);
        BindProfile();
        lblSaved.Visible = true;
    }

    private static object Nullify(object value)
    {
        string s = (value ?? "").ToString().Trim();
        return s.Length == 0 ? (object)DBNull.Value : s;
    }

    protected void btnChangePwd_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        MembershipUser user = Membership.GetUser();
        bool ok = false;
        try { ok = user.ChangePassword(txtOldPwd.Text, txtNewPwd.Text); }
        catch (ArgumentException) { ok = false; }

        lblPwdMsg.CssClass = ok ? "alert alert-success d-block mt-3 mb-0"
                                : "alert alert-danger d-block mt-3 mb-0";
        lblPwdMsg.Text = ok
            ? "Password changed successfully."
            : "Password change failed - check your current password and make sure the new one has at least 8 characters including a symbol.";
        lblPwdMsg.Visible = true;
    }
}

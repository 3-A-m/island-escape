using System;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Account_Register : Page
{
    protected void cvTerms_ServerValidate(object source, ServerValidateEventArgs args)
    {
        args.IsValid = chkTerms.Checked;
    }

    protected void btnRegister_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        MembershipCreateStatus status;
        MembershipUser user = Membership.CreateUser(
            txtUserName.Text.Trim(),
            txtPassword.Text,
            txtEmail.Text.Trim(),
            ddlQuestion.SelectedValue,
            txtAnswer.Text.Trim(),
            true,               // approved immediately
            out status);

        if (status != MembershipCreateStatus.Success)
        {
            lblError.Text = FriendlyError(status);
            lblError.Visible = true;
            return;
        }

        Roles.AddUserToRole(user.UserName, "Customer");

        // Extended profile row in our own table, keyed by the membership GUID.
        object dob = string.IsNullOrEmpty(txtDob.Text) ? (object)DBNull.Value : DateTime.Parse(txtDob.Text);
        DataHelper.Execute(@"
            INSERT INTO UserProfiles (UserId, FullName, Phone, City, DateOfBirth)
            VALUES (@U, @N, @P, @C, @D)",
            DataHelper.P("@U", (Guid)user.ProviderUserKey),
            DataHelper.P("@N", (txtFirstName.Text.Trim() + " " + txtLastName.Text.Trim()).Trim()),
            DataHelper.P("@P", string.IsNullOrEmpty(txtPhone.Text) ? (object)DBNull.Value : txtPhone.Text.Trim()),
            DataHelper.P("@C", string.IsNullOrEmpty(txtCity.Text) ? (object)DBNull.Value : txtCity.Text.Trim()),
            DataHelper.P("@D", dob));

        FormsAuthentication.SetAuthCookie(user.UserName, false);
        Response.Redirect("~/Default.aspx");
    }

    private static string FriendlyError(MembershipCreateStatus status)
    {
        switch (status)
        {
            case MembershipCreateStatus.DuplicateUserName: return "That username is already taken.";
            case MembershipCreateStatus.DuplicateEmail: return "An account already exists with that email.";
            case MembershipCreateStatus.InvalidPassword: return "Password too weak - use at least 8 characters including a symbol.";
            case MembershipCreateStatus.InvalidEmail: return "That email address is not valid.";
            default: return "Registration failed (" + status + "). Please try again.";
        }
    }
}

using System;
using System.Web.Security;
using System.Web.UI;

public partial class Account_Login : Page
{
    protected void btnLogin_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        string userName = txtUserName.Text.Trim();

        if (Membership.ValidateUser(userName, txtPassword.Text))
        {
            // Sends the auth cookie and honours ?ReturnUrl=... automatically.
            FormsAuthentication.RedirectFromLoginPage(userName, chkRemember.Checked);
        }
        else
        {
            var user = Membership.GetUser(userName);
            if (user != null && user.IsLockedOut)
                lblError.Text = "This account is locked after too many failed attempts. Please contact us.";
            else if (user != null && !user.IsApproved)
                lblError.Text = "This account has been deactivated. Please contact us.";
            else
                lblError.Text = "Incorrect username or password. Please try again.";
            lblError.Visible = true;
        }
    }
}

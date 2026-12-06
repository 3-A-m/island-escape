using System;
using System.Web.Security;
using System.Web.UI;

public partial class AdminPortal_Login : Page
{
    protected void btnLogin_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        string userName = txtUserName.Text.Trim();

        // Valid credentials are not enough here - the account must hold the Admin role.
        if (Membership.ValidateUser(userName, txtPassword.Text) && Roles.IsUserInRole(userName, "Admin"))
        {
            FormsAuthentication.SetAuthCookie(userName, false);
            Response.Redirect("~/AdminPortal/Default.aspx");
        }
        else
        {
            lblError.Text = "Invalid administrator credentials.";
            lblError.Visible = true;
        }
    }
}

using System;
using System.Web.Security;
using System.Web.UI;

public partial class ContactPage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Pre-fill for signed-in customers; visitors type their own details.
        if (!IsPostBack && Request.IsAuthenticated)
        {
            var user = Membership.GetUser();
            if (user != null)
            {
                txtEmail.Text = user.Email;
                object name = DataHelper.Scalar(
                    "SELECT FullName FROM UserProfiles WHERE UserId = @U",
                    DataHelper.P("@U", (Guid)user.ProviderUserKey));
                if (name != null) txtName.Text = name.ToString();
            }
        }
    }

    protected void btnSend_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        object userId = DBNull.Value;
        if (Request.IsAuthenticated)
        {
            var user = Membership.GetUser();
            if (user != null) userId = (Guid)user.ProviderUserKey;
        }

        DataHelper.Execute(@"
            INSERT INTO CustomerQueries (UserId, Name, Email, Subject, Message)
            VALUES (@U, @N, @E, @S, @M)",
            DataHelper.P("@U", userId),
            DataHelper.P("@N", txtName.Text.Trim()),
            DataHelper.P("@E", txtEmail.Text.Trim()),
            DataHelper.P("@S", ddlSubject.SelectedValue),
            DataHelper.P("@M", txtMessage.Text.Trim()));

        lblDone.Visible = true;
        txtMessage.Text = "";
        ddlSubject.SelectedIndex = 0;
    }
}

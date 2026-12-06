using System;
using System.Data;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AdminPortal_ManageCustomers : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) BindUsers();
    }

    protected string StatusBadge(bool approved, bool locked)
    {
        if (locked) return "badge text-bg-warning";
        return approved ? "badge text-bg-success" : "badge text-bg-secondary";
    }

    protected string StatusText(bool approved, bool locked)
    {
        if (locked) return "Locked";
        return approved ? "Active" : "Deactivated";
    }

    private void BindUsers()
    {
        var dt = new DataTable();
        dt.Columns.Add("UserName", typeof(string));
        dt.Columns.Add("Email", typeof(string));
        dt.Columns.Add("CreationDate", typeof(DateTime));
        dt.Columns.Add("LastLoginDate", typeof(DateTime));
        dt.Columns.Add("IsApproved", typeof(bool));
        dt.Columns.Add("IsLockedOut", typeof(bool));
        dt.Columns.Add("IsAdmin", typeof(bool));
        dt.Columns.Add("IsSelf", typeof(bool));

        foreach (MembershipUser u in Membership.GetAllUsers())
        {
            dt.Rows.Add(u.UserName, u.Email, u.CreationDate, u.LastLoginDate,
                u.IsApproved, u.IsLockedOut,
                Roles.IsUserInRole(u.UserName, "Admin"),
                string.Equals(u.UserName, User.Identity.Name, StringComparison.OrdinalIgnoreCase));
        }

        gvUsers.DataSource = dt;
        gvUsers.DataBind();
    }

    protected void gvUsers_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        string userName = (string)e.CommandArgument;

        // Safety net: an admin can never deactivate their own account.
        if (string.Equals(userName, User.Identity.Name, StringComparison.OrdinalIgnoreCase) &&
            e.CommandName == "Deactivate")
            return;

        MembershipUser user = Membership.GetUser(userName);
        if (user == null) return;

        switch (e.CommandName)
        {
            case "Deactivate":
                user.IsApproved = false;
                Membership.UpdateUser(user);
                lblMsg.Text = userName + " has been deactivated.";
                break;
            case "Activate":
                user.IsApproved = true;
                Membership.UpdateUser(user);
                lblMsg.Text = userName + " has been reactivated.";
                break;
            case "Unlock":
                user.UnlockUser();
                lblMsg.Text = userName + " has been unlocked.";
                break;
            default:
                return;
        }

        lblMsg.Visible = true;
        BindUsers();
    }
}

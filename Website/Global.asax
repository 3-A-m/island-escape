<%@ Application Language="C#" %>
<%@ Import Namespace="System.Configuration" %>
<%@ Import Namespace="System.IO" %>
<%@ Import Namespace="System.Web.Security" %>

<script runat="server">

    void Application_Start(object sender, EventArgs e)
    {
        // 1. Make sure the simulated-mail pickup folder exists (password recovery e-mails land here).
        try
        {
            string mailFolder = ConfigurationManager.AppSettings["MailPickupFolder"];
            if (!string.IsNullOrEmpty(mailFolder) && !Directory.Exists(mailFolder))
                Directory.CreateDirectory(mailFolder);
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Mail folder setup skipped: " + ex.Message);
        }

        // 2. Seed roles and the first administrator account.
        //    Wrapped in try/catch so the site still starts if the database
        //    has not been created yet (see Docs/INSTALL_AND_RUN.md).
        try
        {
            if (!Roles.RoleExists("Admin")) Roles.CreateRole("Admin");
            if (!Roles.RoleExists("Customer")) Roles.CreateRole("Customer");

            string adminUser = ConfigurationManager.AppSettings["Bootstrap:AdminUser"];
            if (Membership.GetUser(adminUser) == null)
            {
                MembershipCreateStatus status;
                Membership.CreateUser(
                    adminUser,
                    ConfigurationManager.AppSettings["Bootstrap:AdminPassword"],
                    ConfigurationManager.AppSettings["Bootstrap:AdminEmail"],
                    "What is the name of this island?",   // security question
                    "mauritius",                          // security answer (lower case)
                    true, out status);

                if (status == MembershipCreateStatus.Success)
                    Roles.AddUserToRole(adminUser, "Admin");
            }
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Admin bootstrap skipped: " + ex.Message);
        }
    }

</script>

using System;
using System.Data;
using System.Web.Security;
using System.Web.UI;

public partial class PurchaseHistoryPage : Page
{
    private Guid CurrentUserId
    {
        get { return (Guid)Membership.GetUser().ProviderUserKey; }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) BindHistory();
    }

    private void BindHistory()
    {
        DataTable dt = DataHelper.GetTable(@"
            SELECT * FROM vw_PurchaseHistory
            WHERE  UserId = @U
              AND  OrderDate >= DATEADD(MONTH, -3, SYSDATETIME())
            ORDER  BY OrderDate DESC",
            DataHelper.P("@U", CurrentUserId));

        gvHistory.DataSource = dt;
        gvHistory.DataBind();
        btnPdf.Visible = dt.Rows.Count > 0;
    }

    protected void btnPdf_Click(object sender, EventArgs e)
    {
        string name = User.Identity.Name;
        object fullName = DataHelper.Scalar(
            "SELECT FullName FROM UserProfiles WHERE UserId = @U",
            DataHelper.P("@U", CurrentUserId));
        if (fullName != null) name = fullName.ToString();

        PdfExporter.WritePurchaseHistory(Response, CurrentUserId, name);
    }
}

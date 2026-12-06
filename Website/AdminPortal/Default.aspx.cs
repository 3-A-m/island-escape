using System;
using System.Web.UI;

public partial class AdminPortal_Default : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (IsPostBack) return;

        litPackages.Text  = DataHelper.Scalar("SELECT COUNT(*) FROM Packages WHERE IsActive = 1").ToString();
        litOrders.Text    = DataHelper.Scalar("SELECT COUNT(*) FROM Orders WHERE OrderDate >= DATEADD(DAY,-30,SYSDATETIME())").ToString();
        litQueries.Text   = DataHelper.Scalar("SELECT COUNT(*) FROM CustomerQueries WHERE Status = 'Open'").ToString();
        litCustomers.Text = DataHelper.Scalar("SELECT COUNT(*) FROM aspnet_Users").ToString();

        gvRecent.DataSource = DataHelper.GetTable(@"
            SELECT TOP 8 o.OrderID, o.OrderDate, o.TotalAmount, o.Status, u.UserName
            FROM   Orders o INNER JOIN aspnet_Users u ON u.UserId = o.UserId
            ORDER  BY o.OrderDate DESC");
        gvRecent.DataBind();
    }
}

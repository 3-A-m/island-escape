using System;
using System.Data;
using System.Web.UI;

public partial class AdminPortal_OrderDetails : Page
{
    private int OrderId
    {
        get { int id; int.TryParse(Request.QueryString["id"], out id); return id; }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (IsPostBack) return;

        if (OrderId == 0) { ShowNotFound(); return; }

        DataTable header = DataHelper.GetTable(@"
    SELECT o.OrderID, o.OrderDate, o.TotalAmount, o.Status,
           u.UserName, m.Email
    FROM   Orders o
           INNER JOIN aspnet_Users u ON u.UserId = o.UserId
           INNER JOIN aspnet_Membership m ON m.UserId = u.UserId
    WHERE  o.OrderID = @Id",
    DataHelper.P("@Id", OrderId));

        if (header.Rows.Count == 0) { ShowNotFound(); return; }

        DataRow row = header.Rows[0];
        litOrderId.Text = row["OrderID"].ToString();
        litCustomer.Text = Server.HtmlEncode(row["UserName"].ToString());
        litEmail.Text = Server.HtmlEncode(row["Email"].ToString());
        litDate.Text = ((DateTime)row["OrderDate"]).ToString("dd MMM yyyy, HH:mm");
        litStatus.Text = Server.HtmlEncode(row["Status"].ToString());
        litTotal.Text = ((decimal)row["TotalAmount"]).ToString("N0");

        gvLines.DataSource = DataHelper.GetTable(@"
            SELECT PackageTitle, TravelDate, Quantity, UnitPrice, LineTotal
            FROM   OrderDetails
            WHERE  OrderID = @Id
            ORDER  BY OrderDetailID",
            DataHelper.P("@Id", OrderId));
        gvLines.DataBind();

        gvPayment.DataSource = DataHelper.GetTable(@"
            SELECT PaymentMethod, TransactionRef, PaidOn, Amount
            FROM   Payments
            WHERE  OrderID = @Id",
            DataHelper.P("@Id", OrderId));
        gvPayment.DataBind();
    }

    private void ShowNotFound()
    {
        pnlOrder.Visible = false;
        pnlNotFound.Visible = true;
    }
}

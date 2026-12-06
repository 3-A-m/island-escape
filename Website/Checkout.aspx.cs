using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Security;
using System.Web.UI;

public partial class CheckoutPage : Page
{
    private Guid CurrentUserId
    {
        get { return (Guid)Membership.GetUser().ProviderUserKey; }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) BindSummary();
    }

    private void BindSummary()
    {
        DataTable dt = DataHelper.GetTable(@"
            SELECT p.Title, ci.Quantity,
                   CAST(p.Price * ci.Quantity AS DECIMAL(12,2)) AS LineTotal
            FROM   CartItems ci INNER JOIN Packages p ON p.PackageID = ci.PackageID
            WHERE  ci.UserId = @U",
            DataHelper.P("@U", CurrentUserId));

        if (dt.Rows.Count == 0) { Response.Redirect("~/Cart.aspx"); return; }

        rptSummary.DataSource = dt;
        rptSummary.DataBind();

        decimal total = 0;
        foreach (DataRow r in dt.Rows) total += (decimal)r["LineTotal"];
        litTotal.Text = total.ToString("N0");
    }

    protected void btnPay_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        // Everything server-side inside one transaction:
        // total is recomputed from the database, never trusted from the page.
        using (var con = new SqlConnection(DataHelper.ConnectionString))
        {
            con.Open();
            using (SqlTransaction tx = con.BeginTransaction())
            {
                try
                {
                    var cmdCart = new SqlCommand(@"
                        SELECT ci.PackageID, ci.Quantity, ci.TravelDate, p.Title, p.Price
                        FROM   CartItems ci INNER JOIN Packages p ON p.PackageID = ci.PackageID
                        WHERE  ci.UserId = @U AND p.IsActive = 1", con, tx);
                    cmdCart.Parameters.AddWithValue("@U", CurrentUserId);

                    var cart = new DataTable();
                    using (var da = new SqlDataAdapter(cmdCart)) da.Fill(cart);

                    if (cart.Rows.Count == 0)
                    {
                        tx.Rollback();
                        Response.Redirect("~/Cart.aspx");
                        return;
                    }

                    decimal total = 0;
                    foreach (DataRow r in cart.Rows)
                        total += (decimal)r["Price"] * (int)r["Quantity"];

                    var cmdOrder = new SqlCommand(@"
                        INSERT INTO Orders (UserId, TotalAmount, Status)
                        OUTPUT INSERTED.OrderID
                        VALUES (@U, @T, 'Paid')", con, tx);
                    cmdOrder.Parameters.AddWithValue("@U", CurrentUserId);
                    cmdOrder.Parameters.AddWithValue("@T", total);
                    int orderId = (int)cmdOrder.ExecuteScalar();

                    foreach (DataRow r in cart.Rows)
                    {
                        var cmdLine = new SqlCommand(@"
                            INSERT INTO OrderDetails (OrderID, PackageID, PackageTitle, UnitPrice, Quantity, TravelDate)
                            VALUES (@O, @P, @Ti, @Pr, @Q, @D)", con, tx);
                        cmdLine.Parameters.AddWithValue("@O", orderId);
                        cmdLine.Parameters.AddWithValue("@P", (int)r["PackageID"]);
                        cmdLine.Parameters.AddWithValue("@Ti", (string)r["Title"]);
                        cmdLine.Parameters.AddWithValue("@Pr", (decimal)r["Price"]);
                        cmdLine.Parameters.AddWithValue("@Q", (int)r["Quantity"]);
                        cmdLine.Parameters.AddWithValue("@D", r["TravelDate"] == DBNull.Value ? (object)DBNull.Value : r["TravelDate"]);
                        cmdLine.ExecuteNonQuery();
                    }

                    var cmdPay = new SqlCommand(@"
                        INSERT INTO Payments (OrderID, Amount, PaymentMethod, TransactionRef)
                        VALUES (@O, @A, @M, @R)", con, tx);
                    cmdPay.Parameters.AddWithValue("@O", orderId);
                    cmdPay.Parameters.AddWithValue("@A", total);
                    cmdPay.Parameters.AddWithValue("@M", rblMethod.SelectedValue + " (simulated)");
                    cmdPay.Parameters.AddWithValue("@R", "SIM-" + Guid.NewGuid().ToString("N").Substring(0, 10).ToUpper());
                    cmdPay.ExecuteNonQuery();

                    var cmdClear = new SqlCommand("DELETE FROM CartItems WHERE UserId = @U", con, tx);
                    cmdClear.Parameters.AddWithValue("@U", CurrentUserId);
                    cmdClear.ExecuteNonQuery();

                    tx.Commit();
                    Session["LastOrderId"] = orderId;
                    Response.Redirect("~/OrderConfirmation.aspx", false);
                    Context.ApplicationInstance.CompleteRequest();
                }
                catch (Exception)
                {
                    tx.Rollback();
                    lblError.Text = "The payment could not be completed. Nothing was charged - please try again.";
                    lblError.Visible = true;
                }
            }
        }
    }
}

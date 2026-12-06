using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AdminPortal_ManageOrders : Page
{
    private const string SortKey = "OrdersSortExpr";
    private const string DirKey = "OrdersSortDir";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            ViewState[SortKey] = "OrderDate";
            ViewState[DirKey] = "DESC";
            BindOrders();
        }
    }

    private void BindOrders()
    {
        string sortExpr = (string)(ViewState[SortKey] ?? "OrderDate");
        string sortDir = (string)(ViewState[DirKey] ?? "DESC");

        // Whitelist to avoid building SQL directly from user-controlled input.
        switch (sortExpr)
        {
            case "OrderID":
            case "UserName":
            case "OrderDate":
            case "TotalAmount":
            case "Status":
                break;
            default:
                sortExpr = "OrderDate";
                break;
        }
        if (sortDir != "ASC" && sortDir != "DESC") sortDir = "DESC";

        string sql = @"
            SELECT o.OrderID, o.OrderDate, o.TotalAmount, o.Status, u.UserName
            FROM   Orders o INNER JOIN aspnet_Users u ON u.UserId = o.UserId";

        if (!string.IsNullOrEmpty(ddlFilter.SelectedValue))
            sql += " WHERE o.Status = @Status";

        sql += " ORDER BY " + sortExpr + " " + sortDir;

        DataTable dt = string.IsNullOrEmpty(ddlFilter.SelectedValue)
            ? DataHelper.GetTable(sql)
            : DataHelper.GetTable(sql, DataHelper.P("@Status", ddlFilter.SelectedValue));

        gvOrders.DataSource = dt;
        gvOrders.DataBind();
    }

    protected void ddlFilter_Changed(object sender, EventArgs e) { BindOrders(); }

    protected void gvOrders_Sorting(object sender, GridViewSortEventArgs e)
    {
        string current = (string)(ViewState[SortKey] ?? "OrderDate");
        string dir = (string)(ViewState[DirKey] ?? "DESC");

        if (current == e.SortExpression)
            dir = (dir == "ASC") ? "DESC" : "ASC";
        else
            dir = "ASC";

        ViewState[SortKey] = e.SortExpression;
        ViewState[DirKey] = dir;
        BindOrders();
    }
}

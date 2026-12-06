using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AdminPortal_ManageQueries : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) BindQueries();
    }

    protected string StatusBadge(string status)
    {
        switch (status)
        {
            case "Open": return "badge text-bg-warning ms-2";
            case "InProgress": return "badge text-bg-info ms-2";
            default: return "badge text-bg-success ms-2";
        }
    }

    private void BindQueries()
    {
        DataTable dt;
        if (string.IsNullOrEmpty(ddlFilter.SelectedValue))
            dt = DataHelper.GetTable("SELECT * FROM CustomerQueries ORDER BY SubmittedOn DESC");
        else
            dt = DataHelper.GetTable("SELECT * FROM CustomerQueries WHERE Status = @S ORDER BY SubmittedOn DESC",
                DataHelper.P("@S", ddlFilter.SelectedValue));

        rptQueries.DataSource = dt;
        rptQueries.DataBind();
        lblEmpty.Visible = dt.Rows.Count == 0;
    }

    protected void ddlFilter_Changed(object sender, EventArgs e) { BindQueries(); }

    protected void rptQueries_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName != "SaveReply") return;

        int queryId = Convert.ToInt32(e.CommandArgument);
        string reply = ((TextBox)e.Item.FindControl("txtReply")).Text.Trim();
        string status = ((DropDownList)e.Item.FindControl("ddlStatus")).SelectedValue;

        DataHelper.Execute(@"
            UPDATE CustomerQueries
            SET    AdminReply = @R,
                   RepliedOn  = CASE WHEN @R IS NULL THEN RepliedOn ELSE SYSDATETIME() END,
                   Status     = @S
            WHERE  QueryID = @Id",
            DataHelper.P("@R", string.IsNullOrEmpty(reply) ? (object)DBNull.Value : reply),
            DataHelper.P("@S", status),
            DataHelper.P("@Id", queryId));

        lblMsg.Text = "Query updated.";
        lblMsg.Visible = true;
        BindQueries();
    }
}

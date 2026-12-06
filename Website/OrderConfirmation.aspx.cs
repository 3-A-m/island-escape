using System;
using System.Web.UI;

public partial class OrderConfirmationPage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        object id = Session["LastOrderId"];
        if (id == null) { Response.Redirect("~/Default.aspx"); return; }
        litOrderId.Text = id.ToString();
    }
}

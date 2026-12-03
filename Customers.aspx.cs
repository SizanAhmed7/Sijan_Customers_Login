using System;
using CopenhagenSteakhouse.MiddleLayer;
namespace Copenhagen_steakhouse_CL
{
    public partial class Customers : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["User"] == null || (int)Session["User"] != -1) Response.Redirect("Login.aspx");
            if (!IsPostBack) Bind();
        }
        private void Bind()
        {
            bool? status = string.IsNullOrEmpty(ddlStatus.SelectedValue) ? (bool?)null : bool.Parse(ddlStatus.SelectedValue);
            rptCustomers.DataSource = clsCustomer.GetAll(txtSearch.Text, status);
            rptCustomers.DataBind();
        }
        protected void btnSearch_Click(object sender, EventArgs e) { Bind(); }
        protected void btnDelete_Click(object sender, EventArgs e)
        {
            var c = new clsCustomer { CustomerID = int.Parse(((System.Web.UI.WebControls.LinkButton)sender).CommandArgument) };
            c.Delete(); Bind();
        }
    }
}
using System;
using CopenhagenSteakhouse.MiddleLayer;
namespace Copenhagen_steakhouse_CL
{
    public partial class EditCustomer : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && Request.QueryString["id"] != null)
            {
                var c = new clsCustomer();
                if (c.Find(int.Parse(Request.QueryString["id"])))
                {
                    txtFirst.Text = c.FirstName; txtLast.Text = c.LastName;
                    txtEmail.Text = c.Email; chkActive.Checked = c.IsActive;
                }
            }
        }
        protected void btnSave_Click(object sender, EventArgs e)
        {
            var c = new clsCustomer();
            c.CustomerID = int.Parse(Request.QueryString["id"]);
            var errs = c.Validate(txtFirst.Text, txtLast.Text, txtEmail.Text, "", false);
            if (errs.Count > 0) { lblMsg.Text = string.Join("<br/>", errs); return; }
            c.FirstName = txtFirst.Text; c.LastName = txtLast.Text;
            c.Email = txtEmail.Text; c.IsActive = chkActive.Checked;
            c.Update();
            Response.Redirect("Customers.aspx");
        }
    }
}
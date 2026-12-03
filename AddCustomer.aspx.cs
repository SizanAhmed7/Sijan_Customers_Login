using System;
using CopenhagenSteakhouse.MiddleLayer;
namespace Copenhagen_steakhouse_CL
{
    public partial class AddCustomer : System.Web.UI.Page
    {
        protected void btnSave_Click(object sender, EventArgs e)
        {
            var c = new clsCustomer();
            var errors = c.Validate(txtFirst.Text, txtLast.Text, txtEmail.Text, txtPw.Text, true);
            if (errors.Count > 0) { lblMsg.Text = string.Join("<br/>", errors); return; }
            c.Add(txtFirst.Text, txtLast.Text, txtEmail.Text, txtPw.Text);
            Response.Redirect("Customers.aspx");
        }
    }
}
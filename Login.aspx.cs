using System;
using CopenhagenSteakhouse.MiddleLayer;
namespace Copenhagen_steakhouse_CL
{
    public partial class Login : System.Web.UI.Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (clsCustomer.Login(txtEmail.Text, txtPw.Text, out int id))
            {
                Session["User"] = id;
                if (id == -1) Response.Redirect("Customers.aspx");
                else Response.Redirect("MyDetails.aspx");
            }
            else lblMsg.Text = "Invalid login.";
        }
    }
}
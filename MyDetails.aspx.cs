using System;
using CopenhagenSteakhouse.MiddleLayer;
namespace Copenhagen_steakhouse_CL
{
    public partial class MyDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["User"] == null || (int)Session["User"] == -1) Response.Redirect("Login.aspx");
            if (!IsPostBack)
            {
                var c = new clsCustomer();
                if (c.Find((int)Session["User"]))
                {
                    txtFirst.Text = c.FirstName; txtLast.Text = c.LastName; txtEmail.Text = c.Email;
                }
            }
        }
        protected void btnSave_Click(object sender, EventArgs e)
        {
            var c = new clsCustomer();
            c.CustomerID = (int)Session["User"];
            var errs = c.Validate(txtFirst.Text, txtLast.Text, txtEmail.Text, "", false);
            if (errs.Count > 0) { lblMsg.ForeColor = System.Drawing.Color.Red; lblMsg.Text = string.Join("<br/>", errs); return; }
            c.FirstName = txtFirst.Text; c.LastName = txtLast.Text;
            c.Email = txtEmail.Text; c.IsActive = true;
            c.Update();
            lblMsg.Text = "Details saved.";
        }
        protected void btnClose_Click(object sender, EventArgs e)
        {
            var c = new clsCustomer();
            c.CustomerID = (int)Session["User"];
            c.Deactivate(); // Uses the safe fix
            Session.Clear();
            Response.Redirect("Login.aspx");
        }
        protected void btnErase_Click(object sender, EventArgs e)
        {
            var c = new clsCustomer();
            c.CustomerID = (int)Session["User"];
            c.Anonymise();
            Session.Clear();
            Response.Redirect("Login.aspx");
        }
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear(); Response.Redirect("Login.aspx");
        }
    }
}
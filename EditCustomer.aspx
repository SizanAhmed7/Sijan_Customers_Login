<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EditCustomer.aspx.cs" Inherits="Copenhagen_steakhouse_CL.EditCustomer" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Edit Customer</title>
    <link href="~/Content/style.css" rel="stylesheet" />
</head>
<body>
    <header class="bar"><strong>Copenhagen Steakhouse</strong></header>
    <main>
        <div class="card">
            <h1>Edit Customer</h1>
            <form id="form1" runat="server">
                <asp:Label ID="lblMsg" runat="server" CssClass="err" Visible="false"></asp:Label>
                <label>First Name</label>
                <asp:TextBox ID="txtFirst" runat="server" />
                
                <label>Last Name</label>
                <asp:TextBox ID="txtLast" runat="server" />
                
                <label>Email</label>
                <asp:TextBox ID="txtEmail" runat="server" />
                
                <label>Active Account</label>
                <asp:CheckBox ID="chkActive" runat="server" />
                
                <asp:Button ID="btnSave" runat="server" Text="Save Changes" CssClass="btn" OnClick="btnSave_Click" />
            </form>
            <p style="margin-top: 20px; font-size: 14px;">
                <a href="Customers.aspx">Back to List</a>
            </p>
        </div>
    </main>
</body>
</html>
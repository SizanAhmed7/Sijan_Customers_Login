<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="Copenhagen_steakhouse_CL.Register" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Register</title>
    <link href="~/Content/style.css" rel="stylesheet" />
</head>
<body>
    <header class="bar"><strong>Copenhagen Steakhouse</strong></header>
    <main>
        <div class="card">
            <h1>Register Account</h1>
            <form id="form1" runat="server">
                <asp:Label ID="lblMsg" runat="server" CssClass="err" Visible="false"></asp:Label>
                <label>First Name</label>
                <asp:TextBox ID="txtFirst" runat="server" />
                
                <label>Last Name</label>
                <asp:TextBox ID="txtLast" runat="server" />
                
                <label>Email</label>
                <asp:TextBox ID="txtEmail" runat="server" />
                
                <label>Password</label>
                <asp:TextBox ID="txtPw" runat="server" TextMode="Password" />
                
                <asp:Button ID="btnSave" runat="server" Text="Register" CssClass="btn" OnClick="btnSave_Click" />
            </form>
            <p style="margin-top: 20px; font-size: 14px;">
                <a href="Login.aspx">Back to Login</a>
            </p>
        </div>
    </main>
</body>
</html>
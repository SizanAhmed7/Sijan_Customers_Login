<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Copenhagen_steakhouse_CL.Login" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Login</title>
    <link href="~/Content/style.css" rel="stylesheet" />
</head>
<body>
    <header class="bar"><strong>Copenhagen Steakhouse</strong></header>
    <main>
        <div class="card">
            <h1>Log in</h1>
            <form id="form1" runat="server">
                <asp:Label ID="lblMsg" runat="server" CssClass="err" Visible="false"></asp:Label>
                <label>Email</label>
                <asp:TextBox ID="txtEmail" runat="server" />
                
                <label>Password</label>
                <asp:TextBox ID="txtPw" runat="server" TextMode="Password" />
                
                <asp:Button ID="btnLogin" runat="server" Text="Log in" CssClass="btn" OnClick="btnLogin_Click" />
            </form>
            <p style="margin-top: 20px; font-size: 14px;">
                New here? <a href="Register.aspx">Register an account</a>
            </p>
        </div>
    </main>
</body>
</html>
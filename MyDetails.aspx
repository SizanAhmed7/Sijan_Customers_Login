<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyDetails.aspx.cs" Inherits="Copenhagen_steakhouse_CL.MyDetails" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>My Details</title>
    <link href="~/Content/style.css" rel="stylesheet" />
</head>
<body>
    <header class="bar"><strong>Copenhagen Steakhouse</strong></header>
    <main>
        <div class="card">
            <h1>My Details</h1>
            <form id="form1" runat="server">
                <asp:Label ID="lblMsg" runat="server" CssClass="err" Visible="false"></asp:Label>
                <label>First Name</label>
                <asp:TextBox ID="txtFirst" runat="server" />
                
                <label>Last Name</label>
                <asp:TextBox ID="txtLast" runat="server" />
                
                <label>Email</label>
                <asp:TextBox ID="txtEmail" runat="server" />
                
                <asp:Button ID="btnSave" runat="server" Text="Save Details" CssClass="btn" OnClick="btnSave_Click" />
                <hr style="margin: 20px 0; border: 0; border-top: 1px solid #ddd;" />
                <asp:Button ID="btnClose" runat="server" Text="Close Account (Deactivate)" CssClass="btn2" OnClick="btnClose_Click" />
                <asp:Button ID="btnErase" runat="server" Text="Erase Data (GDPR)" CssClass="btn2" OnClick="btnErase_Click" />
            </form>
            <p style="margin-top: 20px; font-size: 14px;">
                <a href="Login.aspx">Log out</a>
            </p>
        </div>
    </main>
</body>
</html>
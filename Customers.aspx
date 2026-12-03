<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Customers.aspx.cs" Inherits="Copenhagen_steakhouse_CL.Customers" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Customers</title>
    <link href="~/Content/style.css" rel="stylesheet" />
</head>
<body>
    <header class="bar"><strong>Copenhagen Steakhouse</strong></header>
    <main>
        <h1>Customers</h1>
        <form id="form1" runat="server">
            <div style="display:flex; gap:10px; align-items:flex-end; margin-bottom: 20px;">
                <div>
                    <label>Find</label>
                    <asp:TextBox ID="txtSearch" runat="server" />
                </div>
                <div>
                    <label>Status</label>
                    <asp:DropDownList ID="ddlStatus" runat="server">
                        <asp:ListItem Value="">All</asp:ListItem>
                        <asp:ListItem Value="True">Active</asp:ListItem>
                        <asp:ListItem Value="False">Inactive</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn" OnClick="btnSearch_Click" />
                <a href="AddCustomer.aspx" class="btn2" style="text-decoration:none; padding:10px;">Add New Customer</a>
            </div>

            <asp:Repeater ID="rptCustomers" runat="server">
                <HeaderTemplate>
                    <table>
                        <tr><th>ID</th><th>Name</th><th>Email</th><th>Actions</th></tr>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td><%# Eval("CustomerID") %></td>
                        <td><%# Eval("FirstName") %> <%# Eval("LastName") %></td>
                        <td><%# Eval("Email") %></td>
                        <td>
                            <a href='EditCustomer.aspx?id=<%# Eval("CustomerID") %>'>Edit</a> | 
                            <asp:LinkButton runat="server" Text="Delete" CommandArgument='<%# Eval("CustomerID") %>' OnClick="btnDelete_Click" />
                        </td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                    </table>
                </FooterTemplate>
            </asp:Repeater>
        </form>
    </main>
</body>
</html>
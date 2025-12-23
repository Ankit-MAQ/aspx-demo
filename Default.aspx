<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="StudentPortal_Poc._Default" %>

<!DOCTYPE html>
<html>
<head>
    <title>Student Portal - Default</title>
</head>
<body>
<form id="form1" runat="server">
    <h2>Student - Basic Details</h2>

    Name:
    <asp:TextBox ID="txtName" runat="server" />
    <br /><br />

    Email:
    <asp:TextBox ID="txtEmail" runat="server" />
    <br /><br />

    <asp:Button ID="btnNext"
        runat="server"
        Text="Next"
        OnClick="btnNext_Click" />
</form>
</body>
</html>

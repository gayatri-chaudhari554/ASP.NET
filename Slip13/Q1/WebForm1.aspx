<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs"
Inherits="WebApplication2.WebForm1" UnobtrusiveValidationMode="None" %>
<!DOCTYPE html>
<html>
<head runat="server">
  <title>Name Validation</title>
</head>
<body>
<form id="form1" runat="server">
  <div>
    <h2>Enter Your Name</h2>
    <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
    <asp:RequiredFieldValidator
       ID="rfvName"
       runat="server"
       ControlToValidate="txtName"
       ErrorMessage="Name is required!"
       ForeColor="Red">
    </asp:RequiredFieldValidator>
    <br /><br />
    <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" />
    <br /><br />
    <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>
  </div>
</form>
</body>
</html>

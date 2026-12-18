<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs"
Inherits="WebApplication1.WebForm1" %>
 <!DOCTYPE html>
<html>
<head runat="server">
   <title>User Information Form</title>
</head>
<body>
<form id="form1" runat="server">
   <div style="width:400px;">
     <h2>Enter Your Information</h2>

     <asp:Label ID="lblName" runat="server" Text="Name:"></asp:Label><br />
     <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
     <br /><br />

     <asp:Label ID="lblAge" runat="server" Text="Age:"></asp:Label><br />
     <asp:TextBox ID="txtAge" runat="server"></asp:TextBox>
     <br /><br />

     <asp:Label ID="lblEmail" runat="server" Text="Email:"></asp:Label><br />
     <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
     <br /><br />

     <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" />
   </div>
</form>
</body>
</html>

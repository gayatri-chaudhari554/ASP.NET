<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm2.aspx.cs"
Inherits="WebApplication1.WebForm2" %>
<!DOCTYPE html>
<html>
<head runat="server">
  <title>Display User Information</title>
</head>
<body>
<form id="form1" runat="server">
  <div style="width:400px;">
    <h2>User Information</h2>

    <asp:Label ID="lblName" runat="server" Text=""></asp:Label><br />
    <asp:Label ID="lblAge" runat="server" Text=""></asp:Label><br />
    <asp:Label ID="lblEmail" runat="server" Text=""></asp:Label><br />
  </div>
</form>
</body>
</html>

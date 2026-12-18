<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs"
Inherits="WebApplication2.WebForm1" UnobtrusiveValidationMode="None" %>
<!DOCTYPE html>
<html>
<head runat="server">
  <title>File List</title>
</head>
<body>
  <form id="form1" runat="server">
    <div>
       <h2>List of Files in Directory</h2>
       <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="true">
       </asp:GridView>
    </div>
  </form>
</body>
</html>

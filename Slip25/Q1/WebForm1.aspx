<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs"
Inherits="WebApplication2.WebForm1" UnobtrusiveValidationMode="None" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <title></title>
</head>
<body>
  <form id="form1" runat="server">
    <div>
        <h2>Employee List</h2>

       <asp:ListBox ID="ListBox1" runat="server" SelectionMode="Multiple" Height="150px"
Width="200px">
         <asp:ListItem>Rahul</asp:ListItem>
         <asp:ListItem>Priya</asp:ListItem>
         <asp:ListItem>Amit</asp:ListItem>
         <asp:ListItem>Neha</asp:ListItem>
         <asp:ListItem>Rohit</asp:ListItem>
       </asp:ListBox>
       <br /><br />

       <asp:Button ID="btnSelected" runat="server" Text="Add Selected" OnClick="btnSelected_Click" />
       <asp:Button ID="btnAll" runat="server" Text="Add All" OnClick="btnAll_Click" />
       <br /><br />

       <asp:TextBox ID="TextBox1" runat="server" TextMode="MultiLine" Height="150px"
Width="200px"></asp:TextBox>
    </div>
  </form>
</body>
</html>

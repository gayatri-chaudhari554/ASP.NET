<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs"
Inherits="VotingApp25.WebForm1" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
  <title></title>
</head>
<body>
  <form id="form1" runat="server">
    <div>
       <h3>How is the book ASP.NET with C# by Vipul Prakashan?</h3>

      <asp:RadioButtonList ID="rblVote" runat="server">
        <asp:ListItem Text="Good" Value="Good"></asp:ListItem>
        <asp:ListItem Text="Satisfactory" Value="Satisfactory"></asp:ListItem>
        <asp:ListItem Text="Bad" Value="Bad"></asp:ListItem>
      </asp:RadioButtonList>

      <br />

      <asp:Button ID="btnVote" runat="server" Text="VOTE" OnClick="btnVote_Click" />

      <br /><br />

      <asp:Label ID="lblResult" runat="server" Font-Bold="true"></asp:Label>

    </div>
  </form>
</body>
</html>

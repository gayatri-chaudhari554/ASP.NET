<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MoveItempage.aspx.cs"
Inherits="Listboxmoveitem.MoveItempage" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <title>Move Items Between ListBoxes</title>
</head>
<body>
  <form id="form1" runat="server">
     <div style="display: flex; align-items: center; justify-content: center;">

      <asp:ListBox ID="lstSource" runat="server" SelectionMode="Multiple" Width="150px"
Height="200px" OnSelectedIndexChanged="lstSource_SelectedIndexChanged"></asp:ListBox>

       <div style="margin: 0 10px;">
         <asp:Button ID="btnMoveRight" runat="server" Text="&gt;&gt;" OnClick="btnMoveRight_Click"
/><br />
         <asp:Button ID="btnMoveLeft" runat="server" Text="&lt;&lt;" OnClick="btnMoveLeft_Click" />
       </div>

       <asp:ListBox ID="lstDestination" runat="server" SelectionMode="Multiple" Width="150px"
Height="200px"></asp:ListBox>
    </div>
    <asp:Label ID="lblMessage" runat="server" ForeColor="Red" EnableViewState="false"></asp:Label>
  </form>
</body>
</html>

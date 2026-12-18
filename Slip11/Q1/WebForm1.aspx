<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs"
Inherits="WebApplication1.WebForm1" %>
<!DOCTYPE html>
<html>
<head runat="server">
   <title>Session Example</title>
</head>
<body>
   <form id="form1" runat="server">
     <div>
         Enter Text:
         <asp:TextBox ID="txtInput" runat="server"></asp:TextBox>
         <br /><br />
         <asp:Button ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click" />
         <asp:Button ID="btnShow" runat="server" Text="Show Last Session Data" OnClick="btnShow_Click"
/>
         <br /><br />
         <asp:Label ID="lblOutput" runat="server" Text=""></asp:Label>
     </div>
   </form>
</body>
</html>

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs"
Inherits="QueryString.WebForm1" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <title>ViewState Example</title>
</head>
<body>
   <form id="form1" runat="server">
     <div>
        <asp:Label ID="Label1" runat="server" Text="Button clicked 0 times." /><br /><br />
        <asp:Button ID="Button1" runat="server" Text="Click Me" OnClick="Button1_Click" />
        <br /><br />
        <asp:Label ID="Label2" runat="server" Text="" /><br /><br />
        <asp:Button ID="Button2" runat="server" Text="Go to Second Page"
           OnClick="Button2_Click" />
     </div>
   </form>
</body>
</html>

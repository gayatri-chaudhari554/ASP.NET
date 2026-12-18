<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs"
Inherits="WebApplication2.WebForm1" UnobtrusiveValidationMode="None" %>
<!DOCTYPE html>
<html>
<head runat="server">
  <title>File Upload and Calendar Example</title>
</head>
<body>
  <form id="form1" runat="server">
    <div>
       <h2>File Upload Control</h2>
       <asp:FileUpload ID="FileUpload1" runat="server" />
       <br /><br />
       <asp:Button ID="btnUpload" runat="server" Text="Upload File" OnClick="btnUpload_Click" />
       <br /><br />
       <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>
       <hr />
       <h2>Calendar Control</h2>
       <asp:Calendar ID="Calendar1" runat="server"
OnSelectionChanged="Calendar1_SelectionChanged"></asp:Calendar>
       <br />
       <asp:Label ID="lblDate" runat="server" ForeColor="Blue"></asp:Label>
    </div>
  </form>
</body>
</html>

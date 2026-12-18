<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs"
<<<<<<< HEAD
Inherits="WebApplication1.WebForm1" %>
<!DOCTYPE html>
<html>
<head runat="server">
  <title>Session Example</title>
=======
Inherits="QueryString.WebForm1" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <title>ViewState Example</title>
>>>>>>> 6e0208c999eb4c70fc25c7911604e78ad7f82fa6
</head>
<body>
  <form id="form1" runat="server">
    <div>
<<<<<<< HEAD
       Enter Text:
       <asp:TextBox ID="txtInput" runat="server"></asp:TextBox>
       <br /><br />

      <asp:Button ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click" />
      <asp:Button ID="btnShow" runat="server" Text="Show Last Session Data" OnClick="btnShow_Click"
/>
       <br /><br />
       <asp:Label ID="lblOutput" runat="server" Text=""></asp:Label>
=======
       <asp:Label ID="Label1" runat="server" Text="Button clicked 0 times." /><br /><br />
       <asp:Button ID="Button1" runat="server" Text="Click Me" OnClick="Button1_Click" />
       <br /><br />
       <asp:Label ID="Label2" runat="server" Text="" /><br /><br />
       <asp:Button ID="Button2" runat="server" Text="Go to Second Page"
          OnClick="Button2_Click" />
>>>>>>> 6e0208c999eb4c70fc25c7911604e78ad7f82fa6
    </div>
  </form>
</body>
</html>

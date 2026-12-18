<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs"
Inherits="TeacherSlip6.WebForm1" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
       <div>
         <h2>Enter Teacher Details</h2>
         Name:
         <asp:TextBox ID="txtName" runat="server"></asp:TextBox><br /><br />
         Subject:
         <asp:TextBox ID="txtSubject" runat="server"></asp:TextBox><br /><br />
         Salary:
         <asp:TextBox ID="txtSalary" runat="server"></asp:TextBox><br /><br />
         Experience:
         <asp:TextBox ID="txtExp" runat="server"></asp:TextBox><br /><br />
         <asp:Button ID="btnAdd" runat="server" Text="Add Teacher" OnClick="btnAdd_Click" /><br /><br />
         <asp:Label ID="lblMsg" runat="server" ForeColor="Green"></asp:Label>
         <hr />
         <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="true"></asp:GridView>
       </div>
    </form>
</body>
</html>

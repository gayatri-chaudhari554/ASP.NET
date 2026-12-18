<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs"
<<<<<<< HEAD
Inherits="WebApplication2.WebForm1" %>
=======
Inherits="QuizProgram.WebForm1" %>
>>>>>>> 6e0208c999eb4c70fc25c7911604e78ad7f82fa6
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <title></title>
</head>
<body>
  <form id="form1" runat="server">
<<<<<<< HEAD
    <div>
    </div>
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
DataKeyNames="EmpID" DataSourceID="SqlDataSource1">
       <Columns>
         <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
         <asp:BoundField DataField="EmpID" HeaderText="EmpID" ReadOnly="True"
SortExpression="EmpID" />
         <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
         <asp:BoundField DataField="Designation" HeaderText="Designation"
SortExpression="Designation" />
         <asp:BoundField DataField="JoiningDate" HeaderText="JoiningDate"
SortExpression="JoiningDate" />
         <asp:BoundField DataField="Mob.no" HeaderText="Mob.no" SortExpression="Mob.no" />
         <asp:BoundField DataField="Gender" HeaderText="Gender" SortExpression="Gender" />
       </Columns>
    </asp:GridView>

     <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$
ConnectionStrings:TeacherConnectionString %>" DeleteCommand="DELETE FROM [Teacher_Table] WHERE
[EmpID] = @EmpID" InsertCommand="INSERT INTO [Teacher_Table] ([EmpID], [Name], [Designation],
[JoiningDate], [Mob.no], [Gender]) VALUES (@EmpID, @Name, @Designation, @JoiningDate, @column1,
@Gender)" ProviderName="<%$ ConnectionStrings:TeacherConnectionString.ProviderName %>"
SelectCommand="SELECT * FROM [Teacher_Table]" UpdateCommand="UPDATE [Teacher_Table] SET
[Name] = @Name, [Designation] = @Designation, [JoiningDate] = @JoiningDate, [Mob.no] = @column1,
[Gender] = @Gender WHERE [EmpID] = @EmpID">
       <DeleteParameters>
         <asp:Parameter Name="EmpID" Type="String" />
       </DeleteParameters>
       <InsertParameters>
         <asp:Parameter Name="EmpID" Type="String" />
         <asp:Parameter Name="Name" Type="String" />
         <asp:Parameter Name="Designation" Type="String" />
         <asp:Parameter DbType="Date" Name="JoiningDate" />
         <asp:Parameter Name="column1" Type="String" />
         <asp:Parameter Name="Gender" Type="String" />
       </InsertParameters>
       <UpdateParameters>
         <asp:Parameter Name="Name" Type="String" />
         <asp:Parameter Name="Designation" Type="String" />
         <asp:Parameter DbType="Date" Name="JoiningDate" />
         <asp:Parameter Name="column1" Type="String" />
         <asp:Parameter Name="Gender" Type="String" />
         <asp:Parameter Name="EmpID" Type="String" />
       </UpdateParameters>
     </asp:SqlDataSource>
   </form>
=======
      <div>
        Name:
  <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
  <br /><br />

  1. What is .NET?<br />
  <asp:RadioButtonList ID="q1" runat="server">
      <asp:ListItem>Language</asp:ListItem>
      <asp:ListItem>Framework</asp:ListItem>
      <asp:ListItem>Database</asp:ListItem>
      <asp:ListItem>OS</asp:ListItem>
  </asp:RadioButtonList>

  2. C# is developed by?<br />
  <asp:RadioButtonList ID="q2" runat="server">

    <asp:ListItem>Google</asp:ListItem>
    <asp:ListItem>Microsoft</asp:ListItem>
    <asp:ListItem>Apple</asp:ListItem>
    <asp:ListItem>IBM</asp:ListItem>
  </asp:RadioButtonList>

  3. ASP.NET is used for?<br />
  <asp:RadioButtonList ID="q3" runat="server">
     <asp:ListItem>Web Development</asp:ListItem>
     <asp:ListItem>Game Dev</asp:ListItem>
     <asp:ListItem>AI</asp:ListItem>
     <asp:ListItem>Networking</asp:ListItem>
  </asp:RadioButtonList>

  4. ViewState is used for?<br />
  <asp:RadioButtonList ID="q4" runat="server">
     <asp:ListItem>Store data</asp:ListItem>
     <asp:ListItem>Design UI</asp:ListItem>
     <asp:ListItem>Compile code</asp:ListItem>
     <asp:ListItem>Debugging</asp:ListItem>
  </asp:RadioButtonList>

  5. Which is server control?<br />
  <asp:RadioButtonList ID="q5" runat="server">
     <asp:ListItem>TextBox</asp:ListItem>
     <asp:ListItem>Label</asp:ListItem>
     <asp:ListItem>Button</asp:ListItem>
     <asp:ListItem>All of the above</asp:ListItem>
  </asp:RadioButtonList>
  <br />
  <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" />
     </div>
  </form>
>>>>>>> 6e0208c999eb4c70fc25c7911604e78ad7f82fa6
</body>
</html>

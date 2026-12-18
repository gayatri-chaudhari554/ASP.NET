<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs"
Inherits="WebApplication2.WebForm1" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <title></title>
</head>
<body>
   <form id="form1" runat="server">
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
</body>
</html>

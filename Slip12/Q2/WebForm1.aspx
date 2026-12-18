<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs"
Inherits="WebApplication2.WebForm1" UnobtrusiveValidationMode="None" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <title></title>
</head>
<body>
   <form id="form1" runat="server">
     <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
DataKeyNames="Teacher_ID" DataSourceID="SqlDataSource1">
        <Columns>
          <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
          <asp:BoundField DataField="Teacher_ID" HeaderText="Teacher_ID" InsertVisible="False"
ReadOnly="True" SortExpression="Teacher_ID" />
          <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
          <asp:BoundField DataField="Designation" HeaderText="Designation"
SortExpression="Designation" />
          <asp:BoundField DataField="JoiningDate" HeaderText="JoiningDate"
SortExpression="JoiningDate" />
          <asp:BoundField DataField="MobileNo" HeaderText="MobileNo" SortExpression="MobileNo" />
          <asp:BoundField DataField="Gender" HeaderText="Gender" SortExpression="Gender" />
        </Columns>
     </asp:GridView><asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$
ConnectionStrings:TeacherConnectionString2 %>" DeleteCommand="DELETE FROM [Teachers] WHERE
[Teacher_ID] = @Teacher_ID" InsertCommand="INSERT INTO [Teachers] ([Name], [Designation],
[JoiningDate], [MobileNo], [Gender]) VALUES (@Name, @Designation, @JoiningDate, @MobileNo,
@Gender)" SelectCommand="SELECT * FROM [Teachers]" UpdateCommand="UPDATE [Teachers] SET

[Name] = @Name, [Designation] = @Designation, [JoiningDate] = @JoiningDate, [MobileNo] = @MobileNo,
[Gender] = @Gender WHERE [Teacher_ID] = @Teacher_ID">
      <DeleteParameters>
        <asp:Parameter Name="Teacher_ID" Type="Int32" />
      </DeleteParameters>
      <InsertParameters>
        <asp:Parameter Name="Name" Type="String" />
        <asp:Parameter Name="Designation" Type="String" />
        <asp:Parameter DbType="Date" Name="JoiningDate" />
        <asp:Parameter Name="MobileNo" Type="String" />
        <asp:Parameter Name="Gender" Type="String" />
      </InsertParameters>
      <UpdateParameters>
        <asp:Parameter Name="Name" Type="String" />
        <asp:Parameter Name="Designation" Type="String" />
        <asp:Parameter DbType="Date" Name="JoiningDate" />
        <asp:Parameter Name="MobileNo" Type="String" />
        <asp:Parameter Name="Gender" Type="String" />
        <asp:Parameter Name="Teacher_ID" Type="Int32" />
      </UpdateParameters>
    </asp:SqlDataSource>
  </form>
</body>
</html>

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
DataKeyNames="RollNo" DataSourceID="SqlDataSource2">
       <Columns>
         <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
         <asp:BoundField DataField="RollNo" HeaderText="RollNo" ReadOnly="True"
SortExpression="RollNo" />
         <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
         <asp:BoundField DataField="MobNo" HeaderText="MobNo" SortExpression="MobNo" />
         <asp:BoundField DataField="Addr" HeaderText="Addr" SortExpression="Addr" />
         <asp:BoundField DataField="Gender" HeaderText="Gender" SortExpression="Gender" />
       </Columns>
    </asp:GridView>

     <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$
ConnectionStrings:StudentConnectionString %>" DeleteCommand="DELETE FROM [Student_Table] WHERE
[RollNo] = @RollNo" InsertCommand="INSERT INTO [Student_Table] ([RollNo], [Name], [MobNo], [Addr],
[Gender]) VALUES (@RollNo, @Name, @MobNo, @Addr, @Gender)" ProviderName="<%$
ConnectionStrings:StudentConnectionString.ProviderName %>" SelectCommand="SELECT * FROM
[Student_Table]" UpdateCommand="UPDATE [Student_Table] SET [Name] = @Name, [MobNo] = @MobNo,
[Addr] = @Addr, [Gender] = @Gender WHERE [RollNo] = @RollNo">
       <DeleteParameters>
         <asp:Parameter Name="RollNo" Type="String" />
       </DeleteParameters>
       <InsertParameters>
         <asp:Parameter Name="RollNo" Type="String" />
         <asp:Parameter Name="Name" Type="String" />
         <asp:Parameter Name="MobNo" Type="String" />
         <asp:Parameter Name="Addr" Type="String" />
         <asp:Parameter Name="Gender" Type="String" />
       </InsertParameters>
       <UpdateParameters>
         <asp:Parameter Name="Name" Type="String" />
         <asp:Parameter Name="MobNo" Type="String" />
         <asp:Parameter Name="Addr" Type="String" />
         <asp:Parameter Name="Gender" Type="String" />
         <asp:Parameter Name="RollNo" Type="String" />
       </UpdateParameters>
     </asp:SqlDataSource>
  </form>
</body>
</html>

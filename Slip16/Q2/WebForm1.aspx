<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs"
Inherits="WebApplication2.WebForm1" UnobtrusiveValidationMode="None" %>
<!DOCTYPE html>
<html>
<head runat="server">
  <title>Student Registration Form</title>
</head>
<body>
  <form id="form1" runat="server">
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
DataKeyNames="Product_ID" DataSourceID="SqlDataSource1">
       <Columns>
         <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
         <asp:BoundField DataField="Product_ID" HeaderText="Product_ID" InsertVisible="False"
ReadOnly="True" SortExpression="Product_ID" />
         <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
         <asp:BoundField DataField="Price" HeaderText="Price" SortExpression="Price" />
         <asp:BoundField DataField="Quantity" HeaderText="Quantity" SortExpression="Quantity" />
       </Columns>
    </asp:GridView>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$
ConnectionStrings:ProductConnectionString %>" DeleteCommand="DELETE FROM [Product] WHERE
[Product_ID] = @Product_ID" InsertCommand="INSERT INTO [Product] ([Name], [Price], [Quantity])
VALUES (@Name, @Price, @Quantity)" ProviderName="<%$
ConnectionStrings:ProductConnectionString.ProviderName %>" SelectCommand="SELECT * FROM
[Product]" UpdateCommand="UPDATE [Product] SET [Name] = @Name, [Price] = @Price, [Quantity] =
@Quantity WHERE [Product_ID] = @Product_ID">
      <DeleteParameters>
         <asp:Parameter Name="Product_ID" Type="Int32" />
      </DeleteParameters>
      <InsertParameters>
         <asp:Parameter Name="Name" Type="String" />
         <asp:Parameter Name="Price" Type="Decimal" />
         <asp:Parameter Name="Quantity" Type="Int32" />
      </InsertParameters>
      <UpdateParameters>
         <asp:Parameter Name="Name" Type="String" />
         <asp:Parameter Name="Price" Type="Decimal" />
         <asp:Parameter Name="Quantity" Type="Int32" />
         <asp:Parameter Name="Product_ID" Type="Int32" />
      </UpdateParameters>
    </asp:SqlDataSource>
  </form>
</body>
</html>

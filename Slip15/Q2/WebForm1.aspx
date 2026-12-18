<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs"
Inherits="WebApplication2.WebForm1" UnobtrusiveValidationMode="None" %>
<!DOCTYPE html>
<html>
<head runat="server">
  <title>Student Registration Form</title>
</head>
<body>
<form id="form1" runat="server">
  <div style="width:400px;">
     <h2>Student Registration Form</h2>

     <asp:Label ID="lblName" runat="server" Text="Name:"></asp:Label><br />
     <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
     <asp:RequiredFieldValidator
       ID="rfvName"
       runat="server"
       ControlToValidate="txtName"
       ErrorMessage="Name is required"
       ForeColor="Red">
     </asp:RequiredFieldValidator>
     <br /><br />

    <asp:Label ID="lblAge" runat="server" Text="Age:"></asp:Label><br />
    <asp:TextBox ID="txtAge" runat="server"></asp:TextBox>
    <asp:RequiredFieldValidator
      ID="rfvAge"
      runat="server"
      ControlToValidate="txtAge"
      ErrorMessage="Age is required"
      ForeColor="Red">
    </asp:RequiredFieldValidator>

    <asp:RangeValidator
      ID="rvAge"
      runat="server"
      ControlToValidate="txtAge"
      MinimumValue="18"
      MaximumValue="30"
      Type="Integer"
      ErrorMessage="Age must be between 18 and 30"
      ForeColor="Red">
    </asp:RangeValidator>
    <br /><br />

    <asp:Label ID="lblEmail" runat="server" Text="Email:"></asp:Label><br />
    <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
    <asp:RequiredFieldValidator
      ID="rfvEmail"
      runat="server"
      ControlToValidate="txtEmail"
      ErrorMessage="Email is required"
      ForeColor="Red">
    </asp:RequiredFieldValidator>

    <asp:RegularExpressionValidator
      ID="revEmail"
      runat="server"
      ControlToValidate="txtEmail"
      ValidationExpression="^\w+@[a-zA-Z_]+?\.[a-zA-Z]{2,3}$"
      ErrorMessage="Invalid email format"
      ForeColor="Red">
    </asp:RegularExpressionValidator>
    <br /><br />

    <asp:Button ID="btnSubmit" runat="server" Text="Register" OnClick="btnSubmit_Click" style="height:
29px" />
    <br /><br />

    <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>

  </div>
</form>
</body>
</html>

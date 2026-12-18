<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs"
Inherits="Registration.WebForm1" UnobtrusiveValidationMode="None" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <title></title>
</head>
<body>
  <form id="form1" runat="server">
    <div>
       <h2>Registration Form</h2>

       <asp:Label ID="lblName" runat="server" Text="Full Name:" />
       <asp:TextBox ID="txtName" runat="server" />
       <asp:RequiredFieldValidator ID="rfvName" runat="server"
         ControlToValidate="txtName"
         ErrorMessage="Name is required"
         ForeColor="Red" />
       <br /><br />

      <asp:Label ID="lblEmail" runat="server" Text="Email:" />
      <asp:TextBox ID="txtEmail" runat="server" />
      <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
        ControlToValidate="txtEmail"
        ErrorMessage="Email is required"
        ForeColor="Red" />
      <asp:RegularExpressionValidator ID="revEmail" runat="server"
        ControlToValidate="txtEmail"
        ErrorMessage="Invalid Email"
        ValidationExpression="\w+@\w+\.\w+"
        ForeColor="Red" />
      <br /><br />

      <asp:Label ID="lblPassword" runat="server" Text="Password:" />
      <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" />
      <asp:RequiredFieldValidator ID="rfvPassword" runat="server"

        ControlToValidate="txtPassword"
        ErrorMessage="Password required"
        ForeColor="Red" />
      <br /><br />

      <asp:Label ID="lblConfirm" runat="server" Text="Confirm Password:" />
      <asp:TextBox ID="txtConfirm" runat="server" TextMode="Password" />
      <asp:CompareValidator ID="cvPassword" runat="server"
        ControlToCompare="txtPassword"
        ControlToValidate="txtConfirm"
        ErrorMessage="Passwords do not match"
        ForeColor="Red" />
      <br /><br />

      <asp:Label ID="lblGender" runat="server" Text="Gender:" />
      <asp:RadioButtonList ID="rblGender" runat="server">
        <asp:ListItem Text="Male" Value="Male" />
        <asp:ListItem Text="Female" Value="Female" />
      </asp:RadioButtonList>
      <br />

      <asp:Label ID="lblCountry" runat="server" Text="Country:" />
      <asp:DropDownList ID="ddlCountry" runat="server">
        <asp:ListItem Text="Select Country" Value="" />
        <asp:ListItem Text="India" Value="India" />
        <asp:ListItem Text="USA" Value="USA" />
        <asp:ListItem Text="UK" Value="UK" />
      </asp:DropDownList>
      <br /><br />

      <asp:Button ID="btnSubmit" runat="server" Text="Register" OnClick="btnSubmit_Click" />

      <br /><br />

      <asp:Label ID="lblMessage" runat="server" ForeColor="Green" />
    </div>
  </form>
</body>
</html>

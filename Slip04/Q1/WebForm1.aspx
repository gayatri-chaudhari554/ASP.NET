<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs"
Inherits="WebApplication2.WebForm1" UnobtrusiveValidationMode="None" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <title>Student Info</title>
  <style type="text/css">
     body { font-family: Arial, sans-serif; height: 100%; }
     table { width: 80%; margin: 20px auto; border-collapse: collapse; }
     td { padding: 8px; vertical-align: top; }
     input[type=text], input[type=password], select { width: 100%; padding: 6px; }
    .error { color: red; }
    .info { color: blue; }
  </style>
</head>
<body>
  <form id="form1" runat="server">
    <table>

       <tr>
          <td><asp:Label ID="Label1" runat="server" Text="User ID"></asp:Label></td>
          <td>
             <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
             <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
ControlToValidate="TextBox1"
               ErrorMessage="User ID is required" CssClass="error"
Display="Dynamic"></asp:RequiredFieldValidator>
             <asp:RangeValidator ID="RangeValidator1" runat="server" ControlToValidate="TextBox1"
               MinimumValue="1" MaximumValue="100" Type="Integer"
               ErrorMessage="Enter user id between 1 and 100" CssClass="error"
Display="Dynamic"></asp:RangeValidator>
          </td>
       </tr>

       <tr>
          <td><asp:Label ID="Label2" runat="server" Text="User Name"></asp:Label></td>
          <td>
             <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
             <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
ControlToValidate="TextBox2"
               ErrorMessage="Name is required" CssClass="error"
Display="Dynamic"></asp:RequiredFieldValidator>
             <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"
ControlToValidate="TextBox2"

              ValidationExpression="^[a-zA-Z\s]+$" ErrorMessage="Only letters are allowed"
CssClass="info" Display="Dynamic"></asp:RegularExpressionValidator>
         </td>
       </tr>

       <tr>
         <td><asp:Label ID="Label3" runat="server" Text="Email"></asp:Label></td>
         <td>
            <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidatorEmail" runat="server"
ControlToValidate="TextBox3"
              ErrorMessage="Email is required" CssClass="error"
Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server"
ControlToValidate="TextBox3"
              ValidationExpression="\w+([-+.'']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
              ErrorMessage="Enter a valid email address" CssClass="info"
Display="Dynamic"></asp:RegularExpressionValidator>
         </td>
       </tr>

       <tr>
         <td><asp:Label ID="Label4" runat="server" Text="Password"></asp:Label></td>
         <td>
            <asp:TextBox ID="TextBox4" runat="server" TextMode="Password"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidatorPassword" runat="server"
ControlToValidate="TextBox4"
              ErrorMessage="Password is required" CssClass="error"
Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server"
ControlToValidate="TextBox4"
              ValidationExpression="^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[@$!%*?&]).{8,}$"
              ErrorMessage="Password must be at least 8 characters, include uppercase, lowercase,
number, and special character"
              CssClass="info" Display="Dynamic"></asp:RegularExpressionValidator>
         </td>
       </tr>

       <tr>
         <td><asp:Label ID="Label5" runat="server" Text="Re-Type Password"></asp:Label></td>
         <td>
            <asp:TextBox ID="TextBox5" runat="server" TextMode="Password"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidatorRePassword" runat="server"
ControlToValidate="TextBox5"
              ErrorMessage="Please re-type your password" CssClass="error"
Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToCompare="TextBox4"
ControlToValidate="TextBox5"

               ErrorMessage="Passwords do not match" CssClass="info"
Display="Dynamic"></asp:CompareValidator>
         </td>
       </tr>

       <tr>
         <td><asp:Label ID="Label6" runat="server" Text="Age"></asp:Label></td>
         <td>
            <asp:TextBox ID="TextBox6" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidatorAge" runat="server"
ControlToValidate="TextBox6"
               ErrorMessage="Age is required" CssClass="error"
Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server"
ControlToValidate="TextBox6"
               ValidationExpression="^\d{1,3}$" ErrorMessage="Enter a valid numeric age" CssClass="info"
Display="Dynamic"></asp:RegularExpressionValidator>
         </td>
       </tr>

       <tr>
         <td>Gender</td>
         <td>
            <asp:RadioButtonList ID="RadioButtonList1" runat="server">
               <asp:ListItem Text="Male" Value="Male"></asp:ListItem>
               <asp:ListItem Text="Female" Value="Female"></asp:ListItem>
               <asp:ListItem Text="Other" Value="Other"></asp:ListItem>
            </asp:RadioButtonList>
            <asp:RequiredFieldValidator ID="RequiredFieldValidatorGender" runat="server"
               ControlToValidate="RadioButtonList1" InitialValue=""
               ErrorMessage="Please select your gender" CssClass="error"
Display="Dynamic"></asp:RequiredFieldValidator>
         </td>
       </tr>

       <tr>
         <td><asp:Label ID="Label7" runat="server" Text="City"></asp:Label></td>
         <td>
            <asp:DropDownList ID="DropDownList1" runat="server">
               <asp:ListItem Text="Select City" Value="" />
               <asp:ListItem>Sangamner</asp:ListItem>
               <asp:ListItem>Pune</asp:ListItem>
               <asp:ListItem>Nashik</asp:ListItem>
               <asp:ListItem>Mumbai</asp:ListItem>
            </asp:DropDownList>
            <asp:RequiredFieldValidator ID="RequiredFieldValidatorCity" runat="server"
               ControlToValidate="DropDownList1" InitialValue=""

 ErrorMessage="City selection is required" CssClass="error"
Display="Dynamic"></asp:RequiredFieldValidator>
         </td>
       </tr>

       <tr>
          <td colspan="2">
             <asp:Button ID="Button1" runat="server" Text="Submit" OnClick="Button1_Click" style="height:
29px" />
          </td>
       </tr>
    </table>
  </form>
</body>
</html>

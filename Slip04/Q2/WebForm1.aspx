<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs"
Inherits="WebApplication2.WebForm1" UnobtrusiveValidationMode="None" %>
 <!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <title>User Registration</title>
   <style type="text/css">
      body { font-family: Arial, sans-serif; padding: 20px; }
      table { width: 50%; margin: 0 auto; border-collapse: collapse; }
      td { padding: 10px; }
      input[type=text], input[type=password] { width: 100%; padding: 6px; }
     .error { color: red; }
     .info { color: blue; }
     .submit-btn { padding: 8px 16px; }
   </style>
</head>
<body>
   <form id="form1" runat="server">
     <table>

        <tr>
           <td>User ID</td>
           <td>
              <asp:TextBox ID="TextBoxUserID" runat="server"></asp:TextBox>
              <asp:RequiredFieldValidator ID="RequiredUserID" runat="server"
ControlToValidate="TextBoxUserID"
                ErrorMessage="User ID is required" CssClass="error"
Display="Dynamic"></asp:RequiredFieldValidator>
              <asp:RegularExpressionValidator ID="RegExUserID" runat="server"
ControlToValidate="TextBoxUserID"
                ValidationExpression="^(?=.*[A-Z])(?=.*\d).{7,20}$"
                ErrorMessage="User ID must be 7-20 chars, include 1 uppercase and 1 digit" CssClass="info"
Display="Dynamic"></asp:RegularExpressionValidator>
           </td>

       </tr>

       <tr>
         <td>Name</td>
         <td>
            <asp:TextBox ID="TextBoxName" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredName" runat="server"
ControlToValidate="TextBoxName"
              ErrorMessage="Name is required" CssClass="error"
Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="RegExName" runat="server"
ControlToValidate="TextBoxName"
              ValidationExpression="^[a-zA-Z\s]+$"
              ErrorMessage="Name can contain only letters" CssClass="info"
Display="Dynamic"></asp:RegularExpressionValidator>
         </td>
       </tr>

       <tr>
         <td>Password</td>
         <td>
            <asp:TextBox ID="TextBoxPassword" runat="server" TextMode="Password"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredPassword" runat="server"
ControlToValidate="TextBoxPassword"
              ErrorMessage="Password is required" CssClass="error"
Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="RegExPassword" runat="server"
ControlToValidate="TextBoxPassword"
              ValidationExpression="^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[@$!%*?&]).{8,}$"
              ErrorMessage="Password must be 8+ chars, include uppercase, lowercase, digit, special char"
              CssClass="info" Display="Dynamic"></asp:RegularExpressionValidator>
         </td>
       </tr>

       <tr>
         <td>Re-type Password</td>
         <td>
            <asp:TextBox ID="TextBoxRePassword" runat="server" TextMode="Password"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredRePassword" runat="server"
ControlToValidate="TextBoxRePassword"
              ErrorMessage="Please confirm your password" CssClass="error"
Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:CompareValidator ID="ComparePasswords" runat="server"
              ControlToCompare="TextBoxPassword" ControlToValidate="TextBoxRePassword"
              ErrorMessage="Passwords do not match" CssClass="info"
Display="Dynamic"></asp:CompareValidator>
         </td>
       </tr>

        <tr>
          <td>Age</td>
          <td>
             <asp:TextBox ID="TextBoxAge" runat="server"></asp:TextBox>
             <asp:RequiredFieldValidator ID="RequiredAge" runat="server" ControlToValidate="TextBoxAge"
               ErrorMessage="Age is required" CssClass="error"
Display="Dynamic"></asp:RequiredFieldValidator>
             <asp:RangeValidator ID="RangeAge" runat="server" ControlToValidate="TextBoxAge"
               MinimumValue="21" MaximumValue="30" Type="Integer"
               ErrorMessage="Age must be between 21 and 30" CssClass="info"
Display="Dynamic"></asp:RangeValidator>
          </td>
        </tr>

        <tr>
          <td>Email ID</td>
          <td>
             <asp:TextBox ID="TextBoxEmail" runat="server"></asp:TextBox>
             <asp:RequiredFieldValidator ID="RequiredEmail" runat="server"
ControlToValidate="TextBoxEmail"
               ErrorMessage="Email is required" CssClass="error"
Display="Dynamic"></asp:RequiredFieldValidator>
             <asp:RegularExpressionValidator ID="RegExEmail" runat="server"
ControlToValidate="TextBoxEmail"
               ValidationExpression="^\w+([-+.'']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$"
               ErrorMessage="Enter a valid email" CssClass="info"
Display="Dynamic"></asp:RegularExpressionValidator>
          </td>
        </tr>

        <tr>
          <td colspan="2" style="text-align:center;">
             <asp:Button ID="ButtonSubmit" runat="server" Text="Submit" CssClass="submit-btn"
OnClick="ButtonSubmit_Click" />
          </td>
        </tr>
    </table>
  </form>
</body>
</html>

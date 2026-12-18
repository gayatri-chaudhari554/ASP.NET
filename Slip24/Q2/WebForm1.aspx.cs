using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace Registration
{
  public partial class WebForm1 : System.Web.UI.Page
  {
    protected void Page_Load(object sender, EventArgs e)
    {
     }
     protected void btnSubmit_Click(object sender, EventArgs e)
     {
       if (Page.IsValid)
       {
          string name = txtName.Text;
          string email = txtEmail.Text;
          string gender = rblGender.SelectedValue;
          string country = ddlCountry.SelectedValue;
          lblMessage.Text = "Registration Successful! Welcome, " + name;
       }
     }
 }
}

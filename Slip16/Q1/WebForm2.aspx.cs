using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace WebApplication1
{
  public partial class WebForm2 : System.Web.UI.Page
  {
    protected void Page_Load(object sender, EventArgs e)
    {
       if (Session["Name"] != null)
          {
              lblName.Text = "Name: " + Session["Name"].ToString();
              lblAge.Text = "Age: " + Session["Age"].ToString();
              lblEmail.Text = "Email: " + Session["Email"].ToString();
          }
          else
          {
            lblName.Text = "No user information found!";
          }
      }
  }
}

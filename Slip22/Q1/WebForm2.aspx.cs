using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace UseSession
{
  public partial class WebForm2 : System.Web.UI.Page
  {
    protected void Page_Load(object sender, EventArgs e)
    {
       if (Session["Username"] != null)
       {
          lblMessage.Text = "Welcome, " + Session["Username"].ToString();
       }
       else
       {
          Response.Redirect("WebForm1.aspx");
       }
    }
    protected void btnLogout_Click(object sender, EventArgs e)
    {
       Session.Clear();
       Session.Abandon();

          Response.Redirect("WebForm1.aspx");
      }
  }
}

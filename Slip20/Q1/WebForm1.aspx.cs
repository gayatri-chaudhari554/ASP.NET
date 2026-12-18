using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace WebApplication1
{
   public partial class WebForm1 : System.Web.UI.Page
   {
      protected void Page_Load(object sender, EventArgs e)
     {
     }
      protected void btnSave_Click(object sender, EventArgs e)
     {
         Session["UserText"] = txtInput.Text;
        lblOutput.Text = "Text saved in session!";
     }
      protected void btnShow_Click(object sender, EventArgs e)
     {

          if (Session["UserText"] != null)
          {
             lblOutput.Text = "Last session text: " + Session["UserText"].ToString();
          }
          else
          {
             lblOutput.Text = "No data found in session!";
          }
      }
  }
}

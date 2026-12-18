using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace QueryString
{
  public partial class WebForm1 : System.Web.UI.Page
  {
     protected void Page_Load(object sender, EventArgs e)
    {
       if (!IsPostBack)
       {
          Label2.Text = "First Time Page Load";
          ViewState["ClickCounter"] = 0;
       }
       else
       {
          Label2.Text = "After Postback";
       }
    }
     protected void Button1_Click(object sender, EventArgs e)
      {
          int clickCounter = Convert.ToInt32(ViewState["ClickCounter"]) + 1;
          ViewState["ClickCounter"] = clickCounter;

          Label1.Text = "Button clicked " + clickCounter + " times.";
      }
      protected void Button2_Click(object sender, EventArgs e)
      {
        int clickCounter = Convert.ToInt32(ViewState["ClickCounter"]);
        Response.Redirect("Second.aspx?count=" + clickCounter);
      }
  }
}

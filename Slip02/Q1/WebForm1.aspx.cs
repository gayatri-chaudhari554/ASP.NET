using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
<<<<<<< HEAD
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
=======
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
>>>>>>> 6e0208c999eb4c70fc25c7911604e78ad7f82fa6
      }
  }
}

using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace QueryString
{
  public partial class Second : System.Web.UI.Page
  {
     protected void Page_Load(object sender, EventArgs e)
    {
       if (Request.QueryString["count"] != null)
       {
          Label1.Text = "Count from QueryString: " + Request.QueryString["count"];
       }
    }
  }
}

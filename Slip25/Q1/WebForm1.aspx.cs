using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace WebApplication2
{
public partial class WebForm1 : System.Web.UI.Page
  {

          protected void Page_Load(object sender, EventArgs e)
          {
          }
          protected void btnSelected_Click(object sender, EventArgs e)
          {
             TextBox1.Text = "";
             foreach (ListItem item in ListBox1.Items)
             {
               if (item.Selected)
               {
                  TextBox1.Text += item.Text + Environment.NewLine;
               }
             }
          }
          protected void btnAll_Click(object sender, EventArgs e)
          {
           TextBox1.Text = "";
             foreach (ListItem item in ListBox1.Items)
             {
               TextBox1.Text += item.Text + Environment.NewLine;
             }
      }
  }
}

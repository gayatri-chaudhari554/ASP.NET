using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace QuizProgram
{
  public partial class WebForm1 : System.Web.UI.Page
 {
     protected void Page_Load(object sender, EventArgs e)
     {
     }
     protected void btnSubmit_Click(object sender, EventArgs e)
     {
       int score = 0;
       if (q1.SelectedIndex == 1) score++;
       if (q2.SelectedIndex == 1) score++;
       if (q3.SelectedIndex == 0) score++;
       if (q4.SelectedIndex == 0) score++;
       if (q5.SelectedIndex == 3) score++;
       string name = txtName.Text;
       Response.Redirect("Result.aspx?name=" + name + "&score=" + score);
     }
 }
}

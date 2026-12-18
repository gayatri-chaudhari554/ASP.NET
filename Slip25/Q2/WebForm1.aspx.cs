using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace VotingApp25
{
    public partial class WebForm1 : System.Web.UI.Page
    {
      static int good = 0;
      static int satisfactory = 0;
      static int bad = 0;
      protected void Page_Load(object sender, EventArgs e)
      {
  }
      protected void btnVote_Click(object sender, EventArgs e)
      {

         if (rblVote.SelectedValue == "")
         {
            lblResult.Text = "Please select an option!";
             return;
         }
         if (rblVote.SelectedValue == "Good")
            good++;
         else if (rblVote.SelectedValue == "Satisfactory")
            satisfactory++;
         else if (rblVote.SelectedValue == "Bad")
            bad++;
         int total = good + satisfactory + bad;
         double goodPer = (good * 100.0) / total;
         double satPer = (satisfactory * 100.0) / total;
         double badPer = (bad * 100.0) / total;
         lblResult.Text =
            "Good: " + goodPer.ToString("0.00") + "%<br/>" +
            "Satisfactory: " + satPer.ToString("0.00") + "%<br/>" +
            "Bad: " + badPer.ToString("0.00") + "%";
     }
 }
}

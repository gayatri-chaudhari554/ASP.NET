using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;
namespace WebApplication2
{
   public partial class WebForm1 : System.Web.UI.Page
   {
     protected void Page_Load(object sender, EventArgs e)
     {
  }
protected void btnUpload_Click(object sender, EventArgs e)
      {
          if (FileUpload1.HasFile)
          {
             try
             {
                string folderPath = Server.MapPath("~/Uploads/");
                if (!Directory.Exists(folderPath))
                {
                   Directory.CreateDirectory(folderPath);
                }
                string filePath = folderPath + FileUpload1.FileName;
                FileUpload1.SaveAs(filePath);
                lblMessage.Text = "File uploaded successfully!";
             }
             catch (Exception ex)
             {
                lblMessage.Text = "Error: " + ex.Message;
             }
          }
          else
          {
             lblMessage.Text = "Please select a file to upload.";
          }
      }
      protected void Calendar1_SelectionChanged(object sender, EventArgs e)
      {
        lblDate.Text = "Selected Date: " + Calendar1.SelectedDate.ToString("dd/MM/yyyy");
      }
  }
}

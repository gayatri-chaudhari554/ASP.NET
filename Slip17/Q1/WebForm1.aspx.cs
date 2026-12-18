using System;
using System.Collections.Generic;
using System.Data;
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
       if (!IsPostBack)
       {
          ShowFiles();
       }
    }
     private void ShowFiles()
    {
       string folderPath = Server.MapPath("~/Files_1/");
       if (!Directory.Exists(folderPath))
       {

            Directory.CreateDirectory(folderPath);
          }
          DataTable dt = new DataTable();
          dt.Columns.Add("File Name");
          dt.Columns.Add("Extension");
          dt.Columns.Add("Size (KB)");
          string[] files = Directory.GetFiles(folderPath);
          foreach (string file in files)
          {
             FileInfo fi = new FileInfo(file);

            dt.Rows.Add(
               fi.Name,
               fi.Extension,
               (fi.Length / 1024).ToString()
            );
          }
          GridView1.DataSource = dt;
          GridView1.DataBind();
      }
  }
}

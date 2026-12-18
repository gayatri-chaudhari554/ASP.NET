using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace TeacherSlip6
{
  public partial class WebForm1 : System.Web.UI.Page
  {
    SqlConnection con = new SqlConnection("Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=TeacherDB;Integrated Security=True");
    protected void Page_Load(object sender, EventArgs e)
    {
       if (!IsPostBack)
       {
          BindGrid();
       }
    }
       protected void btnAdd_Click(object sender, EventArgs e)
       {
       con.Open();
       SqlCommand cmd = new SqlCommand(
       "INSERT INTO Teachers(Name, Subject, Salary, Experience) VALUES(@Name, @Subject, @Salary, @Exp)", con);
       cmd.Parameters.AddWithValue("@Name", txtName.Text);
       cmd.Parameters.AddWithValue("@Subject", txtSubject.Text);
       cmd.Parameters.AddWithValue("@Salary", txtSalary.Text);
       cmd.Parameters.AddWithValue("@Exp", txtExp.Text);
       cmd.ExecuteNonQuery();
       con.Close();
       lblMsg.Text = "Teacher Added Successfully!";
      ClearFields();
       BindGrid();
    }
    private void BindGrid()
    {
       con.Open();
       SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Teachers", con);
       DataTable dt = new DataTable();
       da.Fill(dt);
       con.Close();

      GridView1.DataSource = dt;

       GridView1.DataBind();
     }
     private void ClearFields()
     {
       txtName.Text = "";
       txtSubject.Text = "";
       txtSalary.Text = "";
       txtExp.Text = "";
     }
 }
}

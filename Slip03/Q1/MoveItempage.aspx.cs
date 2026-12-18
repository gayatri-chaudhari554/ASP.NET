using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace Listboxmoveitem
{
  public partial class MoveItempage : System.Web.UI.Page
  {
    protected void Page_Load(object sender, EventArgs e)
    {
       if (!IsPostBack)
       {

            lstSource.Items.Add(new ListItem("Apple", "1"));
            lstSource.Items.Add(new ListItem("Banana", "2"));
            lstSource.Items.Add(new ListItem("Orange", "3"));
            lstSource.Items.Add(new ListItem("Grape", "4"));
            lstSource.Items.Add(new ListItem("Mango", "5"));
        }
      }
      protected void btnMoveRight_Click(object sender, EventArgs e)
      {
        MoveSelectedItems(lstSource, lstDestination);
      }

      protected void btnMoveLeft_Click(object sender, EventArgs e)
      {
        MoveSelectedItems(lstDestination, lstSource);
      }
      private void MoveSelectedItems(ListBox source, ListBox destination)
      {
        if (source.SelectedIndex == -1)
        {
           lblMessage.Text = "Please select at least one item to move.";
            return;
        }

        lblMessage.Text = string.Empty;
        List<ListItem> itemsToMove = new List<ListItem>();
        foreach (ListItem item in source.Items)
        {
           if (item.Selected)
           {
               itemsToMove.Add(item);
           }
        }
        foreach (ListItem item in itemsToMove)
        {
           item.Selected = false;
           destination.Items.Add(item);
           source.Items.Remove(item);
        }
      }
      protected void lstSource_SelectedIndexChanged(object sender, EventArgs e)
      {
      }
  }
}

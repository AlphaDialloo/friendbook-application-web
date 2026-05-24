using System;
using System.Web.UI;

namespace FriendbookProject
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] != null)
            {
            }
        }
    }
}
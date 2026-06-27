using System;
using System.Web;

namespace Waingankars
{
    public class BasePage : System.Web.UI.Page
    {
        protected virtual void Page_Load(object sender, EventArgs e)
        {
            if (!User.Identity.IsAuthenticated)
                Response.Redirect("Login.aspx?ReturnUrl=" +
                    VirtualPathUtility.GetFileName(Request.FilePath) +
                    Request.Url.Query);
        }
    }
}

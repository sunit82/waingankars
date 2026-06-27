using System;
using System.Web.Security;

namespace Waingankars
{
    public partial class ChatRoom : BasePage
    {
        protected override void Page_Load(object sender, EventArgs e)
        {
            base.Page_Load(sender, e);
            DateTime dtNow;
            if (Session["LoggedInTime"] == null)
                dtNow = DateTime.Now;
            else
                dtNow = (DateTime)Session["LoggedInTime"];

            MembershipUser objUser = Membership.GetUser(User.Identity.Name);
            Xaml1.InitParameters = "userid=" + objUser.ProviderUserKey +
                ",username=" + User.Identity.Name +
                ",LoginTime=" + dtNow.Ticks.ToString() +
                ",RawURL=" + Request.RawUrl;
                

            
        }
    }
}

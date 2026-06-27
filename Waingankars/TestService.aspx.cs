using System;
using System.Collections.Generic;
using System.Web.UI.WebControls;

namespace Waingankars
{
    public partial class TestService : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                DateTime dtNow = DateTime.Now;
                txtDay.Text = dtNow.Day.ToString();
                txtMonth.Text = dtNow.Month.ToString();
                txtYear.Text = dtNow.Year.ToString();
                txtHour.Text = dtNow.Hour.ToString();
                txtMinute.Text = dtNow.Minute.ToString();
                txtSecond.Text = dtNow.Second.ToString();

            }
        }

        protected void btnTest_Click(object sender, EventArgs e)
        {
            ChatService obj = new ChatService();
            DateTime dtJoined = new DateTime(Convert.ToInt32(txtYear.Text),
                Convert.ToInt32(txtMonth.Text),
                Convert.ToInt32(txtDay.Text),
                Convert.ToInt32(txtHour.Text),
                Convert.ToInt32(txtMinute.Text),
                Convert.ToInt32(txtSecond.Text));
            List<MessageContract> lstMC = obj.GetMessages(Convert.ToInt32(txtMessageID.Text),
                Convert.ToInt32(txtRoomID.Text),dtJoined);
            foreach (MessageContract m in lstMC)
            {
                lstMessages.Items.Add(new ListItem(m.MessageID.ToString()  + "_" + m.Text ));
            }
        }
    }
}

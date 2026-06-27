using System;
using System.Text;
using Google.GData.Calendar;
using Google.GData.Client;
using Google.GData.Extensions;
using SAWDAL;

namespace Waingankars
{
    public partial class Calendar : BasePage
    {
        //http://www.google.com/calendar/feeds/kffh7sc08sk36nmd0te9vnpa84%40group.calendar.google.com/public/basic
        string myCalURL = "http://www.google.com/calendar/feeds/f8itnnbjuto023g7avm35qvvfg%40group.calendar.google.com/private-62285a5ce542a3ad9046f90cc6b5bdbe/full-noattendees";
        string genericURL = "http://www.google.com/calendar/feeds/f8itnnbjuto023g7avm35qvvfg@group.calendar.google.com/private/full";
        string genericURLiCal = "http://www.google.com/calendar/ical/f8itnnbjuto023g7avm35qvvfg%40group.calendar.google.com/private/full.ics";
        string genericURLDef = "http://www.google.com/calendar/feeds/default/private/full";
        protected override void Page_Load(object sender, EventArgs e)
        {
            base.Page_Load(sender, e);
            
            try
            {
                generateICDialogScript();                

            }
            catch (Exception ex)
            {
                 
            }
        }

        public void generateICDialogScript()
        {
            string sObjId = "object1";
            StringBuilder sb = new StringBuilder();
            sb.Append(Environment.NewLine + "<script type='text/javascript' ");
            sb.Append("language='javascript'>" + Environment.NewLine);

            sb.Append("function initCommentsDlg() {" + Environment.NewLine);
            sb.Append("AddEvent = new YAHOO.widget.Panel('" + sObjId + "', {width:'450px' ,fixedcenter:true, iframe:false, close:false, visible:false, draggable:false, modal:true, effect:{effect:YAHOO.widget.ContainerEffect.FADE, duration:0.25}} );");
            sb.Append("AddEvent.render();" + Environment.NewLine);
            sb.Append("}" + Environment.NewLine);

            sb.Append("YAHOO.util.Event.onAvailable('" + sObjId + "', initCommentsDlg);" + Environment.NewLine);
            sb.Append("</script>" + Environment.NewLine);

            if (!this.Page.ClientScript.IsClientScriptBlockRegistered("AddEventScript"))
                this.Page.ClientScript.RegisterClientScriptBlock(this.GetType(), "AddEventScript", sb.ToString());
        }

        protected void btnAddEvent_Click(object sender, EventArgs e)
        {
            CalendarService calendar = new CalendarService("Waingankars");                
            calendar.setUserCredentials("sawinfotech",SAWDB.getSAWPassCode("waingankars"));
                       
            Google.GData.Calendar.EventEntry newEvent = new Google.GData.Calendar.EventEntry();
            newEvent.Authors.Add(new AtomPerson(AtomPersonType.Author,"SAW"));
            newEvent.Title.Text = txtTitle.Text;
            newEvent.Content.Content = txtDescription.Text;

            When times = new When();
            times.AllDay = true;
            times.StartTime = Convert.ToDateTime(txtWhen.Text.Trim());

            Recurrence recurr = new Recurrence();
            
            DateTime dt = Convert.ToDateTime(txtWhen.Text.Trim());
            DateTime dtNextDay = dt.AddDays(1);
            newEvent.Times.Add(times);
            Google.GData.Calendar.EventEntry atmEntry = calendar.Insert(new Uri(genericURL), newEvent);
            switch (ddlRepeats.SelectedValue)
            {
                case "0":

                    break;
                case "1":
                    recurr.Value = "DTSTART;VALUE=DATE:" + dt.Year.ToString() + dt.Month.ToString("00") + dt.Day.ToString("00") +
                        "\r\nDTEND;VALUE=DATE:" + dtNextDay.Year.ToString() + dtNextDay.Month.ToString("00") + dtNextDay.Day.ToString("00") +
                        "\r\nRRULE:FREQ=YEARLY;WKST=SU\r\nBEGIN:VTIMEZONE\r\nTZID:Asia/Calcutta\r\nX-LIC-LOCATION:Asia/Calcutta\r\nBEGIN:STANDARD\r\nTZOFFSETFROM:+0530\r\nTZOFFSETTO:+0530\r\nTZNAME:IST\r\nDTSTART:19700101T000000\r\nEND:STANDARD\r\nEND:VTIMEZONE";
                    atmEntry.Recurrence = recurr;
                    atmEntry.Update();
                    break;
            }
        }
    }
}

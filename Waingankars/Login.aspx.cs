using System;
using System.Collections.Generic;
using System.Web.Security;
using System.Data;
using System.Data.SqlClient;
using SAWDAL;
using Google.GData.Calendar;
using Google.GData.Client;

namespace Waingankars
{
    public partial class Login : System.Web.UI.Page
    {
        string genericURL = "http://www.google.com/calendar/feeds/f8itnnbjuto023g7avm35qvvfg@group.calendar.google.com/private/full";

        protected void Page_Load(object sender, EventArgs e)
        {
            lblMessage.Text = "";
            if (Request["exit"] != null && !Page.IsPostBack)
            {   
                //FormsAuthentication.SignOut();            
            }
            
            if (Request["access"] != null && !Page.IsPostBack)
            {
                lblMessage.Text = "User does not have access to Waingankars";
                
            }
            if (User.Identity.IsAuthenticated)
            {
                MultiView1.ActiveViewIndex = 1;
                if(!Page.IsPostBack)
                {
                    getAlbumbs();
                    getEvents();
                }

            }
            else
            {
                MultiView1.ActiveViewIndex = 0;
            }
        }

        protected void Login1_LoggedIn(object sender, EventArgs e)
        {
            if (Roles.IsUserInRole(Login1.UserName, "Waingankars"))
            {
                Session["LoggedInTime"] = DateTime.Now;
                if (Request["ReturnUrl"] != null)
                {
                    if (Request["ReturnUrl"].ToString() != "")
                    {
                        Response.Redirect(Request["ReturnUrl"].ToString());
                    }

                }
                else
                    Response.Redirect("Login.aspx");                
            }
            else
            {
                FormsAuthentication.SignOut();
                Response.Redirect("Login.aspx?access=1") ;               
            }            
        }

        private void getAlbumbs()
        {
            List<SqlParameter> lstParams = new List<SqlParameter>();
            DataSet ds = SAWDB.GetDataset("SAW_getHomeInfo", CommandType.StoredProcedure, lstParams);
            DataList1.DataSource = ds.Tables[0];
            DataList1.DataBind();
            DataList2.DataSource = ds.Tables[1];
            DataList2.DataBind();
        }

        private void getEvents()
        {
            CalendarService calendar = new CalendarService("Waingankars");
            calendar.setUserCredentials("sawinfotech", SAWDB.getSAWPassCode("waingankars"));
            DataTable dtEvents = new DataTable();

            EventQuery calQuery = new EventQuery();
            calQuery.Uri = new Uri(genericURL);

            DataTable dt = new DataTable();
            dt.Columns.Add("Title");
            dt.Columns.Add("EventDate",DateTime.Now.Date.GetType());
            dt.Columns.Add("Description");
            int intEventCount = 0;
            Google.GData.Calendar.EventFeed calFeed;
            try
            {
                calFeed = calendar.Query(calQuery);
            }
            catch (Exception)
            {
                calFeed = null;
            }
            if(calFeed != null)
            {
                foreach (AtomEntry ae in calFeed.Entries)
                {
                    Google.GData.Calendar.EventEntry evt = (Google.GData.Calendar.EventEntry)ae;
                    if (evt.Recurrence == null)
                    {
                        if (evt.Times[0].StartTime >= DateTime.Now.Date)
                        {
                            DataRow dr = dt.NewRow();
                            dr["Title"] = evt.Title.Text;
                            dr["Description"] = evt.Content.Content;
                            dr["EventDate"] = evt.Times[0].StartTime;
                            dt.Rows.Add(dr);
                            intEventCount++;
                        }
                    }
                    else
                    {

                        //"DTSTART;VALUE=DATE:20101017\r\nDTEND;VALUE=DATE:20101018\r\nRRULE:FREQ=YEARLY;WKST=SU"
                        string retValue = getTagValue(evt.Recurrence.Value, "DTSTART");
                        DataRow dr = dt.NewRow();
                        dr["Title"] = evt.Title.Text;
                        dr["Description"] = evt.Content.Content;
                        DateTime dtOccur = Convert.ToDateTime(retValue);
                        DateTime dtThisYear = new DateTime(DateTime.Now.Year, dtOccur.Month, dtOccur.Day);
                        if (dtThisYear < DateTime.Now.Date)
                        {
                            dtThisYear = dtThisYear.AddYears(1);
                        }
                        dr["EventDate"] = dtThisYear.Date.ToShortDateString();
                        dt.Rows.Add(dr);
                        intEventCount++;
                    }
                }
                DataView dv = new DataView(dt, "", "EventDate", DataViewRowState.CurrentRows);
                dt = dv.ToTable();
                dtEvents = dt.Clone();
                for (int i = 0; i < 5; i++)
                {
                    dtEvents.ImportRow(dt.Rows[i]);
                }
            }           
            
            GridView1.DataSource = dtEvents;
            GridView1.DataBind();
        }

        private string getTagValue(string recurrValue, string tagNames)
        {
            try
            {
                int startInd, endInd;
                startInd = recurrValue.IndexOf(tagNames);
                if (startInd >= 0)
                {
                    endInd = recurrValue.IndexOf("\r\n", startInd);
                    string datePart = recurrValue.Remove(endInd);
                    datePart = datePart.Substring(startInd);
                    datePart = datePart.Replace("DTSTART;VALUE=DATE:", "");
                    if (datePart.Length == 8)
                    {
                        return datePart.Substring(4,2) + "/" + datePart.Substring(6,2) + "/" + datePart.Substring(0,4);
                    }
                    else
                        return "";
                }
                return "";
            }
            catch (Exception ex)
            {
                return "";
            }
        }

    }
}

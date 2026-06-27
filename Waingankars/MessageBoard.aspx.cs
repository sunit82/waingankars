using System;
using System.Collections.Generic;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;
using System.Data;
using System.Data.SqlClient;
using SAWDAL;

namespace Waingankars
{
    public partial class MessageBoard : BasePage
    {
        protected override void Page_Load(object sender, EventArgs e)
        {
            base.Page_Load(sender, e);
            getMessages(); 
        }

        protected void btnAddScrap_Click(object sender, EventArgs e)
        {
            List<SqlParameter> lstParams = new List<SqlParameter>();            
            lstParams.Add(new SqlParameter("@UserID", User.Identity.Name));
            lstParams.Add(new SqlParameter("@Message", txtScraps.Text));

            int intCnt = SAWDB.Excecute("SAW_insMessageBoard", CommandType.StoredProcedure, lstParams);
            if (intCnt > 0)
            {
                getMessages();
                txtScraps.Text = "";
            }
            else
            {

            }
        }

        private void getMessages()
        {
            List<SqlParameter> lstParams = new List<SqlParameter>();
            DataSet ds = SAWDB.GetDataset("SAW_getMessageBoard", CommandType.StoredProcedure, lstParams);
            DataList1.DataSource = ds;
            DataList1.DataBind();
        }

        protected void DataList1_ItemDataBound(object sender, DataListItemEventArgs e)
        {
            HtmlGenericControl imgDiv = (HtmlGenericControl)e.Item.FindControl("imgContainer");
            if (imgDiv != null)
            {
                ImageButton delImage = (ImageButton)e.Item.FindControl("icoDelete");
                delImage.Style.Add("visibility", "hidden");
                delImage.ID = delImage.ID + ((DataRowView)e.Item.DataItem)["MessageID"].ToString();
                if (((DataRowView)e.Item.DataItem)["UserID"].ToString() == Page.User.Identity.Name || User.IsInRole("Administrator"))
                {
                    imgDiv.Attributes.Add("onmouseover", "ShowAlbumDelete('" + delImage.ClientID + "');");
                    imgDiv.Attributes.Add("onmouseout", "HideAlbumDelete('" + delImage.ClientID + "');");
                    delImage.Click += new System.Web.UI.ImageClickEventHandler(delImage_Click);

                    delImage.CommandArgument = ((DataRowView)e.Item.DataItem)["MessageID"].ToString();
                }
            }
        }

        void delImage_Click(object sender, System.Web.UI.ImageClickEventArgs e)
        {
            ImageButton delImage = (ImageButton)sender;
            List<SqlParameter> lstParams = new List<SqlParameter>();
            lstParams.Add(new SqlParameter("@MessageID", delImage.CommandArgument));
            int cnt = SAWDB.Excecute("SAW_delMessageBoard", CommandType.StoredProcedure, lstParams);
            if (cnt > 0)
            {
                getMessages();
            }
        }
    }
}

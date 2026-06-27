using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.Services;

namespace Waingankars
{
    /// <summary>
    /// Summary description for ChatService
    /// </summary>
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    // To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
    // [System.Web.Script.Services.ScriptService]
    public class ChatService : System.Web.Services.WebService
    {
        [WebMethod]
        public void InsertMessage(int roomID, Guid userID, Guid? toUserID, string messageText, string color)
        {
            Message message = new Message();
            message.RoomID = roomID;
            message.UserID = userID;
            message.ToUserID = toUserID;
            message.Text = messageText;
            message.Color = color;
            message.TimeStamp = DateTime.Now;

            LinqChatDataContext db = new LinqChatDataContext();
            db.Messages.InsertOnSubmit(message);

            try
            {
                db.SubmitChanges();
            }
            catch (Exception)
            {
                throw;
            }
        }

        [WebMethod]
        public List<MessageContract> GetMessages(int messageID, int roomID, DateTime timeUserJoined)
        {
            LinqChatDataContext db = new LinqChatDataContext();

            var messages = (from m in db.Messages
                            where m.RoomID == roomID &&
                            m.MessageID > messageID &&
                            m.TimeStamp >= timeUserJoined.AddSeconds(1)
                            orderby m.TimeStamp ascending
                            select new { m.MessageID, m.Text, m.aspnet_User.UserName, m.TimeStamp, m.Color });

            List<MessageContract> messageContracts = new List<MessageContract>();

            foreach (var message in messages)
            {
                MessageContract messageContract = new MessageContract();
                messageContract.MessageID = message.MessageID;
                messageContract.Text = message.Text;
                messageContract.UserName = Convert.ToString(message.UserName);
                messageContract.Color = message.Color;
                messageContracts.Add(messageContract);
            }

            return messageContracts;
        }

        [WebMethod]
        public List<UserContract> GetUsers(int roomID, Guid userID)
        {
            LinqChatDataContext db = new LinqChatDataContext();

            // let's check if this authenticated user exist in the
            // LoggedInUser table (means user is logged-in to this room)
            var user = (from u in db.LoggedInUsers
                        where u.UserID == userID
                        && u.RoomID == roomID
                        select u).SingleOrDefault();

            // if user does not exist in the LoggedInUser table
            // then let's add/insert the user to the table
            if (user == null)
            {
                LoggedInUser loggedInUser = new LoggedInUser();
                loggedInUser.UserID = userID;
                loggedInUser.RoomID = roomID;
                db.LoggedInUsers.InsertOnSubmit(loggedInUser);
                db.SubmitChanges();
            }

            // get all logged in users to this room
            var loggedInUsers = from l in db.LoggedInUsers
                                where l.RoomID == roomID
                                orderby l.UserID ascending
                                select new { l.aspnet_User.UserName };

            List<UserContract> userContracts = new List<UserContract>();

            foreach (var loggedInUser in loggedInUsers)
            {
                UserContract userContract = new UserContract();
                userContract.UserName = loggedInUser.UserName;
                userContracts.Add(userContract);
            }

            return userContracts;
        }

        [WebMethod]
        public Guid UserExist(string username, string password)
        {
            Guid userID = new Guid();

            LinqChatDataContext db = new LinqChatDataContext();

            var user = (from u in db.aspnet_Users
                        join
                            m in db.aspnet_Memberships on u.UserId equals m.UserId
                        where u.UserName == username
                        //&& m.Password == password
                        select new { u.UserId }).SingleOrDefault();

            if (user != null)
                userID = new Guid(user.UserId.ToString());

            return userID;
        }

        [WebMethod]
        public void LogOutUser(Guid userID, int roomID, string username)
        {
            // log out the user by deleting from the LoggedInUser table
            LinqChatDataContext db = new LinqChatDataContext();

            var loggedInUser = (from l in db.LoggedInUsers
                                where l.UserID == userID
                                && l.RoomID == roomID
                                select l).SingleOrDefault();

            db.LoggedInUsers.DeleteOnSubmit(loggedInUser);
            db.SubmitChanges();

            // insert user "left the room" text
            Message message = new Message();
            message.RoomID = roomID;
            message.UserID = userID;
            message.ToUserID = null;
            message.Text = username + " left the room.";
            message.Color = "Gray";
            message.TimeStamp = DateTime.Now;

            db.Messages.InsertOnSubmit(message);
            db.SubmitChanges();
        }

    }
}

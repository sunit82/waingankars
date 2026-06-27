using System;
using System.Collections.Generic;
using System.Runtime.Serialization;
using System.ServiceModel;

namespace Waingankars
{
    [ServiceContract]
    public interface IChatService
    {
        [OperationContract]
        Guid UserExist(string username, string password);

        [OperationContract]
        List<MessageContract> GetMessages(int messageID, int roomID, DateTime timeUserJoined);

        [OperationContract]
        void InsertMessage(int roomID, Guid userID, Guid? toUserID, string messageText, string color);

        [OperationContract]
        List<UserContract> GetUsers(int roomID, Guid userID);

        [OperationContract]
        void LogOutUser(Guid userID, int roomID, string username);
    }

    [DataContract]
    public class MessageContract
    {
        [DataMember]
        public int MessageID;

        [DataMember]
        public string Text;

        [DataMember]
        public string UserName;

        [DataMember]
        public string Color;
    }

    [DataContract]
    public class UserContract
    {
        [DataMember]
        public int UserID;

        [DataMember]
        public string UserName;
    }
}

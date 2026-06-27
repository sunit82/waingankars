<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="TestService.aspx.cs" Inherits="Waingankars.TestService" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    MessageID:<asp:TextBox ID="txtMessageID" runat="server" Width="50px"></asp:TextBox>
    , RoomID:<asp:TextBox ID="txtRoomID" runat="server" Width="50px"></asp:TextBox>
    , DateTime:<asp:TextBox ID="txtDay" runat="server" Width="30px"></asp:TextBox>
    /<asp:TextBox ID="txtMonth" runat="server" Width="30px"></asp:TextBox>
    /<asp:TextBox ID="txtYear" runat="server" Width="30px"></asp:TextBox>
    _<asp:TextBox ID="txtHour" runat="server" Width="30px"></asp:TextBox>
    :<asp:TextBox ID="txtMinute" runat="server" Width="30px"></asp:TextBox>
    :<asp:TextBox ID="txtSecond" runat="server" Width="30px"></asp:TextBox>
    <br />
    <asp:Button ID="btnTest" runat="server" Text="Test" onclick="btnTest_Click" />
    <br />
    <br />
    <asp:ListBox ID="lstMessages" runat="server" Width="421px"></asp:ListBox>
    <br />
    <br />
    <br />
</asp:Content>

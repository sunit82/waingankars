<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="ChatRoom.aspx.cs" Inherits="Waingankars.ChatRoom" %>

<%@ Register Assembly="System.Web.Silverlight" Namespace="System.Web.UI.SilverlightControls"
    TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div  style="height:100%;">
        <asp:Silverlight ID="Xaml1" runat="server" Source="~/ClientBin/Wkars.xap" MinimumVersion="2.0.31005.0" Width="100%" Height="400px"  />
    </div>
</asp:Content>

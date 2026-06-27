<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="SiteMap.aspx.cs" Inherits="Waingankars.SiteMap" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <asp:TreeView ID="TreeView1" runat="server" DataSourceID="SiteMapDataSource1">
    </asp:TreeView>
    <asp:SiteMapDataSource StartingNodeUrl="~/Login.aspx" ID="SiteMapDataSource1" 
        runat="server" />
</asp:Content>

<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true"
    CodeBehind="Photos.aspx.cs" Inherits="Waingankars.Photos" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <script language="javascript" type="text/javascript">
        function ShowAlbumDelete(imgClientID) {
            var delICO = document.getElementById(imgClientID);
            delICO.style.visibility = 'visible';

        }
        function HideAlbumDelete(imgClientID) {
            var delICO = document.getElementById(imgClientID);
            delICO.style.visibility = 'hidden';

        }
        function ConfirmDelete() {
            var where_to = confirm("Are you sure you want to delete this Album?");
            if (where_to == true) {
                return true;
            }
            else {
                return false;
            }
        }

    </script>
    <div style="margin:0 20px 0 20px;">
    <table width="100%">
        <tr>
            <td align="right" valign="middle" >
                <asp:Label ID="Label2" runat="server" Text="Album Name"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="txtAName" runat="server" Width="300px" MaxLength="200"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                    ControlToValidate="txtAName" ErrorMessage="*" ValidationGroup="AddAlbum"></asp:RequiredFieldValidator>
                
            </td>
        </tr>
        <tr>
            <td align="right" valign="middle">
                <asp:Label ID="Label3" runat="server" Text="Album URL"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="txtAURL" runat="server" TextMode="MultiLine" Width="300px"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                    ControlToValidate="txtAURL" ErrorMessage="*" ValidationGroup="AddAlbum"></asp:RequiredFieldValidator>
                <a href="Help.aspx" style="font-weight:bold; border:solid 1px gray; 
                    padding:1px 1px 1px 1px; text-decoration:none;" >?</a>
            </td>
        </tr>
        <tr>
            <td align="right" valign="middle">
                <asp:Label ID="Label4" runat="server" Text="Album Cover URL"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="txtACoverURL" runat="server" TextMode="MultiLine" Width="300px"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                    ControlToValidate="txtACoverURL" ErrorMessage="*" ValidationGroup="AddAlbum"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td align="right">
                &nbsp;</td>
            <td>
                <asp:Button ID="btnAddAlbum" runat="server" onclick="btnAddAlbum_Click" 
                    Text="Add Album" ValidationGroup="AddAlbum" />
            </td>
        </tr>
    </table>
    <br /><br />
    <div style="text-align:center">
    <asp:DataList ID="DataList1" runat="server" RepeatColumns="3" RepeatDirection="Horizontal"
    OnItemDataBound="DataList1_ItemDataBound">
        <ItemTemplate>
            <td>
                <div class="container" runat="server" id="imgContainer">
                    <b class="rtop"><b class="r1"></b><b class="r2"></b><b class="r3"></b><b class="r4">
                    </b></b>
                    <center>
                        <table style="width: 194px; " cellpadding="0" cellspacing="0" >
                            <tr>
                                <td style="text-align: center; font-family: arial,sans-serif; font-size: 11px;">
                                    <div style="float:right;">
                                        <asp:ImageButton ID="icoDelete" runat="server" ImageUrl="images/iconDelete.gif" 
                                        OnClientClick="return ConfirmDelete();"/>
                                        
                                    </div>
                                    <a href='<%#Eval("AlbumURL") %>' style="font-weight: bold; text-decoration: none;">
                                        <%# Eval("Name")%></a>
                                </td>
                            </tr>
                            <tr>
                                <td align="center" style="height: 194px; background: url(http://picasaweb.google.com/f/img/transparent_album_background.gif) no-repeat left;">
                                    <a href='<%#Eval("AlbumURL") %>'>
                                        <img alt="x" src='<%# Eval("DefaultPicURL") %>' width="160" height="160" border="0" style="margin: 10px 0 0 0;"></a>
                                </td>
                            </tr>
                            <tr>
                                <td style="text-align: center; font-family: arial,sans-serif; font-size: 11px;">
                                    by: <%#Eval("UserID") %>
                                </td>
                            </tr>
                        </table>
                    </center>
                    <b class="rbottom"><b class="r4"></b><b class="r3"></b><b class="r2"></b><b class="r1">
                    </b></b>
                    </div>
            </td>
        </ItemTemplate>
    </asp:DataList>
    </div>
    <br /><br />
    </div>
    
</asp:Content>

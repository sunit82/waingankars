<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="MessageBoard.aspx.cs" Inherits="Waingankars.MessageBoard" %>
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
            var where_to = confirm("Are you sure you want to delete this Message?");
            if (where_to == true) {
                return true;
            }
            else {
                return false;
            }
        }

    </script>
    
    <div style="width:100%; margin:0 40px 0 20px;">    
        <br /><br /> 
        <table width="100%">
            <tr>
                <td>                
                    Watz up?<br />
                    <asp:TextBox ID="txtScraps" runat="server" TextMode="MultiLine" Width="50%" 
                        MaxLength="255"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                        ControlToValidate="txtScraps" ErrorMessage="*" ValidationGroup="AddWitt"></asp:RequiredFieldValidator>
                    <br />
                    <asp:Button ID="btnAddScrap" runat="server" onclick="btnAddScrap_Click" 
                        Text="Add" ValidationGroup="AddWitt" />
                    <br />
                    
                </td>
            </tr>
            <tr>
                <td>
                
                    &nbsp;</td>
            </tr>
            <tr>
                <td>
                    <br />
                    <asp:DataList ID="DataList1" runat="server" Width="95%"
                    OnItemDataBound="DataList1_ItemDataBound">
                        <ItemTemplate>
                            <td>
                                 <div runat="server" id="imgContainer">
                                    <table width="100%">
                                        <tr>
                                            <td valign="top" align="right" style="width:100px;">                                
                                                <asp:Label ID="Label2" Font-Bold="true" runat="server" Text='<%# Eval("UserID") %>'></asp:Label>:&nbsp;
                                            </td>
                                            <td valign="top" align="left" style="width:75%;">
                                                <asp:Label ID="Label1" runat="server" Text='<%# Eval("Message") %>'></asp:Label>
                                            </td>
                                            <td  style="width:20%;">
                                                <asp:Label Font-Size="11px" ForeColor="Gray" ID="Label3" runat="server" Text='<%# Eval("ModifiedOn") %>'></asp:Label>
                                                <asp:ImageButton ID="icoDelete" runat="server" ImageUrl="images/iconDelete.gif" 
                                                        OnClientClick="return ConfirmDelete();"/>                                                
                                            </td>
                                        </tr>
                                    </table>
                                 </div>
                            </td>                                               
                        </ItemTemplate>
                        <SeparatorTemplate>
                            <td colspan="3">
                                <hr width="100%" style="color:Gray; height:1px; "/>
                            </td>
                        </SeparatorTemplate>
                        <FooterTemplate>
                            <td colspan="3">
                                <hr width="100%" style="color:Gray; height:1px; "/>
                            </td>
                        </FooterTemplate>
                    </asp:DataList>
                
                </td>
            </tr>
        </table>  
        <br /><br />       
    </div>    
</asp:Content>

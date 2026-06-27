<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true"
    CodeBehind="Login.aspx.cs" Inherits="Waingankars.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div>
            <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label><br />
            <asp:MultiView ID="MultiView1" ActiveViewIndex="0" runat="server">
                <asp:View runat="server">
                <table width="100%" border="0">
                    <tr>
                        <td valign="top">
                            <asp:Login ID="Login1" runat="server" OnLoggedIn="Login1_LoggedIn" 
                                DisplayRememberMe="False" TitleText="" DestinationPageUrl="~/Login.aspx" 
                                VisibleWhenLoggedIn="False" UserNameLabelText="Username:" 
                                BackColor="#F7F7DE" BorderColor="#CCCC99" BorderStyle="Solid" 
                                BorderWidth="1px" Font-Names="Verdana" Font-Size="10pt">
                                <TextBoxStyle Width="120px" />
                                <TitleTextStyle BackColor="#6B696B" Font-Bold="True" 
                                    ForeColor="#FFFFFF" />
                            </asp:Login>
                        </td>
                        <td valign="top">
                            <img width="590px" src="images/defImage.JPG" alt="" />
                        </td>
                    </tr>
                </table>
                </asp:View>
                <asp:View runat="server">
                    <center>
                    <asp:Label ID="Label1" runat="server" Text="Welcome to Waingankars" Font-Bold="True"
                        Font-Size="20pt"></asp:Label>
                    </center>
                        
                    <br />
                    <div style="padding-left:50px;">
                    <asp:Label ID="Label2"  runat="server" Text="Latest added photo albums:"></asp:Label>
                    </div>
                    <div style="text-align: center">
                        <asp:DataList ID="DataList1" runat="server" RepeatColumns="3" RepeatDirection="Horizontal"
                            >
                            <ItemTemplate>
                                <td>
                                    <div class="container" runat="server" id="imgContainer">
                                        <b class="rtop"><b class="r1"></b><b class="r2"></b><b class="r3"></b><b class="r4">
                                        </b></b>
                                        <center>
                                            <table style="width: 194px;" cellpadding="0" cellspacing="0">
                                                <tr>
                                                    <td style="text-align: center; font-family: arial,sans-serif; font-size: 11px;">
                                                        <a href='<%#Eval("AlbumURL") %>' style="font-weight: bold; text-decoration: none;">
                                                            <%# Eval("Name")%></a>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center" style="height: 194px; background: url(http://picasaweb.google.com/f/img/transparent_album_background.gif) no-repeat left;">
                                                        <a href='<%#Eval("AlbumURL") %>'>
                                                            <img alt="x" src='<%# Eval("DefaultPicURL") %>' width="160" height="160" border="0"
                                                                style="margin: 10px 0 0 0;"></a>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td style="text-align: center; font-family: arial,sans-serif; font-size: 11px;">
                                                        by:
                                                        <%#Eval("UserID") %>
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
                    <div style="padding-left:50px;">
                        <br />
                        <br />
                    <asp:Label ID="Label3"  runat="server" Text="Upcoming Events:"></asp:Label>
                    </div>
                    <div style="padding-left:100px;">
                        <br />
                        <asp:GridView ID="GridView1" runat="server" BackColor="White" 
                            BorderColor="#DEDFDE" BorderStyle="None" BorderWidth="0px" CellPadding="4" 
                            ForeColor="Black" GridLines="Vertical" AutoGenerateColumns="False" 
                            Width="90%">
                            <RowStyle BackColor="#F7F7DE" />
                            <Columns>
                                <asp:BoundField DataField="Title" HeaderText="Title" />
                                <asp:BoundField DataField="Description" HeaderText="Description" />
                                <asp:BoundField DataField="EventDate" DataFormatString="{0:dd/MM/yyyy}" 
                                    HeaderText="Occurs On" />
                            </Columns>
                            <FooterStyle BackColor="#CCCC99" />
                            <PagerStyle BackColor="#F7F7DE" ForeColor="Black" HorizontalAlign="Right" />
                            <SelectedRowStyle BackColor="#CE5D5A" Font-Bold="True" ForeColor="White" />
                            <HeaderStyle BackColor="#6B696B" Font-Bold="True" ForeColor="White" 
                                HorizontalAlign="Left" />
                            <AlternatingRowStyle BackColor="White" />
                        </asp:GridView>
                    </div>
                    <br />
                    <div style="padding-left:50px;">
                    <asp:Label ID="Label4"  runat="server" Text="Latest Messages:"></asp:Label>
                    </div>
                    <div style="padding-left:100px;">
                        <br />
                        <asp:DataList ID="DataList2" runat="server" Width="95%" BorderColor="#999999" 
                            BorderStyle="Outset" BorderWidth="1px"
                        >
                            <ItemTemplate>
                                <td style="padding:2px 0 2px 0;">
                                     <div runat="server" id="imgContainer">
                                        <table width="100%" >
                                            <tr>
                                                <td valign="top" align="right" style="width:100px;">                                
                                                    <asp:Label ID="Label2" Font-Bold="true" runat="server" Text='<%# Eval("UserID") %>'></asp:Label>:&nbsp;
                                                </td>
                                                <td valign="top" align="left" style="width:75%;">
                                                    <asp:Label ID="Label1" runat="server" Text='<%# Eval("Message") %>'></asp:Label>
                                                </td>
                                                <td  style="width:20%;">
                                                    <asp:Label Font-Size="11px" ForeColor="Gray" ID="Label3" runat="server" Text='<%# Eval("ModifiedOn") %>'></asp:Label>
                                                   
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
                           
                        </asp:DataList> 
                    </div>
                </asp:View>
            </asp:MultiView>            
            <br />
            <center>
                <iframe width="800" height="350" frameborder="0" scrolling="no" marginheight="0" marginwidth="0" src="http://maps.google.com/maps/ms?source=s_q&amp;hl=en&amp;geocode=&amp;ie=UTF8&amp;hq=&amp;hnear=Achra,+Maharashtra,+India&amp;t=h&amp;msa=0&amp;msid=113283017620932024304.00044a814327810e5eeed&amp;ll=16.170185,73.453796&amp;spn=0.003607,0.008583&amp;z=17&amp;output=embed"></iframe><br /><small>View <a href="http://maps.google.com/maps/ms?source=embed&amp;hl=en&amp;geocode=&amp;ie=UTF8&amp;hq=&amp;hnear=Achra,+Maharashtra,+India&amp;t=h&amp;msa=0&amp;msid=113283017620932024304.00044a814327810e5eeed&amp;ll=16.170185,73.453796&amp;spn=0.003607,0.008583&amp;z=17" style="color:#0000FF;text-align:left">Waingani</a> in a larger map</small>
            </center>
            
    </div>
</asp:Content>

<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true"
    CodeBehind="Calendar.aspx.cs" Inherits="Waingankars.Calendar" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="act" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <script language="javascript" type="text/javascript" src="js/sawScripts.js"></script>
    <script language="javascript" type="text/javascript">
        function fnValidateNewEvent(src, arg) {
            var txtName = document.getElementById('ctl00_ContentPlaceHolder1_txtWhen').value;            
            if (isDate(txtName))
                arg.IsValid = true;
            else
                arg.IsValid = false;

        }
        function shwoNewEventWnd() {
            document.getElementById('ctl00_ContentPlaceHolder1_txtWhen').value = '';
            document.getElementById('ctl00_ContentPlaceHolder1_txtTitle').value = '';
            document.getElementById('ctl00_ContentPlaceHolder1_txtDescription').value = '';
            document.getElementById('ctl00_ContentPlaceHolder1_ddlRepeats').selectedIndex = 0;
            AddEvent.show();
        }
    </script>
    <div style="margin:0px 0px 0px 20px;">
    <br />
    <table>
        <tr>
            <td valign="top">
                <asp:Button ID="btnNewEvent" runat="server" OnClientClick="shwoNewEventWnd(); return false;"
                    Text="New Event" Font-Bold="True" />
                <br />
                <br />
                    
            </td>
        </tr>
        <tr>
            <td>
                <iframe src="http://www.google.com/calendar/embed?showTabs=0&amp;showCalendars=0&amp;height=600&amp;wkst=1&amp;bgcolor=%23FFFFFF&amp;src=f8itnnbjuto023g7avm35qvvfg%40group.calendar.google.com&amp;color=%23AB8B00&amp;ctz=Asia%2FCalcutta"
                    style="border-width: 0" width="800" height="600" frameborder="0" scrolling="no">
                </iframe>
            </td>
        </tr>
    </table>
    <br />
    <br />
    <div id="object1" style="padding-left: 200px;">
        <div class="hd" style="background-color: #304C96; color: White; text-align: left">
            <div style="float: right;">
                <a onclick="javascript:AddEvent.hide(); return false;" href="#" style="font-size: 14px;
                    color: White; text-decoration: none;">X</a>
            </div>
            <asp:Literal ID="ltRequestSupplierHD" runat="server" Text="Add New Event"></asp:Literal>
        </div>
        <div class="bd" style="padding: 10px; text-align: left; background-color: #F0F5FB;
            border: solid 1px #D4E6FC;">
            <table>
                <tr>
                    <td>
                        <asp:Label ID="Label2" runat="server" Text="Title"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtTitle" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage=" *"
                            ControlToValidate="txtTitle" ValidationGroup="NewEvent"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label3" runat="server" Text="Description"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtDescription" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage=" *"
                            ControlToValidate="txtDescription" ValidationGroup="NewEvent"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label4" runat="server" Text="When"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtWhen" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                            ErrorMessage="*" ControlToValidate="txtWhen" Display="Dynamic" 
                            ValidationGroup="NewEvent"></asp:RequiredFieldValidator>
                        <asp:CustomValidator ID="CustomValidator1" runat="server" 
                            ControlToValidate="txtWhen" ClientValidationFunction="fnValidateNewEvent"
                            ErrorMessage="*" ValidationGroup="NewEvent"></asp:CustomValidator>
                        <act:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender1" runat="server" WatermarkText="MM/DD/YYYY"
                            WatermarkCssClass="WaterMark" TargetControlID="txtWhen">
                        </act:TextBoxWatermarkExtender>
                        <input id="Hidden1" type="hidden" runat="server" />
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label1" runat="server" Text="Repeats"></asp:Label>
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlRepeats" runat="server" Width="124px">
                            <asp:ListItem Value="0">Does Not Repeat</asp:ListItem>
                            <asp:ListItem Value="1">Yearly</asp:ListItem>
                        </asp:DropDownList>
                        
                    </td>
                </tr>
                <tr>
                    <td>
                    </td>
                    <td>
                        <asp:Button ID="btnAddEvent" runat="server" Text="Add Event" OnClick="btnAddEvent_Click"
                            ValidationGroup="NewEvent" />
                    </td>
                </tr>
            </table>
        </div>
        <div class="fd" style="padding: 0px 10px 10px 10px; background-color: #F0F5FB;">
            <asp:LinkButton ID="lbCancelEmailPreview" runat="server" ForeColor="#567BA8" OnClientClick="javascript:AddEvent.hide();  return false;"
                Text="Cancel"></asp:LinkButton>
        </div>
    </div>
    </div>
</asp:Content>

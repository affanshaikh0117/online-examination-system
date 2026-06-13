<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="OnlineExamSystemProject.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Exam Live</title>
     <link href="../ResourceFile/assets/img/admin.ico" rel="icon"/>
    <!-- Bootstrap core CSS-->
    <link href="MoreFile/assets/css/bootstrap.min.css" rel="stylesheet"/>

    <!-- Custom fonts for login-->
    <link href="MoreFile/assets/css/custom.css" rel="stylesheet"/>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager runat="server" ID="ScriptManager1" />
        <asp:Timer ID="Timer1" runat="server" OnTick="Timer1_Tick" Interval="1000">
        </asp:Timer>
        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
            <ContentTemplate>
               
                <span id="CodeAsk">Time Remaining :</span><br />
                <asp:Label ID="Label1" runat="server" Text="0" Font-Bold="true" ForeColor="Red"></asp:Label>

            </ContentTemplate>
            <Triggers>
                <asp:AsyncPostBackTrigger ControlID="Timer1" EventName="Tick" />
            </Triggers>
        </asp:UpdatePanel>
         <div class="container">
                    <div class="row">
                        <div class="col-sm-12">
                            

                <asp:Label runat="server" ID="DateStampLabel" />
                <table  class="table table-sm ">
                    <tr>
                        <td class="style1"></td>
                        <td>
                            <asp:Label ID="Label2" runat="server" Text="Label"></asp:Label>
                        </td>
                        <td>&nbsp;</td>
                    </tr>
                    
                    <tr>
                        <td class="style1">Question : <asp:Label ID="lblqid" runat="server" Text=""></asp:Label></td>
                        <td>Mark:
                <asp:Label ID="lblmark" runat="server" Font-Bold="True" ForeColor="#990033">1</asp:Label>
                        </td>
                        <td>&nbsp;</td>
                    </tr>
                    <tr>
                        <td colspan="3">
                            <asp:Label ID="lblquestion" runat="server" Font-Bold="true"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td class=" "  >

                            <asp:RadioButtonList ID="rboption" CssClass=" " runat="server"  RepeatLayout="OrderedList">
                            </asp:RadioButtonList>
                        </td>
                        <td>&nbsp;</td>
                        <td>&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="style2">
                            <asp:Button ID="btnnext" runat="server" OnClick="btnnext_Click" Text="Next" />
                            <asp:Label ID="lblmessage" runat="server" ForeColor="Red"></asp:Label>
                        </td>
                        <td class="style3">
                            <asp:TextBox ID="txtanswer" runat="server" Visible="true"></asp:TextBox>
                            <asp:TextBox ID="TxtAnsValues" runat="server" Visible="true"></asp:TextBox>
                        </td>
                        <td class="style3"></td>
                    </tr>
                    <tr>
                        <td class="style1">&nbsp;&nbsp;
              
             
                        </td>
                        <td>&nbsp;</td>
                        <td>&nbsp;</td>
                    </tr>
                </table>
                        </div>
                    </div>
                </div>

    </form>
</body>
</html>

<%@ Page Title="question" Language="C#" MasterPageFile="~/StudentLogin/studentMaster.Master" AutoEventWireup="true" CodeBehind="question.aspx.cs" Inherits="OnlineExamSystemProject.StudentLogin.question" %>
<%@ Register assembly="System.Web.Extensions, Version=3.5.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35" namespace="System.Web.UI" tagprefix="asp" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
   
    <style>
    #txt {
      border:none;
      font-family:verdana;
      font-size:16pt;
      font-weight:bold;
      border-right-color:#FFFFFF
      }
</style> 
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="maincontentplaceholder" runat="server">
    <br />
    <br />
    <br />
    <h2 class="m-4">Answer all the questions</h2>
    <hr />
    
    <div>
        
        <asp:ScriptManager runat="server" ID="ScriptManager1" />
        <asp:Timer ID="Timer1" runat="server" OnTick="Timer1_Tick" Interval="1000">
        </asp:Timer>
        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
            <ContentTemplate>
                <span id="CodeAsk">Time</span><br />
                <asp:Label ID="Label1" runat="server" Text="20"></asp:Label>
            </ContentTemplate>
            <Triggers>
                <asp:AsyncPostBackTrigger ControlID="Timer1" EventName="Tick" />
            </Triggers>
        </asp:UpdatePanel>
    </div>
    
     <asp:Label runat="server" ID="DateStampLabel" />
            <asp:TextBox ID="getstringuser" runat="server" Visible="false"></asp:TextBox>
    <asp:GridView ID="gridview_examquestion" CssClass="table table-bordered" runat="server" AutoGenerateColumns="False" GridLines="None" BorderWidth="1">
        <Columns>
            <asp:TemplateField>
                <ItemTemplate>
                    Q:<asp:Label ID="Label2" runat="server" Text='<%#Container.DataItemIndex+1 %>' ></asp:Label>
                    <asp:Label ID="lblid" runat="server" Text='<%# Eval("question_id") %>' Visible="false"></asp:Label>
                    <asp:Label ID="lbl_question" runat="server" Text='<%# Eval("question_name") %>' Font-Bold="true"></asp:Label>
                    <br />
                    (A)
                    <asp:RadioButton GroupName="a" Text='<%# Eval("question_one") %>' ID="option_one" runat="server" />
                    <br />
                    (B)
                    <asp:RadioButton GroupName="a" Text='<%# Eval("question_two") %>' ID="option_two" runat="server" />
                    <br />
                    (C)
                    <asp:RadioButton GroupName="a" Text='<%# Eval("question_three") %>' ID="option_three" runat="server" />
                    <br />
                    (D)
                    <asp:RadioButton GroupName="a" Text='<%# Eval("question_four") %>' ID="option_four" runat="server" />
                    <hr />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
    <asp:Button ID="btn_submit" runat="server" Text="Submit" CssClass="btn btn-success" OnClick="btn_submit_Click" />
    <div class="col-md-12">
        <div class="card">
            <div class="card-header">
                <asp:Panel ID="panel_questshow_warning" runat="server" Visible="false">
                    <br />
                    <div class="alert alert-danger text-center">
                        <asp:Label ID="lbl_questshowwarning" runat="server" />
                    </div>
                </asp:Panel>
            </div>
        </div>
    </div>
     
</asp:Content>

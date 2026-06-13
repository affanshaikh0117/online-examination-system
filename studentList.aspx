<%@ Page Title="studentList" Language="C#" MasterPageFile="~/TeacherLogin/TeacherMaster.Master" AutoEventWireup="true" CodeBehind="studentList.aspx.cs" Inherits="OnlineExamSystemProject.TeacherLogin.studentList" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="pagetitle">
        <h1>Exam</h1>
        <nav>
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="TeacherHome.aspx">Home</a></li>
                <li class="breadcrumb-item">Exam</li>
                <li class="breadcrumb-item active">Exam Details</li>
            </ol>
        </nav>
    </div>

    <!-- End Page Title -->

    <div class=" container-fluid">
        <div class="row">
             <div class="col-md-12">
        <div class="card">
            <%--Button For select panel--%>
            <div class="btn-group bg-danger">
                <asp:Button ID="btn_panelresult" runat="server" ForeColor="White" Text="All students" CssClass="btn btn-info" BorderStyle="None" CausesValidation="False" BackColor="#343A40" />
            </div>
            <div class="card text-center mb-3">
                <div class="card-body">
                    <div class="table-responsive">
                        <asp:GridView ID="gridallstudents" runat="server" GridLines="None" AllowPaging="True" AutoGenerateColumns="False" CssClass="table table-bordered" PageSize="8" OnPageIndexChanging="gridallstudents_PageIndexChanging">
                            <Columns>
                                <asp:BoundField DataField="user_fname" HeaderText="First name" />
                                <asp:BoundField DataField="user_lname" HeaderText="Last name" />
                                <asp:BoundField DataField="user_email" HeaderText="Email" />
                                <asp:TemplateField HeaderText="Result">
                                    <ItemTemplate>
                                        <asp:HyperLink ID="btn_viewquestion" runat="server" CssClass="btn" BackColor="#343A40" BorderStyle="None" ForeColor="White" NavigateUrl='<%# "~/TeacherLogin/result.aspx?uid=" + Eval("user_email") %>'>
                                            <i class="fa fa-info-circle" aria-hidden="true"></i> View Result
                                        </asp:HyperLink>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
                <asp:Panel ID="panel_studentlistshow_warning" runat="server" Visible="false">
                    <div class="card-footer">
                        <br />
                        <div class="alert alert-danger text-center">
                            <asp:Label ID="lbl_studentlistshowwarning" runat="server" />
                        </div>
                    </div>
                </asp:Panel>
            </div>
        </div>
    </div>
        </div>
    </div>
</asp:Content>

<%@ Page Title="Teacher Editsubject" Language="C#" MasterPageFile="~/TeacherLogin/TeacherMaster.Master" AutoEventWireup="true" CodeBehind="Teachereditsubject.aspx.cs" Inherits="OnlineExamSystemProject.TeacherLogin.Teachereditsubject" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="pagetitle">
        <h1>Subject</h1>
        <nav>
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="TeacherHome.aspx">Home</a></li>
                <li class="breadcrumb-item">Exam</li>
                <li class="breadcrumb-item active">Subject</li>
            </ol>
        </nav>
    </div>
    <!-- End Page Title -->
    <div class="container">
        <div class="row">
            <div class=" col-md-12">
        <div class="card">
         <%--Button For edit subject slect--%>
            <div class="btn-group bg-danger">
                <asp:Button ID="btn_panelsubjectlist" runat="server" Text="Edit Subject" ForeColor="White" CssClass="btn btn-info" BorderStyle="None" CausesValidation="False" BackColor="#343A40" />
            </div>
            <div class="card-body">
                    <div class="row form-group">
                        <label class="col-md-2 col-form-label ">Select Course</label>
                        <div class="col-md-4">
                            <asp:DropDownList ID="drp_categoryedit" runat="server" CssClass="form-control" DataTextField="category_name" DataValueField="category_id">
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="require_drpcategory" runat="server" ErrorMessage="You must select a category" ControlToValidate="drp_categoryedit" ForeColor="red" InitialValue="-1"></asp:RequiredFieldValidator>
                        </div>
                    </div>
                    <div class="row form-group">
                        <label class="col-md-2 col-form-label ">Subject Name</label>
                        <div class="col-md-4">
                            <asp:TextBox ID="txt_subjectedit" runat="server" CssClass="form-control"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="require_subject" runat="server" ErrorMessage="Enter subject" ControlToValidate="txt_subjectedit" ForeColor="red"></asp:RequiredFieldValidator>
                        </div>
                    </div>
                    <div class="card-footer">
                        <div class="offset-2">
                            <asp:Button ID="btn_editsubject" runat="server" Text="Edit Subject" CssClass="btn" BackColor="#343A40" BorderStyle="None" ForeColor="White" OnClick="btn_editsubject_Click" />
                        </div>
                        <asp:Panel ID="panel_editsubject_warning" runat="server" Visible="false">
                            <br />
                            <div class="alert alert-danger text-center">
                                <asp:Label ID="lbl_editsubject_warning" runat="server" />
                            </div>
                        </asp:Panel>
                    </div>
                </div>
        </div>
    </div>
        </div>
    </div>
</asp:Content>

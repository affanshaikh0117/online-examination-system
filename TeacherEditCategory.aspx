<%@ Page Title="EditCategory" Language="C#" MasterPageFile="~/TeacherLogin/TeacherMaster.Master" AutoEventWireup="true" CodeBehind="TeacherEditCategory.aspx.cs" Inherits="OnlineExamSystemProject.TeacherLogin.TeacherEditCategory" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <div class="pagetitle">
        <h1>Edit Course</h1>
        <nav>
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="TeacherHome.aspx">Home</a></li>
                <li class="breadcrumb-item">Exam</li>
                <li class="breadcrumb-item active">Edit Course</li>
            </ol>
        </nav>
    </div>
    <!-- End Page Title -->

    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <div class="card">
                    <%--Button For select panel--%>
                    <div class="btn-group bg-danger">
                        <asp:Button ID="btn_panelcategorylist" runat="server" Text="Edit Course" CssClass="btn btn-info" BorderStyle="None" CausesValidation="False" BackColor="#343A40" />
                         
                    </div>
                    <%--Add category --%>
                    <div class="card-body">
                        <div class="row form-group">
                            <label class="col-md-2 col-form-label ">Course Name</label>
                            <div class="col-md-4">
                                <asp:TextBox ID="txt_categoryedit" runat="server" CssClass="form-control"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="require_category" runat="server" ErrorMessage="Enter category" ControlToValidate="txt_categoryedit" ForeColor="red"></asp:RequiredFieldValidator>
                                
                            </div>
                        </div>
                        <div class="card-footer">
                            <div class="offset-2">
             
                                <asp:Button ID="btn_editcategory" runat="server" Text="Edit Course" CssClass="btn" BackColor="#343A40" BorderStyle="None" ForeColor="White" OnClick="btn_editcategory_Click" />
                            </div>
                            <asp:Panel ID="panel_editcategory_warning" runat="server" Visible="false">
                                <br />
                                <div class="alert alert-danger text-center">
                                    <asp:Label ID="lbl_categoryeditwarning" runat="server" />
                                </div>
                            </asp:Panel>
                        </div>
                    </div>
                </div>
            </div>
        </div>

    </div>
</asp:Content>

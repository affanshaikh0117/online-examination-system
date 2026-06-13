<%@ Page Title="" Language="C#" MasterPageFile="~/TeacherLogin/TeacherMaster.Master" AutoEventWireup="true" CodeBehind="Teachercategory.aspx.cs" Inherits="OnlineExamSystemProject.TeacherLogin.Teachercategory" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="pagetitle">
        <h1>Course</h1>
        <nav>
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="TeacherHome.aspx">Home</a></li>
                <li class="breadcrumb-item">Exam</li>
                <li class="breadcrumb-item active">Course</li>
            </ol>
        </nav>
    </div>
    <!-- End Page Title -->
    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <div class="card">
                    <%--Button For select panel--%>
                    <div class="btn-group bg-primary">
                        <asp:Button ID="btn_panelcategorylist" runat="server" Text="Course List" CssClass="btn btn-info" ForeColor="White" OnClick="btn_panelcategorylist_Click" BorderStyle="None" CausesValidation="False" />
                <asp:Button ID="btn_paneladdcategory" runat="server" Text="Add Course" CssClass="btn btn-info" ForeColor="White" OnClick="btn_paneladdcategory_Click" BorderStyle="None" CausesValidation="False" />
                        <br />
                    </div>
                    <%--Add category panel--%>
                    <asp:Panel ID="panel_addcategory" runat="server">
                        <div class="card-body">
                            <div class="row form-group">
                                <br /><hr />
                                <br />
                                <label class="col-md-2 col-form-label ">Course Name</label>
                                <div class="col-md-4">
                                    <asp:TextBox ID="txt_category" runat="server" CssClass="form-control"></asp:TextBox>
                                    <%--<asp:RequiredFieldValidator ID="require_category" runat="server" ErrorMessage="Enter category" ControlToValidate="txt_category" ForeColor="red"></asp:RequiredFieldValidator>--%>
                                </div>
                            </div>
                            <div class="card-footer">
                                <div class="offset-2">
                                    <asp:Button ID="btn_addcategory" runat="server" Text="Add Course" CssClass="btn btn-success"   OnClick="btn_addcategory_Click" />
                                </div>
                                <asp:Panel ID="panel_addcategory_warning" runat="server" Visible="false">
                                    <br />
                                    <div class="alert alert-danger text-center">
                                        <asp:Label ID="lbl_categoryaddwarning" runat="server" />
                                    </div>
                                </asp:Panel>
                            </div>
                        </div>
                    </asp:Panel>
                    <%--category list panel--%>
                    <asp:Panel ID="panel_categorylist" runat="server">
                        <div class="card text-center mb-3">
                            <div class="card-body">
                                <div class="table-responsive">
                                    <asp:GridView ID="grdview_categorylist" runat="server" CssClass="table table-bordered" GridLines="None" AutoGenerateColumns="False" OnRowCommand="grdview_categorylist_RowCommand" AllowPaging="True" PageSize="5" OnPageIndexChanging="grdview_categorylist_PageIndexChanging">
                                        <Columns>
                                            <asp:BoundField DataField="category_name" HeaderText="Course Name">
                                                <HeaderStyle CssClass="card-header" />
                                            </asp:BoundField>
                                            <asp:TemplateField HeaderText="Options">
                                                <HeaderStyle CssClass="card-header" />
                                                <ItemTemplate>
                                                    <asp:HyperLink ID="btn_editcategoryx" runat="server" CssClass="btn" BackColor="#343A40" BorderStyle="None" ForeColor="White" NavigateUrl='<%# "~/TeacherLogin/TeacherEditCategory.aspx?cid=" + Eval("category_id")%>'>
                                            <i class="fa fa-pencil-square-o" aria-hidden="true"></i> Edit
                                            </asp:HyperLink>
                                                    <asp:LinkButton ID="btn_deletecategory" runat="server" CssClass="btn btn-danger"  ForeColor="White" CommandArgument='<%# Eval("category_id") %>' CommandName="delete_category" OnClientClick="return confirm('Are you sure you want to delete this event?');">
                                            <i class="fa fa-trash" aria-hidden="true"></i> Delete
                                            </asp:LinkButton>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                        <EmptyDataTemplate>
                                            There is no Course right now. Create now
                               
                                        </EmptyDataTemplate>
                                        <PagerStyle CssClass="card-footer" HorizontalAlign="Right" />
                                    </asp:GridView>
                                </div>
                                <asp:Panel ID="panel_categorylist_warning" runat="server" Visible="false">
                                    <div class="card-footer">
                                        <br />
                                        <div class="alert alert-danger text-center">
                                            <asp:Label ID="lbl_categorylistwarning" runat="server" />
                                        </div>
                                    </div>
                                </asp:Panel>
                            </div>
                        </div>
                    </asp:Panel>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

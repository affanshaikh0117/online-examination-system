<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="teacherRegister.aspx.cs" Inherits="OnlineExamSystemProject.teacherRegister" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="" />
    <meta name="author" content="" />
    <title>Register - Online exam sytem</title>
    <!-- Bootstrap core CSS-->
    <link href="MoreFile/assets/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Custom styles for this register-->
    <link href="MoreFile/assets/css/custom.css" rel="stylesheet" />
</head>
<body class="bg-primary">
    <div class="container">
        <div class="row">
            <div class="col-lg-6">

                <div class="card card-register mx-auto mt-5">
                    <img src="assets/img/2370.jpg" class="" alt="Responsive image">
                </div>
            </div>
            <div class="col-lg-6">
                <div class="card card-register mx-auto mt-5">
                    <div class="card-header"><span style="font-size: large; color: blueviolet"><b>Teacher Register</b>  </span></div>
                    <div class="card-body">
                        <form runat="server" id="formregister">
                            <asp:Panel ID="pnl_warning" runat="server" Visible="false">
                                <div class="form-group card-header text-center">
                                    <div class="alert-danger">
                                        <asp:Label ID="lbl_warning" runat="server" Text="Label" CssClass="col-form-label text-center"></asp:Label>
                                    </div>
                                </div>
                            </asp:Panel>

                            <div class="form-group">
                                <div class="form-row">
                                    <div class="col-md-12">
                                        <label for="exampleInputName">Admin Full name</label>
                                        <asp:TextBox ID="txt_adminame" runat="server" CssClass="form-control"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="require_adminnme" runat="server" ErrorMessage="Enter admin name" ControlToValidate="txt_adminame" ForeColor="red"></asp:RequiredFieldValidator>
                                    </div>
                                    <%-- <div class="col-md-6">
                                        <label for="exampleInputLastName">Last name</label>
                                        <asp:TextBox ID="txt_lname" runat="server" CssClass="form-control" placeholder="Enter last name"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rqr_lname" runat="server" ErrorMessage="Enter last name" ControlToValidate="txt_lname" Display="Dynamic" ForeColor="Red"></asp:RequiredFieldValidator>
                                    </div>--%>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="exampleInputEmail1">Email address</label>
                                <asp:TextBox ID="txt_admiemail" runat="server" CssClass="form-control" TextMode="Email"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqr_emil" runat="server" ErrorMessage="Enter email" ControlToValidate="txt_admiemail" Display="Dynamic" ForeColor="Red"></asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator ID="rqrexpre_email" runat="server" ErrorMessage="Enter validate email" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ControlToValidate="txt_admiemail" Display="Dynamic" ForeColor="Red"></asp:RegularExpressionValidator>
                            </div>
                            <div class="form-group">
                                <div class="form-row">
                                    <div class="col-md-6">
                                        <label for="exampleInputPassword1">Password</label>
                                        <asp:TextBox ID="txt_adminpass" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="require_adminpass" runat="server" ErrorMessage="Enter password" ControlToValidate="txt_adminpass" ForeColor="red" Display="Dynamic"></asp:RequiredFieldValidator>
                                        l           
                                    </div>
                                    <div class="col-md-6">
                                        <label for="exampleConfirmPassword">Confirm password</label>
                                        <asp:TextBox ID="txt_adminpassrpeat" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="require_adminpassrepeat" runat="server" ErrorMessage="Re-peat password" ControlToValidate="txt_adminpassrpeat" ForeColor="red" Display="Dynamic"></asp:RequiredFieldValidator>
                                        <asp:CompareValidator ID="reqcompre_adminpassrepeat" runat="server" ErrorMessage="Password don't match" ControlToValidate="txt_adminpassrpeat" ControlToCompare="txt_adminpass" ForeColor="Red"></asp:CompareValidator>
                                    </div>
                                </div>
                            </div>
                            <asp:Button ID="btn_addadmin" runat="server" Text="Register" CssClass="btn btn-primary btn-block" OnClick="btn_addadmin_Click" />
                            <%--<asp:Button ID="btn_register" runat="server" Text="Register" CssClass="btn btn-primary btn-block" OnClick="btn_register_Click" />--%>
                            <div class="text-center">
                                <a class="d-block small mt-3" href="studentLogin.aspx">Login Page</a>
                                <a class="d-block small" href="forgotpassword.aspx">Forgot Password?</a>
                            </div>
                            <div>
                                <asp:Panel ID="panel_addamin_warning" runat="server" Visible="false">
                                    <br />
                                    <div class="alert alert-danger text-center">
                                        <asp:Label ID="lbl_addaminwarning" runat="server" />
                                    </div>
                                </asp:Panel>
                            </div>
                    </form>

                </div>
            </div>
        </div>
    </div>
    </div>

</body>
</html>

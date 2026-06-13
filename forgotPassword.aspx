<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="forgotPassword.aspx.cs" Inherits="OnlineExamSystemProject.forgotPassword" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>forgot Password</title>
    <meta charset="utf-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
    <meta name="description" content=""/>
    <meta name="author" content=""/>
    <link href="../ResourceFile/assets/img/admin.ico" rel="icon"/>
    <!-- Bootstrap core CSS-->
    <link href="MoreFile/assets/css/bootstrap.min.css" rel="stylesheet"/>

    <!-- Custom fonts for login-->
    <link href="MoreFile/assets/css/custom.css" rel="stylesheet"/>
</head>
<body class="bg-dark">
     <div class=" container-fluid">
        <div class="card card-login mx-auto mt-5">
            <div class="card-header"><b>Forgot Password</b></div>
            <div class="card-body">
                <form runat="server" id="formlogin">
                    <asp:Panel ID="pnl_warning" runat="server" Visible="false">
                    <div class="form-group card-header text-center">
                        <div class="alert-danger">
                        <asp:Label ID="lbl_warning" runat="server" Text="" ForeColor="Red" CssClass="col-form-label text-center"></asp:Label>
                        </div>
                    </div>
                    </asp:Panel>
                    <div class="form-group">
                        <label for="exampleInputEmail1">Enter Email address</label>
                        <asp:TextBox ID="txt_email" runat="server" CssClass="form-control" placeholder="Enter email" TextMode="Email" Text=""></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rqr_emil" runat="server" ErrorMessage="Enter email" ControlToValidate="txt_email" Display="Dynamic" ForeColor="Red"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="rqrexpre_email" runat="server" ErrorMessage="Enter validate email" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ControlToValidate="txt_email" Display="Dynamic" ForeColor="Red"></asp:RegularExpressionValidator>
                    </div>

                    <div class="form-group">
                        <div class="form-row">
                            <div class="col-md-12">
                                <label for="exampleInputPassword1">Select Role:</label>
                                <asp:DropDownList ID="ddlRole" CssClass="form-control" DataValueField="RoleID" DataTextField="RoleName" runat="server"></asp:DropDownList>
                            </div>
                           
                        </div>
                    </div>
                    <div class="form-group">
                       
                    </div>
                    <asp:Button ID="Btn_ForgotPwd" runat="server" Text="Forgot Password" CssClass="btn btn-primary btn-block" OnClick="Btn_ForgotPwd_Click" />

                    <div class="form-group" id="viewpwd" runat="server" visible="false">
                        <fieldset>
                            <legend>Your Password is:</legend>
                            <table class="table table-danger">
                                <tr>
                                    <td>Your Email:</td>
                                    <td>
                                        <asp:Label ID="LblEmail" runat="server" Text="" ForeColor="ForestGreen" Font-Bold="true"></asp:Label> </td>
                                    
                                </tr>
                                <tr>
                                    <td>Your Password:</td>
                                    <td>
                                        <asp:Label ID="LblPass" runat="server" Text="" Font-Bold="true" ForeColor="Red"></asp:Label> </td>
                                </tr>

                            </table>
                        </fieldset>
                    </div>
                    <div class="text-center" ><p></p><p></p></div>
                    <div class="text-center" >
                        <table class="table table-dark">
                            
                            <tr>
                                <td><a class="d-block small" href="LoginForAdmin.aspx">Admin Login |</a></td>
                                <td><a class="d-block small" href="teacherLogin.aspx">Teacher Login |</a></td>
                                <td><a class="d-block small" href="studentLogin.aspx">Student Login</a></td>
                            </tr>
                        </table>
                    </div>
                    <div class="text-center" >
                        <a class="d-block small alert-success" href="index.aspx">| Back To Home |</a>
                    </div>

                </form>

            </div>
        </div>
    </div>
</body>
</html>

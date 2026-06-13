<%@ Page Title="Profile" Language="C#" MasterPageFile="~/TeacherLogin/TeacherMaster.Master" AutoEventWireup="true" CodeBehind="teacherprofile.aspx.cs" Inherits="OnlineExamSystemProject.TeacherLogin.teacherprofile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="pagetitle">
        <h1>Profile</h1>
        <nav>
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="TeacherHome.aspx">Home</a></li>
                <li class="breadcrumb-item">Teacher</li>
                <li class="breadcrumb-item active">Profile</li>
            </ol>
        </nav>
    </div>
    <!-- End Page Title -->

    <section class="section profile">
        <div class="row">
            <asp:Panel ID="pnl_warning" runat="server" Visible="false">
                <div class="form-group card-header text-center">
                    <div class="alert-danger">
                        <asp:Label ID="lblEditprofileError" runat="server" Text="Label" CssClass="col-form-label text-center"></asp:Label>
                    </div>
                </div>
            </asp:Panel>
            
            <div class="col-xl-4">
                <div class="card">

                    <div class="card-body profile-card pt-4 d-flex flex-column align-items-center">
                        <img src="../ResourceFile/assets/img/profile-img.jpg" alt="Profile" class="rounded-circle">
                        <h2>
                            <asp:Label ID="lblTeacherPfp_pic_Name" runat="server" Text='<%# Bind("FullName") %>'></asp:Label></h2>
                        <h3>Teacher</h3>
                        <div class="social-links mt-2">
                            <a href="#" class="twitter"><i class="bi bi-twitter"></i></a>
                            <a href="#" class="facebook"><i class="bi bi-facebook"></i></a>
                            <a href="#" class="instagram"><i class="bi bi-instagram"></i></a>
                            <a href="#" class="linkedin"><i class="bi bi-linkedin"></i></a>
                        </div>
                    </div>
                </div>

            </div>

            <div class="col-xl-8">

                <div class="card">
                    <div class="card-body pt-3">
                        <!-- Bordered Tabs -->
                        <ul class="nav nav-tabs nav-tabs-bordered">

                            <li class="nav-item">
                                <button class="nav-link active" data-bs-toggle="tab" data-bs-target="#profile-overview">Overview</button>
                            </li>

                            <li class="nav-item">
                                <%--<button class="nav-link" data-bs-toggle="tab" data-bs-target="#profile-edit">Edit Profile</button>--%>
                                <label class="nav-link btn" data-bs-toggle="tab" data-bs-target="#profile-edit">Edit Profile </label>
                            </li>

                            <li class="nav-item">
                                <%--<button class="nav-link" data-bs-toggle="tab" data-bs-target="#profile-change-password">Change Password</button>--%>
                                <label class="nav-link btn" data-bs-toggle="tab" data-bs-target="#profile-change-password">Change Password </label>
                            </li>

                        </ul>
                        <div class="tab-content pt-2">

                            <div class="tab-pane fade show active profile-overview" id="profile-overview">
                                <h5 class="card-title"></h5>
                                <p class="small fst-italic"></p>

                                <h5 class="card-title">Profile Details</h5>

                                <div class="row">
                                    <div class="col-lg-3 col-md-4 label ">Full Name</div>
                                    <div class="col-lg-9 col-md-8">
                                        <asp:Label ID="lblTeacherPfpFullName" runat="server" Text='<%# Bind("FullName") %>'></asp:Label></div>
                                </div>

                                <div class="row">
                                    <div class="col-lg-3 col-md-4 label">Company</div>
                                    <div class="col-lg-9 col-md-8">
                                        <asp:Label ID="lblTeacherPfpCompany" runat="server" Text='<%# Bind("CollegeName") %>'></asp:Label></div>
                                </div>

                                <div class="row">
                                    <div class="col-lg-3 col-md-4 label">Job</div>
                                    <div class="col-lg-9 col-md-8">
                                        <asp:Label ID="lblTeacherPfpJob" runat="server" Text='<%# Bind("Job") %>'></asp:Label></div>
                                </div>

                                <div class="row">
                                    <div class="col-lg-3 col-md-4 label">Country</div>
                                    <div class="col-lg-9 col-md-8">
                                        <asp:Label ID="lblTeacherPfpCountry" runat="server" Text='<%# Bind("Country") %>'></asp:Label></div>
                                </div>

                                <div class="row">
                                    <div class="col-lg-3 col-md-4 label">Address</div>
                                    <div class="col-lg-9 col-md-8">
                                        <asp:Label ID="lblTeacherPfpAddress" runat="server" Text='<%# Bind("TAddress") %>'></asp:Label></div>
                                </div>

                                <div class="row">
                                    <div class="col-lg-3 col-md-4 label">Phone</div>
                                    <div class="col-lg-9 col-md-8">
                                        <asp:Label ID="lblTeacherPfpMobile" runat="server" Text='<%# Bind("Mobile") %>'></asp:Label></div>
                                </div>

                                <div class="row">
                                    <div class="col-lg-3 col-md-4 label">Email</div>
                                    <div class="col-lg-9 col-md-8">
                                        <asp:Label ID="lblTeacherPfpEmail" runat="server" Text='<%# Bind("email") %>'></asp:Label></div>
                                </div>

                            </div>

                            <div class="tab-pane fade profile-edit pt-3" id="profile-edit">

                                <!-- Profile Edit Form -->


                                <div class="row mb-3">
                                    <label for="fullName" class="col-md-4 col-lg-3 col-form-label">Full Name</label>
                                    <div class="col-md-8 col-lg-9">                                        
                                        <asp:TextBox ID="txtTFullname" class="form-control" runat="server" Text='<%# Bind("FullName") %>'></asp:TextBox>
                                    </div>
                                </div>

                               <%-- <div class="row mb-3">
                                    <label for="about" class="col-md-4 col-lg-3 col-form-label">About</label>
                                    <div class="col-md-8 col-lg-9">
                                        <textarea name="about" class="form-control" id="about" style="height: 100px">Sunt est soluta temporibus accusantium neque nam maiores cumque temporibus. Tempora libero non est unde veniam est qui dolor. Ut sunt iure rerum quae quisquam autem eveniet perspiciatis odit. Fuga sequi sed ea saepe at unde.</textarea>
                                    </div>
                                </div>--%>

                                <div class="row mb-3">
                                    <label for="company" class="col-md-4 col-lg-3 col-form-label">Company</label>
                                    <div class="col-md-8 col-lg-9">
                                        <asp:TextBox ID="txtTCollegename" class="form-control" runat="server" Text='<%# Bind("CollegeName") %>'></asp:TextBox>
                                    </div>
                                </div>

                                <div class="row mb-3">
                                    <label for="Job" class="col-md-4 col-lg-3 col-form-label">Job</label>
                                    <div class="col-md-8 col-lg-9">
                                       <asp:TextBox ID="txtTJob" class="form-control" runat="server" Text='<%# Bind("Job") %>'></asp:TextBox>
                                    </div>
                                </div>

                                <div class="row mb-3">
                                    <label for="Country" class="col-md-4 col-lg-3 col-form-label">Country</label>
                                    <div class="col-md-8 col-lg-9">
                                        <asp:TextBox ID="txtTCountry" class="form-control" runat="server" Text='<%# Bind("Country") %>'></asp:TextBox>
                                    </div>
                                </div>

                                <div class="row mb-3">
                                    <label for="Address" class="col-md-4 col-lg-3 col-form-label">Address</label>
                                    <div class="col-md-8 col-lg-9">
                                        <asp:TextBox ID="txtTAddress" class="form-control" runat="server" Text='<%# Bind("TAddress") %>'></asp:TextBox>
                                    </div>
                                </div>

                                <div class="row mb-3">
                                    <label for="Phone" class="col-md-4 col-lg-3 col-form-label">Phone</label>
                                    <div class="col-md-8 col-lg-9">
                                       <asp:TextBox ID="txtTMobile" MaxLength="10" class="form-control" runat="server" Text='<%# Bind("Mobile") %>'></asp:TextBox>
                                    </div>
                                </div>

                                <div class="row mb-3">
                                    <label for="Email" class="col-md-4 col-lg-3 col-form-label">Email</label>
                                    <div class="col-md-8 col-lg-9">
                                        <asp:TextBox ID="txtTEmail" TextMode="Email" class="form-control" runat="server" Text='<%# Bind("email") %>'></asp:TextBox>
                                    </div>
                                </div>

                                <%--<div class="row mb-3">
                                    <label for="Twitter" class="col-md-4 col-lg-3 col-form-label">Twitter Profile</label>
                                    <div class="col-md-8 col-lg-9">
                                        <input name="twitter" type="text" class="form-control" id="Twitter" value="https://twitter.com/#">
                                    </div>
                                </div>

                                <div class="row mb-3">
                                    <label for="Facebook" class="col-md-4 col-lg-3 col-form-label">Facebook Profile</label>
                                    <div class="col-md-8 col-lg-9">
                                        <input name="facebook" type="text" class="form-control" id="Facebook" value="https://facebook.com/#">
                                    </div>
                                </div>

                                <div class="row mb-3">
                                    <label for="Instagram" class="col-md-4 col-lg-3 col-form-label">Instagram Profile</label>
                                    <div class="col-md-8 col-lg-9">
                                        <input name="instagram" type="text" class="form-control" id="Instagram" value="https://instagram.com/#">
                                    </div>
                                </div>

                                <div class="row mb-3">
                                    <label for="Linkedin" class="col-md-4 col-lg-3 col-form-label">Linkedin Profile</label>
                                    <div class="col-md-8 col-lg-9">
                                        <input name="linkedin" type="text" class="form-control" id="Linkedin" value="https://linkedin.com/#">
                                    </div>
                                </div>--%>

                                <div class="text-center">                                    
                                    <asp:Button ID="BtnUpdateTeacherProfile" class="btn btn-primary" runat="server" Text="Save Changes" OnClick="BtnUpdateTeacherProfile_Click" />
                                </div>
                                <!-- End Profile Edit Form -->

                            </div>



                            <div class="tab-pane fade pt-3" id="profile-change-password">
                                <!-- Change Password Form -->

                                <div class="row mb-3">
                                    <label for="currentPassword" class="col-md-4 col-lg-3 col-form-label">Current Password</label>
                                    <div class="col-md-8 col-lg-9">                                        
                                        <asp:TextBox ID="txtOldpassword" class="form-control" TextMode="Password" runat="server"></asp:TextBox>
                                    </div>
                                </div>

                                <div class="row mb-3">
                                    <label for="newPassword" class="col-md-4 col-lg-3 col-form-label">New Password</label>
                                    <div class="col-md-8 col-lg-9">
                                        
                                        <asp:TextBox ID="txtNewPass" class="form-control" TextMode="Password" runat="server"></asp:TextBox>
                                    </div>
                                </div>

                                <div class="row mb-3">
                                    <label for="renewPassword" class="col-md-4 col-lg-3 col-form-label">Re-enter New Password</label>
                                    <div class="col-md-8 col-lg-9">                                        
                                        <asp:TextBox ID="txtConfiramPass" class="form-control" TextMode="Password" runat="server"></asp:TextBox>
                                    </div>
                                </div>

                                <div class="text-center">
                                    
                                    <asp:Button ID="BtnChangePass" class="btn btn-primary btn-outline-danger" runat="server" Text="Change Password" OnClick="BtnChangePass_Click" />
                                </div>
                                <!-- End Change Password Form -->

                            </div>

                        </div>
                        <!-- End Bordered Tabs -->

                    </div>
                </div>

            </div>
        </div>
    </section>
</asp:Content>

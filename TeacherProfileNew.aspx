<%@ Page Title="" Language="C#" MasterPageFile="~/TeacherLogin/TeacherMaster.Master" AutoEventWireup="true" CodeFile="TeacherProfileNew.aspx.cs" Inherits="TeacherLogin_TeacherProfileNew" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

<style>

.profile-box {
    width: 700px;
    background: white;
    padding: 40px;
    border-radius: 10px;
    margin: 40px auto;
    box-shadow: 0px 0px 10px #dcdcdc;
}

.profile-box h2 {
    margin-bottom: 30px;
    color: #1b2a4e;
    font-weight: bold;
}

.form-group {
    margin-bottom: 20px;
}

.form-group label {
    display: block;
    font-size: 18px;
    margin-bottom: 8px;
    color: #2d3e50;
}

.form-control {
    width: 100%;
    height: 45px;
    border-radius: 6px;
    border: 1px solid #ccc;
    padding-left: 12px;
    font-size: 16px;
}

textarea.form-control {
    height: 90px;
    padding-top: 10px;
    resize: none;
}

.save-btn {
    background: #304ffe;
    color: white;
    border: none;
    padding: 12px 35px;
    border-radius: 6px;
    font-size: 18px;
    cursor: pointer;
}

.save-btn:hover {
    background: #1e40ff;
}

.success-msg {
    color: green;
    font-size: 18px;
    margin-bottom: 20px;
}

</style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<div class="profile-box">

    <h2>Teacher Profile</h2>

    <asp:Label ID="lblMsg" runat="server" CssClass="success-msg"></asp:Label>

    <div class="form-group">
        <label>Full Name</label>
        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control"></asp:TextBox>
    </div>

    <div class="form-group">
        <label>College Name</label>
        <asp:TextBox ID="txtCollegeName" runat="server" CssClass="form-control"></asp:TextBox>
    </div>

    <div class="form-group">
        <label>Job</label>
        <asp:TextBox ID="txtJob" runat="server" CssClass="form-control"></asp:TextBox>
    </div>

    <div class="form-group">
        <label>Address</label>
        <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" CssClass="form-control"></asp:TextBox>
    </div>

    <div class="form-group">
        <label>City</label>
        <asp:TextBox ID="txtCity" runat="server" CssClass="form-control"></asp:TextBox>
    </div>

    <div class="form-group">
        <label>Mobile</label>
        <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control"></asp:TextBox>
    </div>

    <div class="form-group">
        <label>Email</label>
        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"></asp:TextBox>
    </div>

    <asp:Button ID="btnSave" runat="server"
        Text="Save Profile"
        CssClass="save-btn"
        OnClick="btnSave_Click" />

</div>

</asp:Content>
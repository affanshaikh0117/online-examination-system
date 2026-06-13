using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

namespace OnlineExamSystemProject
{
    public partial class forgotPassword : System.Web.UI.Page
    {
        string s = ConfigurationManager.ConnectionStrings["dbcs"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                bindRole();
            }
        }

        protected void Btn_ForgotPwd_Click(object sender, EventArgs e)
        {
            SearchPassword();
            txt_email.Text = string.Empty;
        }
        private void bindRole()
        {
            using (SqlConnection con = new SqlConnection(s))
            {
                SqlCommand cmd = new SqlCommand("select RoleID,RoleName from tblRoles", con);
                try
                {
                    con.Open();
                    ddlRole.DataSource = cmd.ExecuteReader();
                    ddlRole.DataBind();
                    ListItem li = new ListItem("Select Roles", "-1");
                    ddlRole.Items.Insert(0, li);
                }
                catch (Exception ex)
                {
                    
                    lbl_warning.Visible = true;
                    lbl_warning.Text = "Something went wrong. Try again </br>" + ex.Message;
                }
            }
        }

        private void SearchPassword()
        {
            if(ddlRole.SelectedItem.Text=="Admin" || ddlRole.SelectedItem.Text == "Teacher")
            {
                using (SqlConnection con = new SqlConnection(s))
                {
                    SqlCommand cmd = new SqlCommand("select admin_id,admin_email,admin_password from admin where admin_email=@email and RoleID=@role", con);
                    cmd.Parameters.AddWithValue("@email", txt_email.Text);
                    cmd.Parameters.AddWithValue("@role", ddlRole.SelectedValue);
                    try
                    {
                        con.Open();
                        SqlDataReader rd = cmd.ExecuteReader();
                        while (rd.Read())
                        {

                            LblEmail.Text = rd["admin_email"].ToString();
                            LblPass.Text = rd["admin_password"].ToString();
                            viewpwd.Visible = true;
                        }
                    }
                    catch (Exception ex)
                    {
                        Response.Write("<script>alert('" + ex.Message + "')</script>");
                    }
                }
            }
            else if(ddlRole.SelectedItem.Text == "Student")
            {
                using (SqlConnection con = new SqlConnection(s))
                {
                    SqlCommand cmd = new SqlCommand("select user_id,user_email,user_password from users where user_email=@email and RoleID=@role", con);
                    cmd.Parameters.Clear();
                    cmd.Parameters.AddWithValue("@email", txt_email.Text);
                    cmd.Parameters.AddWithValue("@role", ddlRole.SelectedValue);
                    try
                    {
                        con.Open();
                        SqlDataReader rd = cmd.ExecuteReader();
                        while (rd.Read())
                        {

                            LblEmail.Text = rd["user_email"].ToString();
                            LblPass.Text = rd["user_password"].ToString();
                            viewpwd.Visible = true;
                        }
                    }
                    catch (Exception ex)
                    {
                        Response.Write("<script>alert('" + ex.Message + "')</script>");
                    }
                }
            }
            else
            {
                viewpwd.Visible = false;
                lbl_warning.Visible = true;
                lbl_warning.Text = "Something went wrong. Try again </br>";
            }
            
        }
    }
}
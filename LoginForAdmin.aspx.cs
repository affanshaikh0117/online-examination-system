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
    public partial class LoginForAdmin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //if (Session["Useremail"] != null)
            //{
            //    if (!IsPostBack)
            //    {

            //    }
            //}
            //else
            //{
            //    Response.Redirect("~/logout.aspx");
            //}
        }

        string s = ConfigurationManager.ConnectionStrings["dbcs"].ConnectionString;
        
       

        public void SearchLoginUserRole_Name()
        {
            using (SqlConnection con = new SqlConnection(s))
            {
                SqlCommand cmd = new SqlCommand("sp_GetLoginUser_Details", con);
                cmd.Parameters.Clear();
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@roleid",1);
                cmd.Parameters.AddWithValue("@email", txt_email.Text);
                try
                {
                    con.Open();
                    SqlDataReader rd = cmd.ExecuteReader();
                    while (rd.Read())
                    {
                        Session["admin_id"] = rd["admin_id"].ToString();
                        Session["adminname"] = rd["admin_name"].ToString();
                        Session["adminroleid"] = rd["admin_id"].ToString();
                        Session["adminrolename"] = rd["RoleName"].ToString();
                    }
                }
                catch (Exception ex)
                {
                    pnl_warning.Visible = true;
                    lbl_warning.Text = "Something went wrong. Please try after sometime later</br> Contact you developer for this problem" + ex.Message;
                }
            }
        }
        //for login
        protected void Btn_login_Click1(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {

                using (SqlConnection con = new SqlConnection(s))
                {
                    SqlCommand cmd = new SqlCommand("spAdminlogin", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@admin_email", txt_email.Text);
                    cmd.Parameters.AddWithValue("@password", txt_pass.Text);
                    try
                    {
                        con.Open();
                        int value = (int)cmd.ExecuteScalar();
                        if (value == 1)
                        {
                            if (chk_remember.Checked)
                            {
                                HttpCookie user = new HttpCookie("admin_cookies"); //creating cookie object where user_cookies is cookie name
                                user["adminemail"] = txt_email.Text; // cookie content
                                user.Expires = DateTime.Now.AddYears(3); // give the time/duration of cookie
                                Response.Cookies.Add(user); // it gives the response in browser
                            }
                            else
                            {
                                Session["adminemail"] = txt_email.Text;
                            }
                            SearchLoginUserRole_Name();
                            Response.Redirect("~/AdminLogin/home.aspx");
                        }
                        else
                        {
                            pnl_warning.Visible = true;
                            lbl_warning.Text = "Use correct email and password</br>";
                        }

                    }
                    catch (Exception ex)
                    {
                        pnl_warning.Visible = true;
                        lbl_warning.Text = "Something went wrong! Contact your devloper </br>" + ex.Message;
                    }
                }
            }
            else
            {
                pnl_warning.Visible = true;
                lbl_warning.Text = "Please fill all the requirements";
            }
        }
    }
}
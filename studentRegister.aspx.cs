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
    public partial class studentRegister : System.Web.UI.Page
    {
        string s = ConfigurationManager.ConnectionStrings["dbcs"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                bindCourse();
            }
        }
        protected void btn_register_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                
                using (SqlConnection con = new SqlConnection(s))
                {
                    SqlCommand cmd = new SqlCommand("spUsersRegisterinsert", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@user_fname", txt_fname.Text);
                    cmd.Parameters.AddWithValue("@user_lname", txt_lname.Text);
                    cmd.Parameters.AddWithValue("@email", txt_email.Text);
                    cmd.Parameters.AddWithValue("@password", txt_pass.Text);
                    cmd.Parameters.AddWithValue("@course", ddlCourse.SelectedValue);
                    try
                    {
                        con.Open();
                        int value = (int)cmd.ExecuteScalar(); // as procedure return number
                        if (value == 1)
                        {
                            Response.Redirect("~/studentLogin.aspx?register=successfull");
                        }
                        else
                        {
                            pnl_warning.Visible = true;
                            lbl_warning.Text = "Email is already in use";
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

        private void bindCourse()
        {
            using (SqlConnection con = new SqlConnection(s))
            {
                SqlCommand cmd = new SqlCommand("select category_id,category_name from category", con);
                try
                {
                    con.Open();
                    ddlCourse.DataSource = cmd.ExecuteReader();
                    ddlCourse.DataBind();
                    ListItem li = new ListItem("Select Course", "-1");
                    ddlCourse.Items.Insert(0, li);
                }
                catch (Exception ex)
                {

                    lbl_warning.Visible = true;
                    lbl_warning.Text = "Something went wrong. Try again </br>" + ex.Message;
                }
            }
        }
    }
}
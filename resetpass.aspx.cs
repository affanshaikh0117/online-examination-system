using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

namespace OnlineExamSystemProject.TeacherLogin
{
    public partial class resetpass : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void btn_resetpass_Click(object sender, EventArgs e)
        {
            if (IsValid)
            {
                string cs = ConfigurationManager.ConnectionStrings["dbcs"].ConnectionString;
                using (SqlConnection con = new SqlConnection(cs))
                {
                    SqlCommand cmd = new SqlCommand("update admin set admin_password=@adminpass where admin_email=@admin_email", con);
                    cmd.Parameters.AddWithValue("@adminpass", txt_adminewpass.Text);
                    cmd.Parameters.AddWithValue("@admin_email", Session["adminemail"].ToString());
                    try
                    {
                        con.Open();
                        int i = (int)cmd.ExecuteNonQuery();
                        if (i > 0)
                        {
                            Response.Redirect("~/TeacherLogin/TeacherHome.aspx");
                        }
                        else
                        {
                            txt_admipresentpass.Focus();
                            panel_resetpass_warning.Visible = true;
                            lbl_resetpasswarning.Text = "Something went wrong. Can't update. Please try after sometime later</br> ";
                        }
                    }
                    catch (Exception ex)
                    {
                        txt_admipresentpass.Focus();
                        panel_resetpass_warning.Visible = true;
                        lbl_resetpasswarning.Text = "Something went wrong. Please try after sometime later</br> Contact you developer for this problem" + ex.Message;
                    }
                } // end of using 
            }
            else
            {
                txt_admipresentpass.Focus();
                panel_resetpass_warning.Visible = true;
                lbl_resetpasswarning.Text = "You must fill all the requirements";
            }
        }
    }
}
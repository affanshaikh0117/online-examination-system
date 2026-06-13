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
    public partial class addquestion : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string eid = Request.QueryString["eid"];
                if (eid == null)
                {
                    Response.Redirect("~/TeacherLogin/exam.aspx");
                }
                get_SenderID();
            }
        }

        string s = ConfigurationManager.ConnectionStrings["dbcs"].ConnectionString; //string of connection
                                                                                    //for adding the question having exam id
        protected void btn_addquestion_Click(object sender, EventArgs e)
        {
            string eid = Request.QueryString["eid"];
            if (IsValid)
            {
                using (SqlConnection con = new SqlConnection(s))
                {
                    SqlCommand cmd = new SqlCommand("spAddquestion", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@questionname", txt_questionname.Text);
                    cmd.Parameters.AddWithValue("@optionone", txt_optionone.Text);
                    cmd.Parameters.AddWithValue("@optiontwo", txt_optiontwo.Text);
                    cmd.Parameters.AddWithValue("@optionthree", txt_optionthree.Text);
                    cmd.Parameters.AddWithValue("@optionfour", txt_optionfour.Text);
                    cmd.Parameters.AddWithValue("@questionanswer", rdo_correctanswer.SelectedValue);
                    cmd.Parameters.AddWithValue("@examfid", Convert.ToInt32(eid));
                    cmd.Parameters.AddWithValue("@admin_id",Convert.ToInt32(Session["SenderUserID"].ToString()));
                    try
                    {
                        con.Open();
                        int i = cmd.ExecuteNonQuery();
                        if (i > 0)
                        {
                            Response.Redirect("~/TeacherLogin/exam.aspx");
                        }
                        else
                        {
                            txt_questionname.Focus();
                            panel_addquestion_warning.Visible = true;
                            lbl_addquestionwarning.Text = "Try again. Subject is not added";
                        }
                    }
                    catch (Exception ex)
                    {
                        txt_questionname.Focus();
                        panel_addquestion_warning.Visible = true;
                        lbl_addquestionwarning.Text = "Something went wrong. Subject is not added </br>" + ex.Message;
                    }
                } //end of using
            }
            else
            {
                txt_questionname.Focus();
                panel_addquestion_warning.Visible = true;
                lbl_addquestionwarning.Text = "You must fill all the requirements";
            }
        }

        public void get_SenderID()
        {
            string cs = ConfigurationManager.ConnectionStrings["dbcs"].ConnectionString;
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand("select * from admin where admin_email=@email", con);
                cmd.Parameters.AddWithValue("@email", Session["adminemail"].ToString());
                try
                {
                    con.Open();
                    SqlDataReader rd = cmd.ExecuteReader();
                    while (rd.Read())
                    {
                        Session["SenderUserID"] = rd["admin_id"].ToString();
                    }
                }
                catch (Exception ex)
                {
                    Response.Write("<script>alert('" + ex.Message + "')</script>");
                }
            }
        }
    }
}
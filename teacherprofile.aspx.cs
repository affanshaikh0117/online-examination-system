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
    public partial class teacherprofile : System.Web.UI.Page
    {
        string s = ConfigurationManager.ConnectionStrings["dbcs"].ConnectionString;
        //string action ;
        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Redirect("TeacherProfileNew.aspx", false);
            return;
            if (Session["adminemail"] != null && Session["adminrolename"] != null && Session["adminrolename"].ToString() == "Teacher")
            {
                if (!IsPostBack)
                {
                    lblTeacherPfp_pic_Name.Text = Session["adminname"].ToString();
                    if (IsDuplicateRecord())
                    {
                        
                        lblEditprofileError.Text = "";
                        lblEditprofileError.Visible = false;
                        pnl_warning.Visible = false;
                        SearchDataForUp(Convert.ToInt32(Session["admin_id"].ToString()));
                    }
                    else
                    {
                        pnl_warning.Visible = true;
                        lblEditprofileError.Visible = true;
                        lblEditprofileError.Text = string.Format(" {0}", Session["adminname"].ToString()) + " " + " Update your Profile Soon.";
                    }
                }
            }
            else
            {
                Response.Redirect("~/logout.aspx");
            }
        }

        //---------------------------------------------
        //----insert with procedure------
        public Boolean InsertUpdateData2(SqlCommand cmd)
        {
            SqlConnection con = new SqlConnection(s);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Connection = con;
            try
            {
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                cmd.ExecuteNonQuery();
                return true;
            }
            catch (Exception ex)
            {
                string aa = ex.Message;
                return false;
            }
            finally
            {
                con.Close();
                con.Dispose();
            }
        }

        //search record with procedure
        public DataTable GetDataByProc(SqlCommand cmd)
        {
            SqlConnection con = new SqlConnection(s);
            DataTable dt = new DataTable();
            SqlDataAdapter sda = new SqlDataAdapter();
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Connection = con;
            try
            {
                if (con.State == ConnectionState.Closed) { con.Open(); }
                sda.SelectCommand = cmd;
                sda.Fill(dt);
                return dt;
            }
            catch (Exception ex)
            {
                string aa = ex.Message;
                return null;
            }
            finally
            {
                con.Close();
                sda.Dispose();
                con.Dispose();
            }
        }


        //---check record exist or not
        private bool IsDuplicateRecord()
        {
            try
            {
                SqlConnection con = new SqlConnection(s);
                SqlCommand cmd = new SqlCommand("select * from tblTeacherProfile where TeacherID=@ID ");
                cmd.Parameters.Clear();
                cmd.Parameters.AddWithValue("@ID", Convert.ToInt32(Session["admin_id"].ToString()));

                DataTable dt = GetData1(cmd);
                if (dt.Rows.Count >= 1)
                {
                    return true;
                }
                else
                {
                    return false;
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message + "')</script>");
                return false;
            }
        }

        //---GetData by SQL Query---------------
        public DataTable GetData1(SqlCommand cmd)
        {
            SqlConnection con = new SqlConnection(s);
            DataTable dt = new DataTable();

            SqlDataAdapter sda = new SqlDataAdapter();
            cmd.CommandType = CommandType.Text;
            cmd.Connection = con;
            try
            {
                if (con.State == ConnectionState.Closed) { con.Open(); }
                sda.SelectCommand = cmd;
                sda.Fill(dt);
                return dt;
            }
            catch
            {
                return null;
            }
            finally
            {
                con.Close();
                sda.Dispose();
                con.Dispose();
            }
        }


        //---search record by Passing ID
        private void SearchDataForUp(int idd)
        {
            try
            {
                SqlConnection con = new SqlConnection(s);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                using (SqlCommand cmd = new SqlCommand("sp_GetTeacherProfileData", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Clear();

                    cmd.Parameters.AddWithValue("@ID", idd);
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataSet ds = new DataSet();
                        DataTable dt = new DataTable();
                        da.Fill(ds, "dt");
                        con.Close();
                        if (ds.Tables[0].Rows.Count > 0)
                        {
                            Session["sTID"] = ds.Tables[0].Rows[0]["TeacherID"].ToString();
                            lblTeacherPfpFullName.Text= ds.Tables[0].Rows[0]["FullName"].ToString();
                            txtTFullname.Text = ds.Tables[0].Rows[0]["FullName"].ToString();

                            lblTeacherPfpCompany.Text= ds.Tables[0].Rows[0]["CollegeName"].ToString();
                            txtTCollegename.Text = ds.Tables[0].Rows[0]["CollegeName"].ToString();

                            lblTeacherPfpJob.Text = ds.Tables[0].Rows[0]["Job"].ToString();
                            txtTJob.Text= ds.Tables[0].Rows[0]["Job"].ToString();

                            
                            txtTAddress.Text= ds.Tables[0].Rows[0]["TAddress"].ToString();
                            lblTeacherPfpAddress.Text = ds.Tables[0].Rows[0]["TAddress"].ToString();

                            lblTeacherPfpCountry.Text = ds.Tables[0].Rows[0]["City"].ToString();
                            txtTCountry.Text= ds.Tables[0].Rows[0]["City"].ToString();

                            lblTeacherPfpMobile.Text = ds.Tables[0].Rows[0]["Mobile"].ToString();
                            txtTMobile.Text = ds.Tables[0].Rows[0]["Mobile"].ToString();

                            lblTeacherPfpEmail.Text = ds.Tables[0].Rows[0]["email"].ToString();
                            txtTEmail.Text = ds.Tables[0].Rows[0]["email"].ToString();
                            Session["sTpwd"] = ds.Tables[0].Rows[0]["admin_password"].ToString();

                        }
                        else
                        {
                            Response.Write("<script>alert('Error! No Record Found try again...')</script>");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message + "')</script>");
            }
        }

        protected void BtnUpdateTeacherProfile_Click(object sender, EventArgs e)
        {
            try
            {
                if(txtTFullname.Text!=string.Empty && txtTCollegename.Text != string.Empty && txtTAddress.Text != string.Empty &&txtTJob.Text != string.Empty && txtTMobile.Text != string.Empty)
                {
                    if(IsDuplicateRecord())
                    {
                        UpdateProfileRecord();
                        SearchDataForUp(Convert.ToInt32(Session["admin_id"].ToString()));
                    }
                    else
                    {
                        AddProfileRecord();
                        SearchDataForUp(Convert.ToInt32(Session["admin_id"].ToString()));
                    }

                }
                else
                {
                    pnl_warning.Visible = true;
                    lblEditprofileError.Text = "Enter all record </br>" ;
                }
            }
            catch (Exception ex)
            {
                pnl_warning.Visible = true;
                lblEditprofileError.Text = "Something went wrong! Contact your devloper </br>" + ex.Message;
            }
        }

        private void AddProfileRecord()
        {
            try
            {
                SqlCommand cmd = new SqlCommand("spInsertTeacherProfileData");
                cmd.Parameters.Clear();
                cmd.Parameters.AddWithValue("@TeacherID", Convert.ToInt32(Session["admin_id"].ToString()));
                cmd.Parameters.AddWithValue("@FullName", txtTFullname.Text);
                cmd.Parameters.AddWithValue("@CollegeName", txtTCollegename.Text);
                cmd.Parameters.AddWithValue("@Job", txtTJob.Text);
                cmd.Parameters.AddWithValue("@TAddress", txtTAddress.Text);
                cmd.Parameters.AddWithValue("@City", txtTCountry.Text);
                cmd.Parameters.AddWithValue("@Mobile", txtTMobile.Text);
                cmd.Parameters.AddWithValue("@email", txtTEmail.Text);
                cmd.Parameters.AddWithValue("@Tstatus", "Active");                
                if (InsertUpdateData2(cmd))
                {
                    pnl_warning.Visible = false; lblEditprofileError.Text = "";
                    Response.Write("<script>alert('Record is ADDED Successfully')</script>");
                    
                }
                else
                {
                    Response.Write("<script>alert('Error try again...')</script>");
                }
                
            }
            catch (Exception ex)
            {
                pnl_warning.Visible = true;
                lblEditprofileError.Text = "Something went wrong! Contact your devloper </br>" + ex.Message;
            }
        }

        private void UpdateProfileRecord()
        {
            try
            {
                SqlCommand cmd = new SqlCommand("spUpdateTeacherProfileData");
                cmd.Parameters.Clear();
                cmd.Parameters.AddWithValue("@TeacherID", Convert.ToInt32(Session["admin_id"].ToString()));
                cmd.Parameters.AddWithValue("@FullName", txtTFullname.Text);
                cmd.Parameters.AddWithValue("@CollegeName", txtTCollegename.Text);
                cmd.Parameters.AddWithValue("@Job", txtTJob.Text);
                cmd.Parameters.AddWithValue("@TAddress", txtTAddress.Text);
                cmd.Parameters.AddWithValue("@City", txtTCountry.Text);
                cmd.Parameters.AddWithValue("@Mobile", txtTMobile.Text);
                cmd.Parameters.AddWithValue("@email", txtTEmail.Text);
                cmd.Parameters.AddWithValue("@Tstatus", "Active");
                if (InsertUpdateData2(cmd))
                {
                    pnl_warning.Visible = false; lblEditprofileError.Text = "";
                    Response.Write("<script>alert('Record is Updated Successfully')</script>");

                }
                else
                {
                    Response.Write("<script>alert('Error try again...')</script>");
                }

            }
            catch (Exception ex)
            {
                pnl_warning.Visible = true;
                lblEditprofileError.Text = "Something went wrong! Contact your devloper </br>" + ex.Message;
            }
        }

        protected void BtnChangePass_Click(object sender, EventArgs e)
        {
            try
            {
                if(txtOldpassword.Text!=string.Empty && txtNewPass.Text!=string.Empty && txtConfiramPass.Text!=string.Empty)
                {
                    if (txtOldpassword.Text.Trim() == Session["sTpwd"].ToString())
                    {
                        pnl_warning.Visible = false;
                        if (txtConfiramPass.Text.Trim() == txtNewPass.Text.Trim())
                        {
                            updatechangepassword();
                        }
                        else
                        {
                            clerpass();
                            pnl_warning.Visible = true;
                            lblEditprofileError.Text = "Your enterd current wrong password! Contact your devloper </br>";
                        }
                    }
                    else
                    {
                        clerpass();
                        pnl_warning.Visible = true;
                        lblEditprofileError.Text = "Your enterd current wrong password! Contact your devloper </br>";
                    }
                }
                else
                {
                    clerpass();
                    pnl_warning.Visible = true;
                    lblEditprofileError.Text = "Your enterd current wrong password! Contact your devloper </br>";
                }

            }
            catch (Exception ex)
            {
                clerpass();
                pnl_warning.Visible = true;
                lblEditprofileError.Text = "Something went wrong! Contact your devloper </br>" + ex.Message;
            }
        }

        private void updatechangepassword()
        {
            try
            {
                SqlCommand cmd = new SqlCommand("spUpdateTeacherPass");
                cmd.Parameters.Clear();
                cmd.Parameters.AddWithValue("@ID", Convert.ToInt32(Session["admin_id"].ToString()));
                cmd.Parameters.AddWithValue("@pass",txtNewPass.Text.Trim());
                if(InsertUpdateData2(cmd))
                {
                    pnl_warning.Visible = false; lblEditprofileError.Text = "";
                    Response.Write("<script>alert('Changed Successfully')</script>");
                }
                else
                {
                    Response.Write("<script>alert('Error try again...')</script>");
                }
            }
            catch (Exception ex)
            {
                clerpass();
                pnl_warning.Visible = true;
                lblEditprofileError.Text = "Something went wrong! Contact your devloper </br>" + ex.Message;
            }

        }

        private void clerpass()
        {
            txtOldpassword.Focus();
            txtOldpassword.Text = txtNewPass.Text = txtConfiramPass.Text = "";
            
        }
        //-------------------------------------
    }
}
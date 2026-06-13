using System;
using System.Data.SqlClient;

public partial class TeacherLogin_TeacherProfileNew : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(
        @"Data Source=IMRAN\SQLEXPRESS;Initial Catalog=OnlineExamDB;Integrated Security=True");

    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        try
        {
            con.Open();

            string query = @"INSERT INTO dbo.tblTeacherProfile
            (TeacherID, FullName, CollegeName, Job, TAddress, City, Mobile, email, Tstatus)

            VALUES

            (@TeacherID, @FullName, @CollegeName, @Job, @TAddress, @City, @Mobile, @email, @Tstatus)";

            SqlCommand cmd = new SqlCommand(query, con);

            cmd.Parameters.AddWithValue("@TeacherID", new Random().Next(100, 9999));
            cmd.Parameters.AddWithValue("@FullName", txtFullName.Text);
            cmd.Parameters.AddWithValue("@CollegeName", txtCollegeName.Text);
            cmd.Parameters.AddWithValue("@Job", txtJob.Text);
            cmd.Parameters.AddWithValue("@TAddress", txtAddress.Text);
            cmd.Parameters.AddWithValue("@City", txtCity.Text);
            cmd.Parameters.AddWithValue("@Mobile", txtMobile.Text);
            cmd.Parameters.AddWithValue("@email", txtEmail.Text);
            cmd.Parameters.AddWithValue("@Tstatus", "Active");

            cmd.ExecuteNonQuery();

            lblMsg.Text = "Profile Saved Successfully";

            con.Close();
        }
        catch (Exception ex)
        {
            lblMsg.Text = ex.Message;
        }
    }
}
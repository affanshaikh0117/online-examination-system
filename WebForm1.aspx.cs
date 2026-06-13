using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using System.Text;
using System.IO;
using System.Drawing;
using System.Timers;


namespace OnlineExamSystemProject
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        string s = ConfigurationManager.ConnectionStrings["dbcs"].ConnectionString;
        DataTable dt = new DataTable();
        int time_count = 30;
        //SqlConnection con;
        SqlCommand cmd, cmd1;
        SqlDataReader dr;
        SqlDataAdapter da;
        DataSet ds = new DataSet();
        Int32 maxrow;
        public static int count;
        public static int inc;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                SearchDateAndTime();

                TimeSpan time = TimeSpan.FromSeconds(Convert.ToInt32(Label1.Text) * 60);
                string str = time.ToString(@"hh\:mm\:ss");
                Label1.Text = str;

                Session["Useremail"] = "coderbaba@gmail.com";
                Session["exam_fid"] = "2";
                Session["c_fid"] = "3";
                txtanswer.Visible = true;
                BindGrid();
            }
            
        }


        protected void Timer1_Tick(object sender, EventArgs e)
        {
            TimeSpan result = TimeSpan.FromSeconds(TimeSpan.Parse(Label1.Text).TotalSeconds - 1);
            string fromTimeString = result.ToString(@"hh\:mm\:ss");
            Label1.Text = fromTimeString;

            //try
            //{
            //    getanser();
            //    if (rboption.SelectedItem.Text == TxtAnsValues.Text)
            //    {
            //        count = count + 1;

            //    }
            //}
            //catch
            //{

            //}

            //inc = inc + 1;
            //if (inc != maxrow)
            //{
            //    rboption.Items.Clear();
            //    lblqid.Text = ds.Tables["question"].Rows[inc][0].ToString();
            //    lblquestion.Text = ds.Tables["question"].Rows[inc][1].ToString();
            //    rboption.Items.Add(ds.Tables["question"].Rows[inc][2].ToString());
            //    rboption.Items.Add(ds.Tables["question"].Rows[inc][3].ToString());
            //    rboption.Items.Add(ds.Tables["question"].Rows[inc][4].ToString());
            //    rboption.Items.Add(ds.Tables["question"].Rows[inc][5].ToString());
            //    txtanswer.Text = ds.Tables["question"].Rows[inc][6].ToString();
            //}
            //else
            //{
            //    rboption.Items.Clear();
            //    lblquestion.Text = "";
            //    lblmessage.Text = "Exam Over";
            //    Timer1.Enabled = false;
            //    lblmark.Text = count.ToString();
            //    double score = (ds.Tables[0].Rows.Count / Convert.ToDouble(lblmark.Text)) * 100;
            //    SqlConnection con = new SqlConnection(s);

            //    cmd1 = new SqlCommand("insert into score values ('" + Session["Useremail"].ToString() + "','" + Convert.ToInt32(Session["exam_fid"].ToString()) + "','" + Convert.ToInt32(Session["c_fid"].ToString()) + "','" + score + "' )", con);
            //    cmd1.ExecuteNonQuery();

            //    count = 0;
            //    inc = 0;
            //}

        }

        public void SearchDateAndTime()
        {
            using (SqlConnection con = new SqlConnection(s))
            {
                SqlCommand cmd = new SqlCommand();

                cmd.CommandText = "select exam_duration from exam where exam_id=2";
                // cmd.Parameters.AddWithValue("@ID", qid);
                cmd.Connection = con;
                try
                {
                    con.Open();
                    SqlDataReader rd = cmd.ExecuteReader();
                    while (rd.Read())
                    {
                        Label1.Text = rd["exam_duration"].ToString();
                        //Session["Oktime"] = rd["start_at"].ToString();                        
                    }
                }
                catch (Exception ex)
                {
                    Response.Write("<script>alert('" + ex.Message + "')</script>");
                }
            }
        }


        public void BindGrid()
        {

            SqlConnection con = new SqlConnection(s);
            con.Open();
            da = new SqlDataAdapter("select * from question where exam_fid=2", con);
            da.Fill(ds, "question");
            maxrow = Convert.ToInt32(ds.Tables["question"].Rows.Count);
            NavigateRecords();
            con.Close();
        }

        public void NavigateRecords()
        {
            if (inc != maxrow)
            {
                //rboption.Items.Clear();
                lblqid.Text = ds.Tables["question"].Rows[inc][0].ToString();
                lblquestion.Text = ds.Tables["question"].Rows[inc][1].ToString();
                rboption.Items.Add(ds.Tables["question"].Rows[inc][2].ToString());
                rboption.Items.Add(ds.Tables["question"].Rows[inc][3].ToString());
                rboption.Items.Add(ds.Tables["question"].Rows[inc][4].ToString());
                rboption.Items.Add(ds.Tables["question"].Rows[inc][5].ToString());
                txtanswer.Text = ds.Tables["question"].Rows[inc][6].ToString();
            }
        }

        protected void btnnext_Click(object sender, EventArgs e)
        {
            getanser();
            
            if (rboption.SelectedItem.Text == TxtAnsValues.Text)
            {
                count = count + 1;
            }
            inc = inc + 1;
            if (inc != maxrow)
            {
                rboption.Items.Clear();
                lblqid.Text = ds.Tables["question"].Rows[inc][0].ToString();
                lblquestion.Text = ds.Tables["question"].Rows[inc][1].ToString();
                rboption.Items.Add(ds.Tables["question"].Rows[inc][2].ToString());
                rboption.Items.Add(ds.Tables["question"].Rows[inc][3].ToString());
                rboption.Items.Add(ds.Tables["question"].Rows[inc][4].ToString());
                rboption.Items.Add(ds.Tables["question"].Rows[inc][5].ToString());
                txtanswer.Text = ds.Tables["question"].Rows[inc][6].ToString();
            }
            else
            {
                rboption.Items.Clear();
                lblquestion.Text = "";
                lblmessage.Text = "Exam Over";
                lblmark.Text = count.ToString();
                double score = (ds.Tables[0].Rows.Count / Convert.ToDouble(lblmark.Text)) * 100;
                SqlConnection con = new SqlConnection(s);
                con.Open();
                cmd1 = new SqlCommand("insert into score values ('" + Session["Useremail"].ToString() + "','" + Convert.ToInt32(Session["exam_fid"].ToString()) + "','" + Convert.ToInt32(Session["c_fid"].ToString()) + "','" + score + "' )", con);
                cmd1.ExecuteNonQuery();
                count = 0;
                inc = 0;
            }
        }

        private void getanser()
        {           

            if (txtanswer.Text == "1")
            {
                using (SqlConnection con = new SqlConnection(s))
                {
                    cmd = new SqlCommand();
                    cmd.CommandText = "select top 1 question_one from question where question_id=@qid and exam_fid=@eid";
                    cmd.Parameters.Clear();
                    cmd.Parameters.AddWithValue("@qid", 3);
                    cmd.Parameters.AddWithValue("@eid", 2);
                    cmd.Connection = con;
                    try
                    {
                        con.Open();
                        dr = cmd.ExecuteReader();
                        while (dr.Read())
                        {
                            TxtAnsValues.Text = dr["question_one"].ToString();
                        }
                    }
                    catch (Exception ex)
                    {
                        Response.Write("<script>alert('" + ex.Message + "')</script>");
                    }
                }
            }
            else if (txtanswer.Text == "2")
            {
                using (SqlConnection con = new SqlConnection(s))
                {
                    cmd = new SqlCommand();
                    cmd.CommandText = "select top 1 question_two from question where question_id=@qid and exam_fid=@eid";
                    cmd.Parameters.Clear();
                    cmd.Parameters.AddWithValue("@qid", 3);
                    cmd.Parameters.AddWithValue("@eid", 2);
                    cmd.Connection = con;
                    try
                    {
                        con.Open();
                        dr = cmd.ExecuteReader();
                        while (dr.Read())
                        {
                            TxtAnsValues.Text = dr["question_two"].ToString();
                        }
                    }
                    catch (Exception ex)
                    {
                        Response.Write("<script>alert('" + ex.Message + "')</script>");
                    }
                }
            }
            else if (txtanswer.Text == "3")
            {
                using (SqlConnection con = new SqlConnection(s))
                {
                    cmd = new SqlCommand();
                    cmd.CommandText = "select top 1 question_three from question where question_id=@qid and exam_fid=@eid";
                    cmd.Parameters.Clear();
                    cmd.Parameters.AddWithValue("@qid", 3);
                    cmd.Parameters.AddWithValue("@eid", 2);
                    cmd.Connection = con;
                    try
                    {
                        con.Open();
                        dr = cmd.ExecuteReader();
                        while (dr.Read())
                        {
                            TxtAnsValues.Text = dr["question_three"].ToString();
                        }
                    }
                    catch (Exception ex)
                    {
                        Response.Write("<script>alert('" + ex.Message + "')</script>");
                    }
                }
            }
            else if (txtanswer.Text == "4")
            {
                using (SqlConnection con = new SqlConnection(s))
                {
                    cmd = new SqlCommand();
                    cmd.CommandText = "select top 1 question_four from question where question_id=@qid and exam_fid=@eid";
                    cmd.Parameters.Clear();
                    cmd.Parameters.AddWithValue("@qid", 3);
                    cmd.Parameters.AddWithValue("@eid", 2);
                    cmd.Connection = con;
                    try
                    {
                        con.Open();
                        dr = cmd.ExecuteReader();
                        while (dr.Read())
                        {
                            TxtAnsValues.Text = dr["question_four"].ToString();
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

            }
        }

    }
}
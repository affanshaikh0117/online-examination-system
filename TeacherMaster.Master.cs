using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace OnlineExamSystemProject.TeacherLogin
{
    public partial class TeacherMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                if (Session["adminemail"]!=null && Session["adminrolename"] !=null && Session["adminrolename"].ToString()=="Teacher")
                {
                    lblTeachername.Text = Session["adminname"].ToString();
                    lblTname.Text = Session["adminname"].ToString();
                }
                else
                {
                    Response.Redirect("~/logout.aspx");
                }
            }
            
        }
    }
}
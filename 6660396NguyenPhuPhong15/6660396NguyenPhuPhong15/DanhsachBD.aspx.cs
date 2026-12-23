using System;
using System.Data.SqlClient;
using System.Web.Configuration;

namespace _6660396NguyenPhuPhong15
{
    public partial class DanhsachBD : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string constring = WebConfigurationManager.ConnectionStrings["qlthuvien"].ConnectionString;
            SqlConnection con = new SqlConnection(constring);
            con.Open();
            SqlCommand cmd = new SqlCommand("select * from BANDOC", con);
            gvBD.DataSource = cmd.ExecuteReader();
            gvBD.DataBind();
            con.Close();
        }
    }
}

using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Configuration;

namespace _6660396NguyenPhuPhong15
{
    public partial class TimKiemBD : System.Web.UI.Page
    {
        protected void btntim_Click(object sender, EventArgs e)
        {
            string constring = WebConfigurationManager.ConnectionStrings["qlthuvien"].ConnectionString;
            SqlConnection con = new SqlConnection(constring);
            con.Open();
            SqlCommand cmd = new SqlCommand("pro_TimBD", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@mabd", txtmabd.Text);
            gvKQ.DataSource = cmd.ExecuteReader();
            gvKQ.DataBind();
            con.Close();
        }
    }
}

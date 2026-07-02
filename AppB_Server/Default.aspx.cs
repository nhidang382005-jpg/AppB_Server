using System;
using System.Web;

namespace AppB_Server
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Nhận dữ liệu khi AppA gọi sang
            if (!IsPostBack)
            {
                if (Request.QueryString["name"] != null && Request.QueryString["price"] != null)
                {
                    lblTen.Text = Request.QueryString["name"];
                    lblGia.Text = Request.QueryString["price"];
                }
            }
        }

        protected void btnSendBack_Click(object sender, EventArgs e)
        {
            // Lấy nội dung tin nhắn phản hồi
            string message = txtPhanHoi.Text;

            // Gửi ngược lại cho AppA qua địa chỉ Alias trên IIS
            // Đảm bảo trên IIS bạn đặt tên Alias cho AppA là "AppA_Client"
            string urlAppA = "http://localhost/AppA_Client/Default.aspx?msg=" + Server.UrlEncode(message);

            Response.Redirect(urlAppA);
        }
    }
}
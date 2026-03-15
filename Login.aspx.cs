using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using FootballShop;

public partial class Login : Page
{
    private DataAccess dataAccess = new DataAccess();

    protected void Page_Load(object sender, EventArgs e)
    {
        // Nếu đã đăng nhập, chuyển về trang chủ
        if (Session["User"] != null)
        {
            Response.Redirect("Default.aspx");
        }

        // Kiểm tra nếu có return URL
        if (!IsPostBack && Request.QueryString["ReturnUrl"] != null)
        {
            // Hiển thị thông báo cần đăng nhập để tiếp tục
            ShowAlert("Vui lòng đăng nhập để tiếp tục.");
        }
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        try
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
            {
                ShowAlert("Vui lòng nhập đầy đủ tên đăng nhập và mật khẩu.");
                return;
            }

            // Kiểm tra thông tin đăng nhập
            string sql = @"SELECT CustomerID, Username, FullName, Address, Phone, Role 
                          FROM Customers 
                          WHERE Username = @Username AND Password = @Password";

            SqlParameter[] parameters = {
                dataAccess.CreateParameter("@Username", username),
                dataAccess.CreateParameter("@Password", password)
            };

            DataTable dtUser = dataAccess.GetDataTable(sql, parameters);

            if (dtUser.Rows.Count > 0)
            {
                // Đăng nhập thành công
                DataRow user = dtUser.Rows[0];
                
                // Lưu thông tin vào Session
                Session["User"] = dtUser;
                Session["UserID"] = user["CustomerID"];
                Session["Username"] = user["Username"];
                Session["FullName"] = user["FullName"];
                Session["Role"] = user["Role"];

                // Nếu chọn ghi nhớ đăng nhập
                if (chkRemember.Checked)
                {
                    // Tạo cookie lưu thông tin đăng nhập (7 ngày)
                    Response.Cookies["Username"].Value = username;
                    Response.Cookies["Username"].Expires = DateTime.Now.AddDays(7);
                    Response.Cookies["Password"].Value = password;
                    Response.Cookies["Password"].Expires = DateTime.Now.AddDays(7);
                }
                else
                {
                    // Xóa cookie nếu không chọn ghi nhớ
                    if (Request.Cookies["Username"] != null)
                    {
                        Response.Cookies["Username"].Expires = DateTime.Now.AddDays(-1);
                    }
                    if (Request.Cookies["Password"] != null)
                    {
                        Response.Cookies["Password"].Expires = DateTime.Now.AddDays(-1);
                    }
                }

                // Kiểm tra Return URL
                string returnUrl = Request.QueryString["ReturnUrl"];
                if (!string.IsNullOrEmpty(returnUrl) && IsValidReturnUrl(returnUrl))
                {
                    Response.Redirect(returnUrl);
                }
                else
                {
                    // Chuyển về trang chủ theo role
                    if (user["Role"].ToString() == "Admin")
                    {
                        Response.Redirect("Admin/Default.aspx");
                    }
                    else
                    {
                        Response.Redirect("Default.aspx");
                    }
                }
            }
            else
            {
                // Đăng nhập thất bại
                ShowAlert("Tên đăng nhập hoặc mật khẩu không đúng. Vui lòng thử lại.");
            }
        }
        catch (Exception ex)
        {
            ShowAlert("Đã xảy ra lỗi trong quá trình đăng nhập. Vui lòng thử lại sau.");
            System.Diagnostics.Debug.WriteLine("Login error: " + ex.Message);
        }
    }

    private bool IsValidReturnUrl(string returnUrl)
    {
        // Kiểm tra Return URL có hợp lệ không (tránh open redirect)
        return !string.IsNullOrEmpty(returnUrl) && 
               returnUrl.StartsWith("/") && 
               !returnUrl.Contains("//") && 
               !returnUrl.ToLower().Contains("javascript:") && 
               !returnUrl.ToLower().Contains("data:");
    }

    private void ShowAlert(string message)
    {
        pnlAlert.Visible = true;
        lblAlert.Text = message;
        pnlSuccess.Visible = false;
    }

    private void ShowSuccess(string message)
    {
        pnlSuccess.Visible = true;
        lblSuccess.Text = message;
        pnlAlert.Visible = false;
    }
}

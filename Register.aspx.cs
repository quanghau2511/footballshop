using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using FootballShop;

public partial class Register : Page
{
    private DataAccess dataAccess = new DataAccess();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Redirect if user is already logged in
            if (Session["User"] != null)
            {
                Response.Redirect("Default.aspx");
            }
        }
    }

    protected void btnRegister_Click(object sender, EventArgs e)
    {
        try
        {
            if (Page.IsValid)
            {
                string username = txtUsername.Text.Trim();
                string fullName = txtFullName.Text.Trim();
                string email = txtEmail.Text.Trim();
                string password = txtPassword.Text;
                string phone = txtPhone.Text.Trim();
                string address = txtAddress.Text.Trim();

                // Check if username already exists
                if (IsUsernameExists(username))
                {
                    ShowAlert("Tên đăng nhập đã tồn tại!");
                    return;
                }

                // Check if email already exists
                if (IsEmailExists(email))
                {
                    ShowAlert("Email đã được sử dụng!");
                    return;
                }

                // Insert new customer
                string sql = @"INSERT INTO Customers (Username, Password, FullName, Email, Phone, Address, Role) 
                             VALUES (@Username, @Password, @FullName, @Email, @Phone, @Address, 'User')";

                var parameters = new[] {
                    dataAccess.CreateParameter("@Username", username),
                    dataAccess.CreateParameter("@Password", password), // In production, hash the password
                    dataAccess.CreateParameter("@FullName", fullName),
                    dataAccess.CreateParameter("@Email", email),
                    dataAccess.CreateParameter("@Phone", phone),
                    dataAccess.CreateParameter("@Address", address)
                };

                int result = dataAccess.ExecuteNonQuery(sql, parameters);

                if (result > 0)
                {
                    ShowSuccess("Đăng ký thành công! Vui lòng đăng nhập.");
                    
                    // Clear form
                    txtUsername.Text = "";
                    txtFullName.Text = "";
                    txtEmail.Text = "";
                    txtPassword.Text = "";
                    txtConfirmPassword.Text = "";
                    txtPhone.Text = "";
                    txtAddress.Text = "";
                    chkAgree.Checked = false;

                    // Redirect to login after 2 seconds
                    Response.AddHeader("REFRESH", "2;URL=Login.aspx");
                }
                else
                {
                    ShowAlert("Đăng ký thất bại. Vui lòng thử lại.");
                }
            }
        }
        catch (Exception ex)
        {
            ShowAlert("Lỗi khi đăng ký: " + ex.Message);
        }
    }

    protected void cvAgree_ServerValidate(object source, ServerValidateEventArgs args)
    {
        args.IsValid = chkAgree.Checked;
    }

    private bool IsUsernameExists(string username)
    {
        try
        {
            string sql = "SELECT COUNT(*) FROM Customers WHERE Username = @Username";
            var parameters = new[] { dataAccess.CreateParameter("@Username", username) };
            
            object result = dataAccess.ExecuteScalar(sql, parameters);
            return Convert.ToInt32(result) > 0;
        }
        catch
        {
            return false;
        }
    }

    private bool IsEmailExists(string email)
    {
        try
        {
            string sql = "SELECT COUNT(*) FROM Customers WHERE Email = @Email";
            var parameters = new[] { dataAccess.CreateParameter("@Email", email) };
            
            object result = dataAccess.ExecuteScalar(sql, parameters);
            return Convert.ToInt32(result) > 0;
        }
        catch
        {
            return false;
        }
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

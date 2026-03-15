using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using FootballShop;

public partial class Contact : Page
{
    private DataAccess dataAccess = new DataAccess();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            UpdateUserInterface();
        }
    }

    private void UpdateUserInterface()
    {
        if (Session["User"] != null)
        {
            DataTable user = (DataTable)Session["User"];
            string fullName = user.Rows[0]["FullName"].ToString();
            string role = user.Rows[0]["Role"].ToString();
            
            lblUser.Text = "Xin chào, " + fullName;
            lnkLogin.Visible = false;
            lnkLogout.Visible = true;
            
            if (role == "Admin")
            {
                lnkAdmin.Visible = true;
            }
            else
            {
                lnkAdmin.Visible = false;
            }
        }
        else
        {
            lblUser.Text = "";
            lnkLogin.Visible = true;
            lnkLogout.Visible = false;
            lnkAdmin.Visible = false;
        }

        UpdateCartCount();
    }

    private void UpdateCartCount()
    {
        int cartCount = 0;
        if (Session["Cart"] != null)
        {
            DataTable cart = (DataTable)Session["Cart"];
            cartCount = cart.Rows.Count;
        }
        lnkCart.Text = "Giỏ hàng (" + cartCount + ")";
    }

    protected void btnSend_Click(object sender, EventArgs e)
    {
        try
        {
            if (Page.IsValid)
            {
                // In a real application, you would save this to database or send email
                // For demo purposes, we'll just show success message
                
                string name = txtName.Text.Trim();
                string email = txtEmail.Text.Trim();
                string phone = txtPhone.Text.Trim();
                string subject = txtSubject.Text.Trim();
                string message = txtMessage.Text.Trim();
                bool sendCopy = chkCopy.Checked;

                // Log the contact message (in real app, save to database)
                System.Diagnostics.Debug.WriteLine("Contact Form Submission:");
                System.Diagnostics.Debug.WriteLine("Name: " + name);
                System.Diagnostics.Debug.WriteLine("Email: " + email);
                System.Diagnostics.Debug.WriteLine("Phone: " + phone);
                System.Diagnostics.Debug.WriteLine("Subject: " + subject);
                System.Diagnostics.Debug.WriteLine("Message: " + message);
                System.Diagnostics.Debug.WriteLine("Send Copy: " + sendCopy);

                // Show success message
                ShowSuccess("Cảm ơn bạn đã liên hệ! Chúng tôi sẽ phản hồi trong vòng 24 giờ.");

                // Clear form
                txtName.Text = "";
                txtEmail.Text = "";
                txtPhone.Text = "";
                txtSubject.Text = "";
                txtMessage.Text = "";
                chkCopy.Checked = false;
            }
        }
        catch (Exception ex)
        {
            ShowAlert("Lỗi khi gửi tin nhắn: " + ex.Message);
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

    protected void lnkLogin_Click(object sender, EventArgs e)
    {
        Response.Redirect("Login.aspx?ReturnUrl=" + Server.UrlEncode(Request.Url.PathAndQuery));
    }

    protected void lnkLogout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        UpdateUserInterface();
    }

    protected void lnkCart_Click(object sender, EventArgs e)
    {
        Response.Redirect("Cart.aspx");
    }

    protected void lnkAdmin_Click(object sender, EventArgs e)
    {
        Response.Redirect("Admin/ManageProducts.aspx");
    }
}

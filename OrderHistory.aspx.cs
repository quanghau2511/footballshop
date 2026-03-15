using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using FootballShop;

public partial class OrderHistory : Page
{
    private DataAccess dataAccess = new DataAccess();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Check if user is logged in
            if (Session["User"] == null)
            {
                Response.Redirect("Login.aspx?ReturnUrl=" + Server.UrlEncode(Request.Url.PathAndQuery));
                return;
            }

            // Check if user is Admin - if so, redirect to admin dashboard
            DataTable user = (DataTable)Session["User"];
            string role = user.Rows[0]["Role"].ToString();
            if (role == "Admin")
            {
                Response.Redirect("Admin/Default.aspx");
                return;
            }

            LoadOrderHistory();
            UpdateUserInterface();
        }
    }

    #region Order History
    private void LoadOrderHistory()
    {
        try
        {
            DataTable user = (DataTable)Session["User"];
            int customerId = Convert.ToInt32(user.Rows[0]["CustomerID"]);

            string sql = @"SELECT OrderID, OrderDate, TotalAmount, Status 
                          FROM Orders 
                          WHERE CustomerID = @CustomerID 
                          ORDER BY OrderDate DESC";

            var parameters = new[] { dataAccess.CreateParameter("@CustomerID", customerId) };
            DataTable orders = dataAccess.GetDataTable(sql, parameters);

            gvOrders.DataSource = orders;
            gvOrders.DataBind();
        }
        catch (Exception ex)
        {
            ShowAlert("Lỗi khi tải lịch sử đơn hàng: " + ex.Message);
        }
    }

    protected string GetStatusText(string status)
    {
        switch (status.ToLower())
        {
            case "pending":
                return "Chờ xử lý";
            case "processing":
                return "Đang xử lý";
            case "completed":
                return "Hoàn thành";
            case "cancelled":
                return "Đã hủy";
            default:
                return status;
        }
    }

    protected string GetStatusBadgeClass(string status)
    {
        switch (status.ToLower())
        {
            case "pending":
                return "warning";
            case "processing":
                return "info";
            case "completed":
                return "success";
            case "cancelled":
                return "danger";
            default:
                return "secondary";
        }
    }

    private void LoadOrderDetails(int orderId)
    {
        try
        {
            // Load order information
            string sql = @"SELECT OrderID, OrderDate, TotalAmount, Status 
                          FROM Orders 
                          WHERE OrderID = @OrderID";

            var parameters = new[] { dataAccess.CreateParameter("@OrderID", orderId) };
            DataTable order = dataAccess.GetDataTable(sql, parameters);

            if (order.Rows.Count > 0)
            {
                DataRow row = order.Rows[0];
                lblOrderID.Text = row["OrderID"].ToString();
                lblOrderDate.Text = Convert.ToDateTime(row["OrderDate"]).ToString("dd/MM/yyyy HH:mm");
                lblOrderStatus.Text = GetStatusText(row["Status"].ToString());
                lblOrderTotal.Text = Convert.ToDecimal(row["TotalAmount"]).ToString("N0") + " VNĐ";

                // Load order details
                sql = @"SELECT od.Quantity, od.Price, p.ProductName, 
                               (od.Quantity * od.Price) AS Total
                        FROM OrderDetails od
                        INNER JOIN Products p ON od.ProductID = p.ProductID
                        WHERE od.OrderID = @OrderID";

                DataTable orderDetails = dataAccess.GetDataTable(sql, parameters);
                gvOrderDetails.DataSource = orderDetails;
                gvOrderDetails.DataBind();
            }
        }
        catch (Exception ex)
        {
            ShowAlert("Lỗi khi tải chi tiết đơn hàng: " + ex.Message);
        }
    }
    #endregion

    #region User Interface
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
    #endregion

    #region Helper Methods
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
    #endregion

    #region Event Handlers
    protected void gvOrders_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "ViewDetails")
        {
            int orderId = Convert.ToInt32(e.CommandArgument);
            LoadOrderDetails(orderId);
            
            // Show modal using JavaScript
            ScriptManager.RegisterStartupScript(this, GetType(), "showModal", 
                "$('#orderDetailsModal').modal('show');", true);
        }
    }

    protected void gvOrders_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        // Không cần xử lý ở đây vì đã sử dụng TemplateField với GetStatusText và GetStatusBadgeClass
        // Nếu cần xử lý thêm, hãy sử dụng FindControl để tìm control cụ thể
    }

    protected void lnkLogin_Click(object sender, EventArgs e)
    {
        Response.Redirect("Login.aspx?ReturnUrl=" + Server.UrlEncode(Request.Url.PathAndQuery));
    }

    protected void lnkLogout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        Response.Redirect("Default.aspx");
    }

    protected void lnkCart_Click(object sender, EventArgs e)
    {
        Response.Redirect("Cart.aspx");
    }

    protected void lnkAdmin_Click(object sender, EventArgs e)
    {
        Response.Redirect("Admin/ManageProducts.aspx");
    }
    #endregion
}

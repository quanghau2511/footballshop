using System;
using System.Data;
using System.Web.UI;
using FootballShop;

public partial class Admin_Default : Page
{
    private DataAccess dataAccess = new DataAccess();

    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            // Kiểm tra quyền Admin
            if (Session["User"] == null || Session["Role"] == null || Session["Role"].ToString() != "Admin")
            {
                Response.Redirect("../Login.aspx?ReturnUrl=" + Server.UrlEncode(Request.Url.PathAndQuery));
                return;
            }

            if (!IsPostBack)
            {
                LoadDashboardData();
                UpdateAdminInfo();
            }
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Admin page load error: " + ex.Message);
            // Nếu có lỗi, vẫn cho vào trang admin nhưng hiển thị thông báo
            if (!IsPostBack)
            {
                UpdateAdminInfo();
            }
        }
    }

    private void LoadDashboardData()
    {
        try
        {
            // Load statistics
            LoadStatistics();
            
            // Load recent orders
            LoadRecentOrders();
            
            // Load out of stock products
            LoadOutOfStockProducts();
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Dashboard error: " + ex.Message);
        }
    }

    private void LoadStatistics()
    {
        try
        {
            // Total products
            string sqlProducts = "SELECT COUNT(*) FROM Products";
            object totalProducts = dataAccess.ExecuteScalar(sqlProducts);
            lblTotalProducts.Text = totalProducts != null ? totalProducts.ToString() : "0";

            // Total orders
            string sqlOrders = "SELECT COUNT(*) FROM Orders";
            object totalOrders = dataAccess.ExecuteScalar(sqlOrders);
            lblTotalOrders.Text = totalOrders != null ? totalOrders.ToString() : "0";

            // Total customers
            string sqlCustomers = "SELECT COUNT(*) FROM Customers WHERE Role = 'User'";
            object totalCustomers = dataAccess.ExecuteScalar(sqlCustomers);
            lblTotalCustomers.Text = totalCustomers != null ? totalCustomers.ToString() : "0";

            // Total revenue
            string sqlRevenue = "SELECT ISNULL(SUM(TotalAmount), 0) FROM Orders WHERE Status = 'Completed'";
            object totalRevenue = dataAccess.ExecuteScalar(sqlRevenue);
            lblTotalRevenue.Text = totalRevenue != null ? Convert.ToDecimal(totalRevenue).ToString("N0") + " VNĐ" : "0 VNĐ";
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Statistics error: " + ex.Message);
        }
    }

    private void LoadRecentOrders()
    {
        try
        {
            string sql = @"SELECT TOP 5 o.OrderID, o.OrderDate, o.TotalAmount, o.Status, 
                          c.FullName 
                          FROM Orders o 
                          INNER JOIN Customers c ON o.CustomerID = c.CustomerID 
                          ORDER BY o.OrderDate DESC";

            DataTable dtOrders = dataAccess.GetDataTable(sql);

            if (dtOrders.Rows.Count > 0)
            {
                rptRecentOrders.DataSource = dtOrders;
                rptRecentOrders.DataBind();
                pnlNoOrders.Visible = false;
            }
            else
            {
                rptRecentOrders.DataSource = null;
                rptRecentOrders.DataBind();
                pnlNoOrders.Visible = true;
            }
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Recent orders error: " + ex.Message);
            pnlNoOrders.Visible = true;
        }
    }

    private void LoadOutOfStockProducts()
    {
        try
        {
            string sql = @"SELECT ProductName, Quantity 
                          FROM Products 
                          WHERE Quantity <= 5 
                          ORDER BY Quantity ASC";

            DataTable dtOutOfStock = dataAccess.GetDataTable(sql);

            if (dtOutOfStock.Rows.Count > 0)
            {
                rptOutOfStock.DataSource = dtOutOfStock;
                rptOutOfStock.DataBind();
                pnlNoOutOfStock.Visible = false;
            }
            else
            {
                rptOutOfStock.DataSource = null;
                rptOutOfStock.DataBind();
                pnlNoOutOfStock.Visible = true;
            }
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Out of stock error: " + ex.Message);
            pnlNoOutOfStock.Visible = true;
        }
    }

    private void UpdateAdminInfo()
    {
        if (Session["FullName"] != null)
        {
            lblAdminName.Text = Session["FullName"].ToString();
        }
    }

    protected string GetStatusClass(string status)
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

    protected void lnkLogout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        Response.Redirect("../Default.aspx");
    }
}

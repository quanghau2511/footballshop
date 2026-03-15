using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using FootballShop;

public partial class _Default : Page
{
    private DataAccess dataAccess = new DataAccess();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadCategories();
            LoadFeaturedProducts();
            UpdateUserInterface();
        }
    }

    #region Load Data Methods
    private void LoadCategories()
    {
        try
        {
            string sql = "SELECT CategoryID, CategoryName FROM Categories ORDER BY CategoryName";
            DataTable dtCategories = dataAccess.GetDataTable(sql);
            rptCategories.DataSource = dtCategories;
            rptCategories.DataBind();
        }
        catch (Exception ex)
        {
            // Log error
            System.Diagnostics.Debug.WriteLine("Error loading categories: " + ex.Message);
        }
    }

    private void LoadFeaturedProducts()
    {
        try
        {
            // Lấy 8 sản phẩm ngẫu nhiên hoặc sản phẩm mới nhất
            string sql = @"SELECT TOP 8 p.*, c.CategoryName 
                          FROM Products p 
                          INNER JOIN Categories c ON p.CategoryID = c.CategoryID 
                          ORDER BY p.ProductID DESC";
            
            DataTable dtProducts = dataAccess.GetDataTable(sql);
            
            if (dtProducts.Rows.Count > 0)
            {
                rptFeaturedProducts.DataSource = dtProducts;
                rptFeaturedProducts.DataBind();
                pnlEmptyProducts.Visible = false;
            }
            else
            {
                rptFeaturedProducts.DataSource = null;
                rptFeaturedProducts.DataBind();
                pnlEmptyProducts.Visible = true;
            }
        }
        catch (Exception ex)
        {
            // Log error
            System.Diagnostics.Debug.WriteLine("Error loading featured products: " + ex.Message);
            rptFeaturedProducts.DataSource = null;
            rptFeaturedProducts.DataBind();
            pnlEmptyProducts.Visible = true;
        }
    }

    private void LoadProductsByCategory(int categoryId)
    {
        try
        {
            string sql = @"SELECT p.*, c.CategoryName 
                          FROM Products p 
                          INNER JOIN Categories c ON p.CategoryID = c.CategoryID 
                          WHERE p.CategoryID = @CategoryID 
                          ORDER BY p.ProductName";
            
            SqlParameter[] parameters = {
                dataAccess.CreateParameter("@CategoryID", categoryId)
            };
            
            DataTable dtProducts = dataAccess.GetDataTable(sql, parameters);
            
            if (dtProducts.Rows.Count > 0)
            {
                rptFeaturedProducts.DataSource = dtProducts;
                rptFeaturedProducts.DataBind();
                pnlEmptyProducts.Visible = false;
            }
            else
            {
                rptFeaturedProducts.DataSource = null;
                rptFeaturedProducts.DataBind();
                pnlEmptyProducts.Visible = true;
            }
        }
        catch (Exception ex)
        {
            // Log error
            System.Diagnostics.Debug.WriteLine("Error loading products by category: " + ex.Message);
            rptFeaturedProducts.DataSource = null;
            rptFeaturedProducts.DataBind();
            pnlEmptyProducts.Visible = true;
        }
    }

    private void SearchProducts(string keyword)
    {
        try
        {
            string sql = @"SELECT p.*, c.CategoryName 
                          FROM Products p 
                          INNER JOIN Categories c ON p.CategoryID = c.CategoryID 
                          WHERE p.ProductName LIKE @Keyword OR p.Description LIKE @Keyword 
                          ORDER BY p.ProductName";
            
            SqlParameter[] parameters = {
                dataAccess.CreateParameter("@Keyword", "%" + keyword + "%")
            };
            
            DataTable dtProducts = dataAccess.GetDataTable(sql, parameters);
            
            if (dtProducts.Rows.Count > 0)
            {
                rptFeaturedProducts.DataSource = dtProducts;
                rptFeaturedProducts.DataBind();
                pnlEmptyProducts.Visible = false;
            }
            else
            {
                rptFeaturedProducts.DataSource = null;
                rptFeaturedProducts.DataBind();
                pnlEmptyProducts.Visible = true;
            }
        }
        catch (Exception ex)
        {
            // Log error
            System.Diagnostics.Debug.WriteLine("Error searching products: " + ex.Message);
            rptFeaturedProducts.DataSource = null;
            rptFeaturedProducts.DataBind();
            pnlEmptyProducts.Visible = true;
        }
    }
    #endregion

    #region User Interface Methods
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
            lnkOrderHistory.Visible = true; // Hiển thị link lịch sử đơn hàng
            
            // Hiển thị nút Quản trị nếu là Admin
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
            lnkOrderHistory.Visible = false; // Ẩn link lịch sử đơn hàng
            lnkAdmin.Visible = false;
        }

        // Update cart count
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

    #region Event Handlers
    protected void rptCategories_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "SelectCategory")
        {
            int categoryId = Convert.ToInt32(e.CommandArgument);
            LoadProductsByCategory(categoryId);
        }
    }

    protected void rptFeaturedProducts_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "ViewDetail")
        {
            int productId = Convert.ToInt32(e.CommandArgument);
            Response.Redirect("ProductDetail.aspx?ProductID=" + productId);
        }
        else if (e.CommandName == "AddToCart")
        {
            int productId = Convert.ToInt32(e.CommandArgument);
            AddToCart(productId);
        }
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        string keyword = txtSearch.Text.Trim();
        if (!string.IsNullOrEmpty(keyword))
        {
            SearchProducts(keyword);
        }
        else
        {
            LoadFeaturedProducts();
        }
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
        LoadFeaturedProducts();
    }

    protected void lnkCart_Click(object sender, EventArgs e)
    {
        Response.Redirect("Cart.aspx");
    }

    protected void lnkAdmin_Click(object sender, EventArgs e)
    {
        Response.Redirect("Admin/Default.aspx");
    }

    protected void lnkOrderHistory_Click(object sender, EventArgs e)
    {
        Response.Redirect("OrderHistory.aspx");
    }

    #endregion

    #region Cart Methods
    private void AddToCart(int productId)
    {
        try
        {
            // Kiểm tra người dùng đã đăng nhập chưa
            if (Session["User"] == null)
            {
                // Chưa đăng nhập, chuyển đến trang đăng nhập
                Response.Redirect("Login.aspx?ReturnUrl=" + Server.UrlEncode(Request.Url.PathAndQuery));
                return;
            }

            // Lấy thông tin sản phẩm
            string sql = "SELECT * FROM Products WHERE ProductID = @ProductID";
            SqlParameter[] parameters = {
                dataAccess.CreateParameter("@ProductID", productId)
            };
            
            DataTable dtProduct = dataAccess.GetDataTable(sql, parameters);
            
            if (dtProduct.Rows.Count > 0)
            {
                // Kiểm tra số lượng tồn kho
                int quantity = Convert.ToInt32(dtProduct.Rows[0]["Quantity"]);
                if (quantity <= 0)
                {
                    ShowMessage("Sản phẩm đã hết hàng!");
                    return;
                }

                // Tạo giỏ hàng nếu chưa có
                if (Session["Cart"] == null)
                {
                    CreateCartTable();
                }

                DataTable cart = (DataTable)Session["Cart"];
                
                // Kiểm tra sản phẩm đã có trong giỏ hàng chưa
                DataRow[] existingRows = cart.Select("ProductID = " + productId);
                
                if (existingRows.Length > 0)
                {
                    // Tăng số lượng nếu sản phẩm đã có trong giỏ
                    int currentQuantity = Convert.ToInt32(existingRows[0]["Quantity"]);
                    existingRows[0]["Quantity"] = currentQuantity + 1;
                    existingRows[0]["Total"] = Convert.ToDecimal(existingRows[0]["Price"]) * (currentQuantity + 1);
                }
                else
                {
                    // Thêm sản phẩm mới vào giỏ hàng
                    DataRow newRow = cart.NewRow();
                    newRow["ProductID"] = dtProduct.Rows[0]["ProductID"];
                    newRow["ProductName"] = dtProduct.Rows[0]["ProductName"];
                    newRow["Price"] = dtProduct.Rows[0]["Price"];
                    newRow["Quantity"] = 1;
                    newRow["Total"] = dtProduct.Rows[0]["Price"];
                    cart.Rows.Add(newRow);
                }

                Session["Cart"] = cart;
                UpdateCartCount();
                ShowMessage("Đã thêm sản phẩm vào giỏ hàng!");
            }
        }
        catch (Exception ex)
        {
            ShowMessage("Lỗi khi thêm vào giỏ hàng: " + ex.Message);
        }
    }

    private void CreateCartTable()
    {
        DataTable cart = new DataTable();
        cart.Columns.Add("ProductID", typeof(int));
        cart.Columns.Add("ProductName", typeof(string));
        cart.Columns.Add("Price", typeof(decimal));
        cart.Columns.Add("Quantity", typeof(int));
        cart.Columns.Add("Total", typeof(decimal));
        Session["Cart"] = cart;
    }

    private void ShowMessage(string message)
    {
        // Có thể dùng JavaScript alert hoặc hiển thị trong Label
        Page.ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('" + message + "');", true);
    }
    #endregion
}

using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using FootballShop;

public partial class Products : Page
{
    private DataAccess dataAccess = new DataAccess();
    private int currentCategoryId = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadCategories();
            LoadProducts();
            UpdateUserInterface();
        }
    }

    private void LoadCategories()
    {
        try
        {
            string sql = "SELECT * FROM Categories ORDER BY CategoryName";
            DataTable dt = dataAccess.GetDataTable(sql);
            rptCategories.DataSource = dt;
            rptCategories.DataBind();
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Error loading categories: " + ex.Message);
        }
    }

    private void LoadProducts()
    {
        try
        {
            string sql = @"SELECT p.*, c.CategoryName 
                        FROM Products p 
                        INNER JOIN Categories c ON p.CategoryID = c.CategoryID";

            if (currentCategoryId > 0)
            {
                sql += " WHERE p.CategoryID = @CategoryID";
                var parameters = new[] { dataAccess.CreateParameter("@CategoryID", currentCategoryId) };
                DataTable dt = dataAccess.GetDataTable(sql, parameters);
                rptProducts.DataSource = dt;
                rptProducts.DataBind();
                lblProductCount.Text = dt.Rows.Count + " sản phẩm trong danh mục này";
            }
            else
            {
                DataTable dt = dataAccess.GetDataTable(sql);
                rptProducts.DataSource = dt;
                rptProducts.DataBind();
                lblProductCount.Text = "Tất cả " + dt.Rows.Count + " sản phẩm";
            }

            pnlProducts.Visible = true;
            pnlEmpty.Visible = false;
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Error loading products: " + ex.Message);
            pnlProducts.Visible = false;
            pnlEmpty.Visible = true;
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
            lnkOrderHistory.Visible = true; // Hiển thị link lịch sử đơn hàng
            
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

    private void AddToCart(int productId)
    {
        try
        {
            // Check if user is logged in
            if (Session["User"] == null)
            {
                Response.Redirect("Login.aspx?ReturnUrl=" + Server.UrlEncode(Request.Url.PathAndQuery));
                return;
            }

            // Get product information
            string sql = "SELECT * FROM Products WHERE ProductID = @ProductID";
            var parameters = new[] { dataAccess.CreateParameter("@ProductID", productId) };
            
            DataTable dtProduct = dataAccess.GetDataTable(sql, parameters);
            
            if (dtProduct.Rows.Count > 0)
            {
                // Check stock availability
                int availableQuantity = Convert.ToInt32(dtProduct.Rows[0]["Quantity"]);
                
                if (availableQuantity <= 0)
                {
                    ShowAlert("Sản phẩm đã hết hàng!");
                    return;
                }

                // Create cart if not exists
                if (Session["Cart"] == null)
                {
                    CreateCartTable();
                }

                DataTable cart = (DataTable)Session["Cart"];
                
                // Check if product already exists in cart
                DataRow[] existingRows = cart.Select("ProductID = " + productId);
                
                if (existingRows.Length > 0)
                {
                    // Update quantity if product exists
                    int currentQuantity = Convert.ToInt32(existingRows[0]["Quantity"]);
                    int newQuantity = currentQuantity + 1;
                    
                    if (availableQuantity >= newQuantity)
                    {
                        existingRows[0]["Quantity"] = newQuantity;
                        existingRows[0]["Total"] = Convert.ToDecimal(existingRows[0]["Price"]) * newQuantity;
                    }
                    else
                    {
                        ShowAlert("Số lượng sản phẩm trong kho không đủ!");
                        return;
                    }
                }
                else
                {
                    // Add new product to cart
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
                ShowSuccess("Đã thêm sản phẩm vào giỏ hàng!");
            }
        }
        catch (Exception ex)
        {
            ShowAlert("Lỗi khi thêm vào giỏ hàng: " + ex.Message);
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

    private void SearchProducts(string keyword)
    {
        try
        {
            string sql = @"SELECT p.*, c.CategoryName 
                        FROM Products p 
                        INNER JOIN Categories c ON p.CategoryID = c.CategoryID 
                        WHERE p.ProductName LIKE @Keyword OR p.Description LIKE @Keyword";

            var parameters = new[] { 
                dataAccess.CreateParameter("@Keyword", "%" + keyword + "%") 
            };

            DataTable dt = dataAccess.GetDataTable(sql, parameters);
            rptProducts.DataSource = dt;
            rptProducts.DataBind();

            if (dt.Rows.Count > 0)
            {
                pnlProducts.Visible = true;
                pnlEmpty.Visible = false;
                lblProductCount.Text = "Tìm thấy " + dt.Rows.Count + " sản phẩm";
            }
            else
            {
                pnlProducts.Visible = false;
                pnlEmpty.Visible = true;
            }
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Error searching products: " + ex.Message);
            pnlProducts.Visible = false;
            pnlEmpty.Visible = true;
        }
    }

    private void ShowAlert(string message)
    {
        // Simple alert implementation
        Response.Write("<script>alert('" + message.Replace("'", "\\'") + "');</script>");
    }

    private void ShowSuccess(string message)
    {
        // Simple success implementation
        Response.Write("<script>alert('" + message.Replace("'", "\\'") + "');</script>");
    }

    protected void rptCategories_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "SelectCategory")
        {
            currentCategoryId = Convert.ToInt32(e.CommandArgument);
            LoadProducts();
        }
    }

    protected void lnkAllCategories_Click(object sender, EventArgs e)
    {
        currentCategoryId = 0;
        LoadProducts();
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
            LoadProducts();
        }
    }

    protected void rptProducts_ItemCommand(object source, RepeaterCommandEventArgs e)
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

    protected void lnkOrderHistory_Click(object sender, EventArgs e)
    {
        Response.Redirect("OrderHistory.aspx");
    }

    protected void lnkAdmin_Click(object sender, EventArgs e)
    {
        Response.Redirect("Admin/ManageProducts.aspx");
    }
}

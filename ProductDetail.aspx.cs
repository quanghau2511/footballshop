using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using FootballShop;

public partial class ProductDetail : Page
{
    private DataAccess dataAccess = new DataAccess();
    private int currentProductId = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        // Get ProductID from query string in every Page_Load
        if (Request.QueryString["ProductID"] != null)
        {
            currentProductId = Convert.ToInt32(Request.QueryString["ProductID"]);
        }
        
        if (!IsPostBack)
        {
            LoadProductDetail();
            LoadRelatedProducts();
            UpdateUserInterface();
        }
    }

    private string GetDefaultDescription(string productName)
    {
        // Default descriptions based on product name patterns
        if (productName.Contains("Manchester United"))
        {
            return "Áo thi đấu Manchester United với thiết kế hiện đại. Chất liệu cao cấp 100% Polyester, công nghệ Dri-FIT giúp thấm hút mồ hôi hiệu quả. Form dáng chuẩn, phù hợp với mọi vóc dáng. Logo đội được in bằng công nghệ nhiệt cao cấp.";
        }
        else if (productName.Contains("Liverpool"))
        {
            return "Áo thi đấu Liverpool với biểu tượng của The Reds. Chất liệu cao cấp với công nghệ Dri-FIT độc quyền của Nike. Form dáng athletic fit, ôm sát cơ thể nhưng vẫn đảm bảo sự thoải mái tối đa.";
        }
        else if (productName.Contains("Arsenal"))
        {
            return "Áo thi đấu Arsenal, màu đỏ đặc trưng của The Gunners. Chất liệu cao cấp với công nghệ HeatGear giúp điều hòa nhiệt độ cơ thể. Form dáng hiện đại, vừa vặn nhưng vẫn đảm bảo sự linh hoạt khi vận động.";
        }
        else if (productName.Contains("Chelsea"))
        {
            return "Áo thi đấu Chelsea, màu xanh đặc trưng của The Blues. Chất liệu cao cấp 100% Polyester với công nghệ Dri-FIT. Form dáng chuẩn chuyên nghiệp, ôm sát cơ thể nhưng vẫn thoải mái.";
        }
        else if (productName.Contains("Barcelona"))
        {
            return "Áo thi đấu Barcelona, màu xanh và đỏ đặc trưng. Chất liệu cao cấp với công nghệ DryFit giúp thấm hút mồ hôi. Form dáng hiện đại, vừa vặn nhưng vẫn đảm bảo sự thoải mái.";
        }
        else if (productName.Contains("Real Madrid"))
        {
            return "Áo thi đấu Real Madrid, màu trắng đặc trưng của Los Blancos. Chất liệu cao cấp 100% Polyester với công nghệ ClimaCool. Form dáng chuẩn chuyên nghiệp.";
        }
        else if (productName.Contains("Juventus"))
        {
            return "Áo thi đấu Juventus, màu đen và trắng đặc trưng. Chất liệu cao cấp với công nghệ DryFit. Form dáng hiện đại, vừa vặn nhưng vẫn đảm bảo sự thoải mái.";
        }
        else if (productName.Contains("PSG"))
        {
            return "Áo thi đấu PSG, màu xanh, đỏ và trắng đặc trưng. Chất liệu cao cấp với công nghệ DryFit. Form dáng hiện đại, vừa vặn nhưng vẫn đảm bảo sự thoải mái.";
        }
        else if (productName.Contains("Việt Nam"))
        {
            return "Áo thi đấu đội tuyển Việt Nam, màu đỏ đặc trưng. Chất liệu cao cấp 100% Polyester với công nghệ Dri-FIT. Form dáng chuẩn chuyên nghiệp, ôm sát cơ thể nhưng vẫn thoải mái.";
        }
        else if (productName.Contains("Brazil"))
        {
            return "Áo thi đấu đội tuyển Brazil, màu vàng và xanh đặc trưng. Chất liệu cao cấp với công nghệ Dri-FIT giúp điều hòa nhiệt độ cơ thể. Form dáng chuẩn chuyên nghiệp.";
        }
        else if (productName.Contains("Argentina"))
        {
            return "Áo thi đấu đội tuyển Argentina, màu trắng và xanh nhạt đặc trưng. Chất liệu cao cấp với công nghệ Dri-FIT giúp điều hòa nhiệt độ cơ thể. Form dáng chuẩn chuyên nghiệp.";
        }
        else if (productName.Contains("Pháp"))
        {
            return "Áo thi đấu đội tuyển Pháp, màu xanh, trắng và đỏ đặc trưng. Chất liệu cao cấp với công nghệ Dri-FIT giúp điều hòa nhiệt độ cơ thể. Form dáng chuẩn chuyên nghiệp.";
        }
        else if (productName.Contains("Đức"))
        {
            return "Áo thi đấu đội tuyển Đức, màu đen và đỏ đặc trưng. Chất liệu cao cấp với công nghệ Dri-FIT giúp điều hòa nhiệt độ cơ thể. Form dáng chuẩn chuyên nghiệp.";
        }
        else if (productName.Contains("Anh"))
        {
            return "Áo thi đấu đội tuyển Anh, màu trắng và đỏ đặc trưng. Chất liệu cao cấp với công nghệ Dri-FIT giúp điều hòa nhiệt độ cơ thể. Form dáng chuẩn chuyên nghiệp.";
        }
        else if (productName.Contains("Thi Đấu"))
        {
            return "Áo thi đấu chất liệu cao cấp. Sản phẩm được làm từ 100% Polyester cao cấp với công nghệ Dri-FIT giúp thấm hút mồ hôi hiệu quả. Form dáng chuẩn, phù hợp với mọi vóc dáng. Đường may chắc chắn, bền đẹp theo thời gian. Thiết kế tối giản, phù hợp cho việc tập luyện và thi đấu hàng ngày.";
        }
        else
        {
            return "Sản phẩm chất lượng cao với thiết kế hiện đại. Chất liệu cao cấp 100% Polyester với công nghệ Dri-FIT giúp thấm hút mồ hôi hiệu quả. Form dáng chuẩn, phù hợp với mọi vóc dáng. Đường may chắc chắn, bền đẹp theo thời gian.";
        }
    }

    #region Load Data Methods
    private void LoadProductDetail()
    {
        try
        {
            // Get ProductID from query string
            if (Request.QueryString["ProductID"] != null)
            {
                currentProductId = Convert.ToInt32(Request.QueryString["ProductID"]);
                
                string sql = @"SELECT p.*, c.CategoryName 
                              FROM Products p 
                              INNER JOIN Categories c ON p.CategoryID = c.CategoryID 
                              WHERE p.ProductID = @ProductID";

                var parameters = new[] { dataAccess.CreateParameter("@ProductID", currentProductId) };
                DataTable product = dataAccess.GetDataTable(sql, parameters);

                if (product.Rows.Count > 0)
                {
                    DataRow row = product.Rows[0];
                    
                    // Display product information
                    lblProductName.Text = row["ProductName"].ToString();
                    lblCategory.Text = row["CategoryName"].ToString();
                    lblPrice.Text = Convert.ToDecimal(row["Price"]).ToString("N0") + " VNĐ";
                    
                    // Debug: Check description values
                    string description = row["Description"].ToString();
                    System.Diagnostics.Debug.WriteLine("Description from DB: " + description);
                    System.Diagnostics.Debug.WriteLine("Description length: " + description.Length);
                    
                    // If description is empty or null, use default description
                    if (string.IsNullOrEmpty(description) || description.Trim().Length == 0)
                    {
                        description = GetDefaultDescription(row["ProductName"].ToString());
                        System.Diagnostics.Debug.WriteLine("Using default description: " + description);
                    }
                    
                    lblDescription.Text = description;
                    lblFullDescription.Text = description;
                    lblQuantity.Text = row["Quantity"].ToString();
                    
                    // Set product image
                    string imageUrl = row["ImageUrl"].ToString();
                    if (string.IsNullOrEmpty(imageUrl))
                    {
                        imageUrl = "https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=400&h=400&fit=crop";
                    }
                    imgProduct.ImageUrl = imageUrl;
                    imgProduct.AlternateText = row["ProductName"].ToString();
                    
                    // Show product detail panel
                    pnlProductDetail.Visible = true;
                    pnlError.Visible = false;
                    
                    // Check stock availability
                    int quantity = Convert.ToInt32(row["Quantity"]);
                    if (quantity <= 0)
                    {
                        btnAddToCart.Enabled = false;
                        btnBuyNow.Enabled = false;
                        btnAddToCart.Text = "Hết hàng";
                        btnBuyNow.Text = "Hết hàng";
                    }
                }
                else
                {
                    ShowError("Không tìm thấy sản phẩm!");
                }
            }
            else
            {
                ShowError("Không tìm thấy sản phẩm!");
            }
        }
        catch (Exception ex)
        {
            ShowError("Lỗi khi tải thông tin sản phẩm: " + ex.Message);
        }
    }

    private void LoadRelatedProducts()
    {
        try
        {
            if (currentProductId > 0)
            {
                // Get current product's category
                string categorySql = "SELECT CategoryID FROM Products WHERE ProductID = @ProductID";
                var categoryParams = new[] { dataAccess.CreateParameter("@ProductID", currentProductId) };
                object categoryIdObj = dataAccess.ExecuteScalar(categorySql, categoryParams);
                
                if (categoryIdObj != null)
                {
                    int categoryId = Convert.ToInt32(categoryIdObj);
                    
                    // Load related products from same category (excluding current product)
                    string sql = @"SELECT TOP 4 p.*, c.CategoryName 
                                  FROM Products p 
                                  INNER JOIN Categories c ON p.CategoryID = c.CategoryID 
                                  WHERE p.CategoryID = @CategoryID AND p.ProductID != @ProductID 
                                  ORDER BY NEWID()";

                    var parameters = new[] {
                        dataAccess.CreateParameter("@CategoryID", categoryId),
                        dataAccess.CreateParameter("@ProductID", currentProductId)
                    };
                    
                    DataTable relatedProducts = dataAccess.GetDataTable(sql, parameters);
                    rptRelatedProducts.DataSource = relatedProducts;
                    rptRelatedProducts.DataBind();
                }
            }
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Error loading related products: " + ex.Message);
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

    #region Cart Methods
    private void AddToCart()
    {
        AddToCart(true);
    }

    private void AddToCart(bool showMessage)
    {
        try
        {
            System.Diagnostics.Debug.WriteLine("AddToCart started. Current ProductID: " + currentProductId);
            
            // Get product information
            string sql = "SELECT * FROM Products WHERE ProductID = @ProductID";
            var parameters = new[] { dataAccess.CreateParameter("@ProductID", currentProductId) };
            
            DataTable dtProduct = dataAccess.GetDataTable(sql, parameters);
            
            if (dtProduct.Rows.Count > 0)
            {
                System.Diagnostics.Debug.WriteLine("Product found: " + dtProduct.Rows[0]["ProductName"]);
                
                // Check stock availability
                int availableQuantity = Convert.ToInt32(dtProduct.Rows[0]["Quantity"]);
                int requestedQuantity = Convert.ToInt32(txtQuantity.Text);
                
                System.Diagnostics.Debug.WriteLine("Available: " + availableQuantity + ", Requested: " + requestedQuantity);
                
                if (availableQuantity < requestedQuantity)
                {
                    ShowAlert("Số lượng sản phẩm trong kho không đủ!");
                    return;
                }

                // Create cart if not exists
                if (Session["Cart"] == null)
                {
                    System.Diagnostics.Debug.WriteLine("Creating new cart table");
                    CreateCartTable();
                }

                DataTable cart = (DataTable)Session["Cart"];
                System.Diagnostics.Debug.WriteLine("Cart rows before adding: " + cart.Rows.Count);
                
                // Check if product already exists in cart
                DataRow[] existingRows = cart.Select("ProductID = " + currentProductId);
                
                if (existingRows.Length > 0)
                {
                    // Update quantity if product exists
                    int currentQuantity = Convert.ToInt32(existingRows[0]["Quantity"]);
                    int newQuantity = currentQuantity + requestedQuantity;
                    
                    System.Diagnostics.Debug.WriteLine("Product exists in cart. Current: " + currentQuantity + ", New: " + newQuantity);
                    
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
                    newRow["Quantity"] = requestedQuantity;
                    newRow["Total"] = Convert.ToDecimal(dtProduct.Rows[0]["Price"]) * requestedQuantity;
                    cart.Rows.Add(newRow);
                    
                    System.Diagnostics.Debug.WriteLine("Added new product to cart");
                }

                Session["Cart"] = cart;
                System.Diagnostics.Debug.WriteLine("Cart rows after adding: " + cart.Rows.Count);
                UpdateCartCount();
                
                if (showMessage)
                {
                    ShowSuccess("Đã thêm sản phẩm vào giỏ hàng!");
                }
            }
            else
            {
                ShowAlert("Không tìm thấy sản phẩm!");
            }
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Error in AddToCart: " + ex.Message);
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
    #endregion

    #region Helper Methods
    private void ShowError(string message)
    {
        pnlProductDetail.Visible = false;
        pnlError.Visible = true;
        lblAlert.Text = message;
        pnlAlert.Visible = true;
        pnlSuccess.Visible = false;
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
    #endregion

    #region Event Handlers
    protected void btnAddToCart_Click(object sender, EventArgs e)
    {
        AddToCart();
    }

    protected void btnBuyNow_Click(object sender, EventArgs e)
    {
        try
        {
            System.Diagnostics.Debug.WriteLine("Buy Now clicked. Current ProductID: " + currentProductId);
            
            // Check if user is logged in
            if (Session["User"] == null)
            {
                System.Diagnostics.Debug.WriteLine("User not logged in, redirecting to login");
                Response.Redirect("Login.aspx?ReturnUrl=" + Server.UrlEncode("Checkout.aspx?ProductID=" + currentProductId));
                return;
            }

            // Add to cart first, then redirect to checkout (without showing message)
            System.Diagnostics.Debug.WriteLine("Adding to cart and redirecting to checkout");
            AddToCart(false);
            Response.Redirect("Checkout.aspx");
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Error in btnBuyNow_Click: " + ex.Message);
            ShowAlert("Lỗi khi xử lý mua ngay: " + ex.Message);
        }
    }

    protected void btnIncrease_Click(object sender, EventArgs e)
    {
        int currentQuantity = Convert.ToInt32(txtQuantity.Text);
        txtQuantity.Text = (currentQuantity + 1).ToString();
    }

    protected void btnDecrease_Click(object sender, EventArgs e)
    {
        int currentQuantity = Convert.ToInt32(txtQuantity.Text);
        if (currentQuantity > 1)
        {
            txtQuantity.Text = (currentQuantity - 1).ToString();
        }
    }

    protected void rptRelatedProducts_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "ViewDetail")
        {
            int productId = Convert.ToInt32(e.CommandArgument);
            Response.Redirect("ProductDetail.aspx?ProductID=" + productId);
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

    protected void lnkAdmin_Click(object sender, EventArgs e)
    {
        Response.Redirect("Admin/ManageProducts.aspx");
    }
    #endregion
}

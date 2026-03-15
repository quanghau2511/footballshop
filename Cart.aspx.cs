using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;

public partial class Cart : Page
{
    private const decimal SHIPPING_FEE = 30000;
    
    // Simple DataAccess class to avoid namespace issues
    private class SimpleDataAccess
    {
        private string ConnectionString = ConfigurationManager.ConnectionStrings["FootballShopDB"].ConnectionString;
        
        public DataTable GetDataTable(string sql)
        {
            using (SqlConnection conn = new SqlConnection(ConnectionString))
            {
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        adapter.Fill(dt);
                        return dt;
                    }
                }
            }
        }
        
        public DataTable GetDataTable(string sql, SqlParameter[] parameters)
        {
            using (SqlConnection conn = new SqlConnection(ConnectionString))
            {
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    if (parameters != null)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }
                    using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        adapter.Fill(dt);
                        return dt;
                    }
                }
            }
        }
        
        public object ExecuteScalar(string sql, SqlParameter[] parameters)
        {
            using (SqlConnection conn = new SqlConnection(ConnectionString))
            {
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    if (parameters != null)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }
                    conn.Open();
                    return cmd.ExecuteScalar();
                }
            }
        }
        
        public SqlParameter CreateParameter(string name, object value)
        {
            return new SqlParameter(name, value ?? DBNull.Value);
        }
    }
    
    private SimpleDataAccess dataAccess = new SimpleDataAccess();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadCart();
            UpdateUserInterface();
        }
    }

    #region Cart Management
    private void LoadCart()
    {
        try
        {
            if (Session["Cart"] != null)
            {
                DataTable cart = (DataTable)Session["Cart"];
                
                if (cart.Rows.Count > 0)
                {
                    // Get product details for each cart item
                    DataTable cartWithDetails = GetCartWithDetails(cart);
                    gvCart.DataSource = cartWithDetails;
                    gvCart.DataBind();
                    pnlEmptyCart.Visible = false;
                    pnlCartContent.Visible = true;
                    
                    CalculateTotals(cartWithDetails);
                }
                else
                {
                    ShowEmptyCart();
                }
            }
            else
            {
                ShowEmptyCart();
            }
        }
        catch (Exception ex)
        {
            ShowAlert("Lỗi khi tải giỏ hàng: " + ex.Message);
        }
    }

    private DataTable GetCartWithDetails(DataTable cart)
    {
        // Create result table with all necessary columns
        DataTable result = new DataTable();
        result.Columns.Add("ProductID", typeof(int));
        result.Columns.Add("ProductName", typeof(string));
        result.Columns.Add("Price", typeof(decimal));
        result.Columns.Add("Quantity", typeof(int));
        result.Columns.Add("Total", typeof(decimal));
        result.Columns.Add("ImageUrl", typeof(string));
        result.Columns.Add("CategoryName", typeof(string));
        
        // Get all product IDs first
        string productIds = "";
        foreach (DataRow row in cart.Rows)
        {
            if (productIds != "") productIds += ",";
            productIds += row["ProductID"].ToString();
        }
        
        if (productIds != "")
        {
            // Get all products in one query
            string sql = @"SELECT p.*, c.CategoryName 
                          FROM Products p 
                          INNER JOIN Categories c ON p.CategoryID = c.CategoryID 
                          WHERE p.ProductID IN (" + productIds + ")";
            
            DataTable products = dataAccess.GetDataTable(sql);
            
            // Build result table
            foreach (DataRow row in cart.Rows)
            {
                int productId = Convert.ToInt32(row["ProductID"]);
                
                DataRow[] productRows = products.Select("ProductID = " + productId);
                if (productRows.Length > 0)
                {
                    DataRow product = productRows[0];
                    DataRow newRow = result.NewRow();
                    newRow["ProductID"] = row["ProductID"];
                    newRow["ProductName"] = product["ProductName"];
                    newRow["Price"] = row["Price"];
                    newRow["Quantity"] = row["Quantity"];
                    newRow["Total"] = row["Total"];
                    newRow["ImageUrl"] = product["ImageUrl"];
                    newRow["CategoryName"] = product["CategoryName"];
                    result.Rows.Add(newRow);
                }
            }
        }
        
        return result;
    }

    private void CalculateTotals(DataTable cart)
    {
        decimal subtotal = 0;
        
        foreach (DataRow row in cart.Rows)
        {
            subtotal += Convert.ToDecimal(row["Total"]);
        }
        
        decimal total = subtotal + SHIPPING_FEE;
        
        lblSubtotal.Text = subtotal.ToString("N0") + " VNĐ";
        lblShipping.Text = SHIPPING_FEE.ToString("N0") + " VNĐ";
        lblTotal.Text = total.ToString("N0") + " VNĐ";
    }

    private void ShowEmptyCart()
    {
        gvCart.DataSource = null;
        gvCart.DataBind();
        pnlEmptyCart.Visible = true;
        pnlCartContent.Visible = false;
        
        lblSubtotal.Text = "0 VNĐ";
        lblShipping.Text = "30,000 VNĐ";
        lblTotal.Text = "30,000 VNĐ";
    }

    private void UpdateCartItemQuantity(int itemIndex, int change)
    {
        try
        {
            DataTable cart = (DataTable)Session["Cart"];
            
            if (cart == null || itemIndex < 0 || itemIndex >= cart.Rows.Count)
            {
                ShowAlert("Không tìm thấy sản phẩm trong giỏ hàng!");
                return;
            }
            
            DataRow row = cart.Rows[itemIndex];
            
            // Safe conversion with error handling
            int currentQuantity;
            if (!int.TryParse(row["Quantity"].ToString(), out currentQuantity))
            {
                ShowAlert("Lỗi: Định dạng số lượng không hợp lệ!");
                return;
            }
            
            int newQuantity = currentQuantity + change;
            
            if (newQuantity > 0)
            {
                // Check stock availability
                int productId;
                if (!int.TryParse(row["ProductID"].ToString(), out productId))
                {
                    ShowAlert("Lỗi: Định dạng sản phẩm không hợp lệ!");
                    return;
                }
                
                decimal price;
                if (!decimal.TryParse(row["Price"].ToString(), out price))
                {
                    ShowAlert("Lỗi: Định dạng giá không hợp lệ!");
                    return;
                }
                
                if (IsStockAvailable(productId, newQuantity))
                {
                    row["Quantity"] = newQuantity;
                    row["Total"] = price * newQuantity;
                    
                    Session["Cart"] = cart;
                    ShowSuccess("Cập nhật số lượng thành công!");
                }
                else
                {
                    ShowAlert("Số lượng sản phẩm trong kho không đủ!");
                }
            }
            else
            {
                ShowAlert("Số lượng phải lớn hơn 0!");
            }
        }
        catch (Exception ex)
        {
            ShowAlert("Lỗi khi cập nhật số lượng: " + ex.Message);
        }
    }

    private bool IsStockAvailable(int productId, int requestedQuantity)
    {
        try
        {
            string sql = "SELECT Quantity FROM Products WHERE ProductID = @ProductID";
            var parameters = new[] { dataAccess.CreateParameter("@ProductID", productId) };
            
            object result = dataAccess.ExecuteScalar(sql, parameters);
            if (result != null)
            {
                int availableQuantity = Convert.ToInt32(result);
                return availableQuantity >= requestedQuantity;
            }
            return false;
        }
        catch
        {
            return false;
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
    protected void gvCart_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        try
        {
            // Check if CommandArgument is valid
            if (e.CommandArgument == null || string.IsNullOrEmpty(e.CommandArgument.ToString()))
            {
                ShowAlert("Lỗi: Không xác định được sản phẩm!");
                return;
            }
            
            int itemIndex;
            if (!int.TryParse(e.CommandArgument.ToString(), out itemIndex))
            {
                ShowAlert("Lỗi: Định dạng sản phẩm không hợp lệ!");
                return;
            }
            
            switch (e.CommandName)
            {
                case "IncreaseQuantity":
                    UpdateCartItemQuantity(itemIndex, 1);
                    break;
                case "DecreaseQuantity":
                    UpdateCartItemQuantity(itemIndex, -1);
                    break;
            }
            
            // Reload cart to reflect changes
            LoadCart();
            UpdateCartCount();
        }
        catch (Exception ex)
        {
            ShowAlert("Lỗi khi xử lý giỏ hàng: " + ex.Message);
        }
    }

    protected void gvCart_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        try
        {
            DataTable cart = (DataTable)Session["Cart"];
            
            if (cart != null && e.RowIndex >= 0 && e.RowIndex < cart.Rows.Count)
            {
                // Get the item directly from cart
                DataRow row = cart.Rows[e.RowIndex];
                string productName = row["ProductName"] != null ? row["ProductName"].ToString() : "sản phẩm";
                
                // Remove the item
                cart.Rows[e.RowIndex].Delete();
                cart.AcceptChanges();
                
                // Update session
                Session["Cart"] = cart;
                
                // Show success message
                ShowSuccess("Đã xóa " + productName + " khỏi giỏ hàng!");
                
                // Update cart count
                UpdateCartCount();
                
                // Reload cart only once
                LoadCart();
            }
            else
            {
                ShowAlert("Không tìm thấy sản phẩm để xóa!");
            }
        }
        catch (Exception ex)
        {
            ShowAlert("Lỗi khi xóa sản phẩm: " + ex.Message);
        }
    }

    protected void gvCart_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            // Set command argument for row index
            LinkButton lnkDecrease = (LinkButton)e.Row.FindControl("lnkDecrease");
            LinkButton lnkIncrease = (LinkButton)e.Row.FindControl("lnkIncrease");
            
            if (lnkDecrease != null)
                lnkDecrease.CommandArgument = e.Row.RowIndex.ToString();
            if (lnkIncrease != null)
                lnkIncrease.CommandArgument = e.Row.RowIndex.ToString();
        }
        else if (e.Row.RowType == DataControlRowType.Footer)
        {
            // Update grand total in footer
            Label lblGrandTotal = (Label)e.Row.FindControl("lblGrandTotal");
            if (lblGrandTotal != null && Session["Cart"] != null)
            {
                DataTable cart = (DataTable)Session["Cart"];
                decimal grandTotal = 0;
                foreach (DataRow row in cart.Rows)
                {
                    grandTotal += Convert.ToDecimal(row["Total"]);
                }
                lblGrandTotal.Text = grandTotal.ToString("N0") + " VNĐ";
            }
        }
    }

    protected void txtQuantity_TextChanged(object sender, EventArgs e)
    {
        TextBox txtQuantity = (TextBox)sender;
        GridViewRow row = (GridViewRow)txtQuantity.NamingContainer;
        int itemIndex = row.RowIndex;
        
        try
        {
            int newQuantity = Convert.ToInt32(txtQuantity.Text);
            if (newQuantity > 0)
            {
                DataTable cart = (DataTable)Session["Cart"];
                if (itemIndex >= 0 && itemIndex < cart.Rows.Count)
                {
                    DataRow cartRow = cart.Rows[itemIndex];
                    int productId = Convert.ToInt32(cartRow["ProductID"]);
                    
                    if (IsStockAvailable(productId, newQuantity))
                    {
                        cartRow["Quantity"] = newQuantity;
                        cartRow["Total"] = Convert.ToDecimal(cartRow["Price"]) * newQuantity;
                        
                        Session["Cart"] = cart;
                        ShowSuccess("Cập nhật số lượng thành công!");
                    }
                    else
                    {
                        ShowAlert("Số lượng sản phẩm trong kho không đủ!");
                        txtQuantity.Text = cartRow["Quantity"].ToString();
                    }
                }
            }
            else
            {
                ShowAlert("Số lượng phải lớn hơn 0!");
                DataTable cart = (DataTable)Session["Cart"];
                if (itemIndex >= 0 && itemIndex < cart.Rows.Count)
                {
                    txtQuantity.Text = cart.Rows[itemIndex]["Quantity"].ToString();
                }
            }
        }
        catch (Exception ex)
        {
            ShowAlert("Lỗi khi cập nhật số lượng: " + ex.Message);
        }
        
        LoadCart();
        UpdateCartCount();
    }

    protected void btnUpdateCart_Click(object sender, EventArgs e)
    {
        LoadCart();
        ShowSuccess("Giỏ hàng đã được cập nhật!");
    }

    protected void btnClearCart_Click(object sender, EventArgs e)
    {
        try
        {
            Session["Cart"] = null;
            ShowSuccess("Giỏ hàng đã được xóa!");
            LoadCart();
            UpdateCartCount();
        }
        catch (Exception ex)
        {
            ShowAlert("Lỗi khi xóa giỏ hàng: " + ex.Message);
        }
    }

    protected void btnCheckout_Click(object sender, EventArgs e)
    {
        // Check if user is logged in
        if (Session["User"] == null)
        {
            Response.Redirect("Login.aspx?ReturnUrl=" + Server.UrlEncode(Request.Url.PathAndQuery));
            return;
        }

        // Check if cart is not empty
        if (Session["Cart"] == null || ((DataTable)Session["Cart"]).Rows.Count == 0)
        {
            ShowAlert("Giỏ hàng trống. Vui lòng thêm sản phẩm trước khi thanh toán!");
            return;
        }

        // Redirect to checkout page
        Response.Redirect("Checkout.aspx");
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
        LoadCart();
    }

    protected void lnkCart_Click(object sender, EventArgs e)
    {
        Response.Redirect("Cart.aspx");
    }

    protected void lnkAdmin_Click(object sender, EventArgs e)
    {
        Response.Redirect("Admin/ManageProducts.aspx");
    }

    protected void btnApplyCoupon_Click(object sender, EventArgs e)
    {
        string couponCode = txtCouponCode.Text.Trim();
        
        if (string.IsNullOrEmpty(couponCode))
        {
            ShowAlert("Vui lòng nhập mã giảm giá!");
            return;
        }
        
        // For demo purposes, we'll just show a message
        // In real implementation, you would validate coupon code
        ShowAlert("Mã giảm giá không hợp lệ hoặc đã hết hạn!");
    }
    #endregion
}

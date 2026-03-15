using System;
using System.Data;
using System.Web.UI;
using FootballShop;

public partial class Checkout : Page
{
    private DataAccess dataAccess = new DataAccess();
    private const decimal SHIPPING_FEE = 30000;

    protected void Page_Load(object sender, EventArgs e)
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
            Response.Redirect("Cart.aspx");
            return;
        }

        if (!IsPostBack)
        {
            LoadCustomerInfo();
            LoadOrderSummary();
        }
    }

    #region Load Data Methods
    private void LoadCustomerInfo()
    {
        try
        {
            if (Session["User"] != null)
            {
                DataTable user = (DataTable)Session["User"];
                txtFullName.Text = user.Rows[0]["FullName"].ToString();
                txtPhone.Text = user.Rows[0]["Phone"].ToString();
                txtAddress.Text = user.Rows[0]["Address"].ToString();
                
                lblUser.Text = "Xin chào, " + user.Rows[0]["FullName"].ToString();
            }
        }
        catch (Exception ex)
        {
            ShowAlert("Lỗi khi tải thông tin khách hàng: " + ex.Message);
        }
    }

    private void LoadOrderSummary()
    {
        try
        {
            DataTable cart = (DataTable)Session["Cart"];
            DataTable cartWithDetails = GetCartWithDetails(cart);
            
            rptOrderSummary.DataSource = cartWithDetails;
            rptOrderSummary.DataBind();
            
            CalculateTotals(cartWithDetails);
        }
        catch (Exception ex)
        {
            ShowAlert("Lỗi khi tải tóm tắt đơn hàng: " + ex.Message);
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
        
        foreach (DataRow row in cart.Rows)
        {
            int productId = Convert.ToInt32(row["ProductID"]);
            
            string sql = @"SELECT p.*, c.CategoryName 
                          FROM Products p 
                          INNER JOIN Categories c ON p.CategoryID = c.CategoryID 
                          WHERE p.ProductID = @ProductID";
            
            var parameters = new[] { dataAccess.CreateParameter("@ProductID", productId) };
            DataTable product = dataAccess.GetDataTable(sql, parameters);
            
            if (product.Rows.Count > 0)
            {
                DataRow newRow = result.NewRow();
                newRow["ProductID"] = row["ProductID"];
                newRow["ProductName"] = product.Rows[0]["ProductName"];
                newRow["Price"] = row["Price"];
                newRow["Quantity"] = row["Quantity"];
                newRow["Total"] = row["Total"];
                newRow["ImageUrl"] = product.Rows[0]["ImageUrl"];
                newRow["CategoryName"] = product.Rows[0]["CategoryName"];
                result.Rows.Add(newRow);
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
    #endregion

    #region Order Processing
    private bool ValidateOrder()
    {
        if (string.IsNullOrEmpty(txtFullName.Text.Trim()))
        {
            ShowAlert("Vui lòng nhập họ và tên!");
            txtFullName.Focus();
            return false;
        }

        if (string.IsNullOrEmpty(txtPhone.Text.Trim()))
        {
            ShowAlert("Vui lòng nhập số điện thoại!");
            txtPhone.Focus();
            return false;
        }

        if (string.IsNullOrEmpty(txtAddress.Text.Trim()))
        {
            ShowAlert("Vui lòng nhập địa chỉ giao hàng!");
            txtAddress.Focus();
            return false;
        }

        return true;
    }

    private void PlaceOrder()
    {
        try
        {
            if (!ValidateOrder())
                return;

            // Get customer info
            DataTable customer = (DataTable)Session["User"];
            int customerId = Convert.ToInt32(customer.Rows[0]["CustomerID"]);
            
            // Calculate total amount
            DataTable cart = (DataTable)Session["Cart"];
            decimal subtotal = 0;
            
            foreach (DataRow row in cart.Rows)
            {
                subtotal += Convert.ToDecimal(row["Total"]);
            }
            
            decimal totalAmount = subtotal + SHIPPING_FEE;
            string paymentMethod = GetPaymentMethod();

            // Create order
            string orderSql = @"INSERT INTO Orders (CustomerID, OrderDate, TotalAmount, Status) 
                               OUTPUT INSERTED.OrderID 
                               VALUES (@CustomerID, GETDATE(), @TotalAmount, 'Pending')";

            var orderParams = new[] {
                dataAccess.CreateParameter("@CustomerID", customerId),
                dataAccess.CreateParameter("@TotalAmount", totalAmount)
            };

            object orderIdObj = dataAccess.ExecuteScalar(orderSql, orderParams);
            int orderId = Convert.ToInt32(orderIdObj);

            if (orderId > 0)
            {
                // Create order details
                bool orderDetailsCreated = CreateOrderDetails(orderId, cart);
                
                if (orderDetailsCreated)
                {
                    // Update product quantities
                    UpdateProductQuantities(cart);
                    
                    // Clear cart
                    Session.Remove("Cart");
                    
                    // Redirect to order confirmation
                    Response.Redirect("OrderConfirmation.aspx?OrderID=" + orderId);
                }
                else
                {
                    ShowAlert("Đã xảy ra lỗi khi tạo chi tiết đơn hàng!");
                }
            }
            else
            {
                ShowAlert("Đã xảy ra lỗi khi tạo đơn hàng!");
            }
        }
        catch (Exception ex)
        {
            ShowAlert("Lỗi khi đặt hàng: " + ex.Message);
        }
    }

    private bool CreateOrderDetails(int orderId, DataTable cart)
    {
        try
        {
            foreach (DataRow row in cart.Rows)
            {
                string detailSql = @"INSERT INTO OrderDetails (OrderID, ProductID, Quantity, Price) 
                                    VALUES (@OrderID, @ProductID, @Quantity, @Price)";

                var detailParams = new[] {
                    dataAccess.CreateParameter("@OrderID", orderId),
                    dataAccess.CreateParameter("@ProductID", Convert.ToInt32(row["ProductID"])),
                    dataAccess.CreateParameter("@Quantity", Convert.ToInt32(row["Quantity"])),
                    dataAccess.CreateParameter("@Price", Convert.ToDecimal(row["Price"]))
                };

                int result = dataAccess.ExecuteNonQuery(detailSql, detailParams);
                
                if (result <= 0)
                {
                    return false;
                }
            }
            
            return true;
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Error creating order details: " + ex.Message);
            return false;
        }
    }

    private void UpdateProductQuantities(DataTable cart)
    {
        try
        {
            foreach (DataRow row in cart.Rows)
            {
                string updateSql = @"UPDATE Products 
                                    SET Quantity = Quantity - @Quantity 
                                    WHERE ProductID = @ProductID AND Quantity >= @Quantity";

                var updateParams = new[] {
                    dataAccess.CreateParameter("@ProductID", Convert.ToInt32(row["ProductID"])),
                    dataAccess.CreateParameter("@Quantity", Convert.ToInt32(row["Quantity"]))
                };

                dataAccess.ExecuteNonQuery(updateSql, updateParams);
            }
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Error updating product quantities: " + ex.Message);
        }
    }

    private string GetPaymentMethod()
    {
        if (radCOD.Checked)
            return "COD";
        else if (radBank.Checked)
            return "Bank Transfer";
        else if (radCard.Checked)
            return "Credit Card";
        else
            return "COD";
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
    protected void btnPlaceOrder_Click(object sender, EventArgs e)
    {
        PlaceOrder();
    }

    protected void lnkLogout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        Response.Redirect("Default.aspx");
    }
    #endregion
}

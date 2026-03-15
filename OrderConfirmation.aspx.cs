using System;
using System.Data;
using System.Web.UI;
using FootballShop;

public partial class OrderConfirmation : Page
{
    private DataAccess dataAccess = new DataAccess();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadOrderDetails();
        }
    }

    private void LoadOrderDetails()
    {
        try
        {
            // Get OrderID from query string
            if (Request.QueryString["OrderID"] != null)
            {
                int orderId = Convert.ToInt32(Request.QueryString["OrderID"]);
                
                // Load order information
                string orderSql = @"SELECT o.*, c.FullName, c.Phone, c.Email, c.Address 
                                   FROM Orders o 
                                   INNER JOIN Customers c ON o.CustomerID = c.CustomerID 
                                   WHERE o.OrderID = @OrderID";

                var orderParams = new[] { dataAccess.CreateParameter("@OrderID", orderId) };
                DataTable order = dataAccess.GetDataTable(orderSql, orderParams);

                if (order.Rows.Count > 0)
                {
                    DataRow orderRow = order.Rows[0];
                    
                    // Display order information
                    lblOrderID.Text = orderRow["OrderID"].ToString();
                    lblOrderDate.Text = Convert.ToDateTime(orderRow["OrderDate"]).ToString("dd/MM/yyyy HH:mm");
                    lblTotalAmount.Text = Convert.ToDecimal(orderRow["TotalAmount"]).ToString("N0") + " VNĐ";
                    
                    // Display customer information
                    lblCustomerName.Text = orderRow["FullName"].ToString();
                    lblCustomerPhone.Text = orderRow["Phone"].ToString();
                    lblCustomerEmail.Text = orderRow["Email"].ToString();
                    lblCustomerAddress.Text = orderRow["Address"].ToString();
                    
                    // Load order items
                    LoadOrderItems(orderId);
                }
                else
                {
                    Response.Redirect("Default.aspx");
                }
            }
            else
            {
                Response.Redirect("Default.aspx");
            }
        }
        catch (Exception ex)
        {
            Response.Redirect("Default.aspx");
        }
    }

    private void LoadOrderItems(int orderId)
    {
        try
        {
            string itemsSql = @"SELECT od.Quantity, od.Price, od.Quantity * od.Price AS Total,
                                p.ProductName, p.ImageUrl
                                FROM OrderDetails od
                                INNER JOIN Products p ON od.ProductID = p.ProductID
                                WHERE od.OrderID = @OrderID";

            var itemsParams = new[] { dataAccess.CreateParameter("@OrderID", orderId) };
            DataTable items = dataAccess.GetDataTable(itemsSql, itemsParams);

            rptOrderItems.DataSource = items;
            rptOrderItems.DataBind();
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Error loading order items: " + ex.Message);
        }
    }

    protected void btnPrintOrder_Click(object sender, EventArgs e)
    {
        // JavaScript print function
        string script = "window.print();";
        ClientScript.RegisterStartupScript(this.GetType(), "print", script, true);
    }
}

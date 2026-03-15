using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using FootballShop;

public partial class Admin_Orders : Page
{
    private DataAccess dataAccess = new DataAccess();

    protected void Page_Load(object sender, EventArgs e)
    {
        // Kiểm tra quyền Admin
        if (Session["User"] == null || Session["Role"].ToString() != "Admin")
        {
            Response.Redirect("../Login.aspx?ReturnUrl=" + Server.UrlEncode(Request.Url.PathAndQuery));
            return;
        }

        if (!IsPostBack)
        {
            LoadOrders();
            UpdateAdminInfo();
        }
    }

    private void LoadOrders()
    {
        try
        {
            string sql = @"SELECT o.OrderID, c.FullName as CustomerName, o.OrderDate, o.TotalAmount, o.Status
                          FROM Orders o
                          INNER JOIN Customers c ON o.CustomerID = c.CustomerID";

            // Add status filter if selected
            string statusFilter = ddlStatusFilter.SelectedValue;
            if (!string.IsNullOrEmpty(statusFilter))
            {
                sql += " WHERE o.Status = @Status";
                SqlParameter[] parameters = {
                    dataAccess.CreateParameter("@Status", statusFilter)
                };
                DataTable dtOrders = dataAccess.GetDataTable(sql, parameters);
                BindOrdersGrid(dtOrders);
            }
            else
            {
                DataTable dtOrders = dataAccess.GetDataTable(sql);
                BindOrdersGrid(dtOrders);
            }
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Load orders error: " + ex.Message);
            pnlNoOrders.Visible = true;
        }
    }

    private void BindOrdersGrid(DataTable dtOrders)
    {
        if (dtOrders.Rows.Count > 0)
        {
            gvOrders.DataSource = dtOrders;
            gvOrders.DataBind();
            pnlNoOrders.Visible = false;
        }
        else
        {
            gvOrders.DataSource = null;
            gvOrders.DataBind();
            pnlNoOrders.Visible = true;
        }
    }

    private void UpdateAdminInfo()
    {
        if (Session["FullName"] != null)
        {
            lblAdminName.Text = Session["FullName"].ToString();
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

    protected void ddlStatusFilter_SelectedIndexChanged(object sender, EventArgs e)
    {
        LoadOrders();
    }

    protected void gvOrders_RowEditing(object sender, System.Web.UI.WebControls.GridViewEditEventArgs e)
    {
        try
        {
            int orderId = Convert.ToInt32(gvOrders.DataKeys[e.NewEditIndex].Value);
            LoadOrderDetails(orderId);
            
            // Show modal using JavaScript
            ScriptManager.RegisterStartupScript(this, GetType(), "showModal", 
                "$('#orderDetailsModal').modal('show');", true);
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Error loading order details: " + ex.Message);
        }
    }

    private void LoadOrderDetails(int orderId)
    {
        try
        {
            // Load order information
            string sql = @"SELECT o.OrderID, c.FullName as CustomerName, c.Phone, c.Address, 
                                 o.OrderDate, o.TotalAmount, o.Status
                          FROM Orders o
                          INNER JOIN Customers c ON o.CustomerID = c.CustomerID
                          WHERE o.OrderID = @OrderID";

            var parameters = new[] { dataAccess.CreateParameter("@OrderID", orderId) };
            DataTable order = dataAccess.GetDataTable(sql, parameters);

            if (order.Rows.Count > 0)
            {
                DataRow row = order.Rows[0];
                lblDetailOrderID.Text = row["OrderID"].ToString();
                lblDetailCustomerName.Text = row["CustomerName"].ToString();
                lblDetailPhone.Text = row["Phone"].ToString();
                lblDetailAddress.Text = row["Address"].ToString();
                lblDetailOrderDate.Text = Convert.ToDateTime(row["OrderDate"]).ToString("dd/MM/yyyy HH:mm");
                lblDetailStatus.Text = GetStatusText(row["Status"].ToString());
                lblDetailTotal.Text = Convert.ToDecimal(row["TotalAmount"]).ToString("N0") + " VNĐ";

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
            System.Diagnostics.Debug.WriteLine("Error loading order details: " + ex.Message);
        }
    }

    protected void gvOrders_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            DropDownList ddlStatus = (DropDownList)e.Row.FindControl("ddlStatus");
            if (ddlStatus != null)
            {
                string status = DataBinder.Eval(e.Row.DataItem, "Status").ToString();
                ddlStatus.SelectedValue = status;
            }
        }
    }

    protected void ddlStatus_SelectedIndexChanged(object sender, EventArgs e)
    {
        try
        {
            DropDownList ddlStatus = (DropDownList)sender;
            GridViewRow row = (GridViewRow)ddlStatus.NamingContainer;
            HiddenField hfOrderId = (HiddenField)row.FindControl("hfOrderId");
            
            int orderId = Convert.ToInt32(hfOrderId.Value);
            string newStatus = ddlStatus.SelectedValue;
            
            string sql = "UPDATE Orders SET Status = @Status WHERE OrderID = @OrderID";
            var parameters = new[] {
                dataAccess.CreateParameter("@Status", newStatus),
                dataAccess.CreateParameter("@OrderID", orderId)
            };
            
            int result = dataAccess.ExecuteNonQuery(sql, parameters);
            
            if (result > 0)
            {
                // Show success message (optional)
                // Optionally reload orders to reflect changes
                LoadOrders();
            }
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Error updating order status: " + ex.Message);
        }
    }

    protected void gvOrders_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "DeleteOrder")
        {
            try
            {
                int orderId = Convert.ToInt32(e.CommandArgument);
                
                // First delete order details
                string deleteDetailsSql = "DELETE FROM OrderDetails WHERE OrderID = @OrderID";
                var detailsParams = new[] { dataAccess.CreateParameter("@OrderID", orderId) };
                dataAccess.ExecuteNonQuery(deleteDetailsSql, detailsParams);
                
                // Then delete the order
                string deleteOrderSql = "DELETE FROM Orders WHERE OrderID = @OrderID";
                var orderParams = new[] { dataAccess.CreateParameter("@OrderID", orderId) };
                int result = dataAccess.ExecuteNonQuery(deleteOrderSql, orderParams);
                
                if (result > 0)
                {
                    // Reload orders to reflect changes
                    LoadOrders();
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error deleting order: " + ex.Message);
            }
        }
    }

    protected void lnkLogout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        Response.Redirect("../Default.aspx");
    }
}

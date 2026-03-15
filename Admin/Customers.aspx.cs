using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using FootballShop;

public partial class Admin_Customers : Page
{
    private DataAccess dataAccess = new DataAccess();
    
    // Explicit control declarations
    protected System.Web.UI.WebControls.Panel pnlAlert;
    protected System.Web.UI.WebControls.Panel pnlSuccess;
    protected System.Web.UI.WebControls.Label lblAlert;
    protected System.Web.UI.WebControls.Label lblSuccess;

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
            LoadCustomers();
            UpdateAdminInfo();
        }
    }

    private void LoadCustomers()
    {
        try
        {
            string sql = @"SELECT CustomerID, Username, FullName, Phone, Role 
                          FROM Customers 
                          ORDER BY FullName";

            DataTable dtCustomers = dataAccess.GetDataTable(sql);

            if (dtCustomers.Rows.Count > 0)
            {
                gvCustomers.DataSource = dtCustomers;
                gvCustomers.DataBind();
                pnlNoCustomers.Visible = false;
            }
            else
            {
                gvCustomers.DataSource = null;
                gvCustomers.DataBind();
                pnlNoCustomers.Visible = true;
            }
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Load customers error: " + ex.Message);
            pnlNoCustomers.Visible = true;
        }
    }

    private void UpdateAdminInfo()
    {
        if (Session["FullName"] != null)
        {
            lblAdminName.Text = Session["FullName"].ToString();
        }
    }

    protected string GetRoleText(string role)
    {
        switch (role.ToLower())
        {
            case "admin":
                return "Quản trị viên";
            case "user":
                return "Khách hàng";
            default:
                return role;
        }
    }

    protected string GetRoleClass(string role)
    {
        switch (role.ToLower())
        {
            case "admin":
                return "danger";
            case "user":
                return "primary";
            default:
                return "secondary";
        }
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        try
        {
            string searchTerm = txtSearch.Text.Trim();
            string sql = @"SELECT CustomerID, Username, FullName, Phone, Role 
                          FROM Customers 
                          WHERE Username LIKE @SearchTerm OR FullName LIKE @SearchTerm OR Phone LIKE @SearchTerm
                          ORDER BY FullName";

            SqlParameter[] parameters = {
                dataAccess.CreateParameter("@SearchTerm", "%" + searchTerm + "%")
            };

            DataTable dtCustomers = dataAccess.GetDataTable(sql, parameters);

            if (dtCustomers.Rows.Count > 0)
            {
                gvCustomers.DataSource = dtCustomers;
                gvCustomers.DataBind();
                pnlNoCustomers.Visible = false;
            }
            else
            {
                gvCustomers.DataSource = null;
                gvCustomers.DataBind();
                pnlNoCustomers.Visible = true;
            }
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Search customers error: " + ex.Message);
            pnlNoCustomers.Visible = true;
        }
    }

    protected void gvCustomers_RowEditing(object sender, System.Web.UI.WebControls.GridViewEditEventArgs e)
    {
        // TODO: Implement edit customer functionality
        // For now, just reload the page
        Response.Redirect("Customers.aspx");
    }

    protected void gvCustomers_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
    {
        try
        {
            int customerId = Convert.ToInt32(gvCustomers.DataKeys[e.RowIndex].Value);
            
            // Check if customer has existing orders
            string checkOrdersSql = "SELECT COUNT(*) FROM Orders WHERE CustomerID = @CustomerID";
            var checkParams = new[] { dataAccess.CreateParameter("@CustomerID", customerId) };
            object orderCount = dataAccess.ExecuteScalar(checkOrdersSql, checkParams);
            
            if (Convert.ToInt32(orderCount) > 0)
            {
                ShowAlert("Không thể xóa khách hàng này vì đã có đơn hàng trong hệ thống!");
                return;
            }
            
            // Delete the customer
            string deleteSql = "DELETE FROM Customers WHERE CustomerID = @CustomerID";
            var deleteParams = new[] { dataAccess.CreateParameter("@CustomerID", customerId) };
            int result = dataAccess.ExecuteNonQuery(deleteSql, deleteParams);
            
            if (result > 0)
            {
                ShowSuccess("Xóa khách hàng thành công!");
                LoadCustomers();
            }
            else
            {
                ShowAlert("Không tìm thấy khách hàng để xóa!");
            }
        }
        catch (Exception ex)
        {
            ShowAlert("Lỗi khi xóa khách hàng: " + ex.Message);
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

    protected void lnkLogout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        Response.Redirect("../Default.aspx");
    }
}

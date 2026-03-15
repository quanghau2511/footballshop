using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using FootballShop;

public partial class Admin_ManageProducts : Page
{
    private DataAccess dataAccess = new DataAccess();

    protected void Page_Load(object sender, EventArgs e)
    {
        // Check if user is admin
        if (Session["User"] == null)
        {
            Response.Redirect("../Login.aspx");
            return;
        }

        DataTable user = (DataTable)Session["User"];
        string role = user.Rows[0]["Role"].ToString();
        if (role != "Admin")
        {
            Response.Redirect("../Default.aspx");
            return;
        }

        if (!IsPostBack)
        {
            lblAdminName.Text = user.Rows[0]["FullName"].ToString();
            LoadCategories();
            LoadProducts();
        }
    }

    private void LoadCategories()
    {
        try
        {
            string sql = "SELECT * FROM Categories ORDER BY CategoryName";
            DataTable dt = dataAccess.GetDataTable(sql);
            
            ddlCategory.DataSource = dt;
            ddlCategory.DataTextField = "CategoryName";
            ddlCategory.DataValueField = "CategoryID";
            ddlCategory.DataBind();
            
            ddlCategory.Items.Insert(0, new ListItem("-- Chọn danh mục --", "0"));
        }
        catch (Exception ex)
        {
            ShowAlert("Lỗi khi tải danh mục: " + ex.Message);
        }
    }

    private void LoadProducts()
    {
        try
        {
            string sql = @"SELECT p.*, c.CategoryName 
                        FROM Products p 
                        INNER JOIN Categories c ON p.CategoryID = c.CategoryID 
                        ORDER BY p.ProductID DESC";
            
            DataTable dt = dataAccess.GetDataTable(sql);
            gvProducts.DataSource = dt;
            gvProducts.DataBind();
        }
        catch (Exception ex)
        {
            ShowAlert("Lỗi khi tải sản phẩm: " + ex.Message);
        }
    }

    protected void btnTestEdit_Click(object sender, EventArgs e)
    {
        try
        {
            // Test setting first row to edit mode
            if (gvProducts.Rows.Count > 0)
            {
                gvProducts.EditIndex = 0;
                LoadProducts();
                ShowSuccess("Test: Đã chuyển dòng đầu tiên sang chế độ edit!");
            }
            else
            {
                ShowAlert("Test: Không có sản phẩm để test!");
            }
        }
        catch (Exception ex)
        {
            ShowAlert("Test error: " + ex.Message);
        }
    }

    protected void btnAddProduct_Click(object sender, EventArgs e)
    {
        try
        {
            if (Page.IsValid)
            {
                string productName = txtProductName.Text.Trim();
                int categoryId = Convert.ToInt32(ddlCategory.SelectedValue);
                decimal price = Convert.ToDecimal(txtPrice.Text);
                int quantity = Convert.ToInt32(txtQuantity.Text);
                string imageUrl = txtImageUrl.Text.Trim();
                string description = txtDescription.Text.Trim();

                string sql = @"INSERT INTO Products (CategoryID, ProductName, Price, Description, ImageUrl, Quantity) 
                             VALUES (@CategoryID, @ProductName, @Price, @Description, @ImageUrl, @Quantity)";

                var parameters = new[] {
                    dataAccess.CreateParameter("@CategoryID", categoryId),
                    dataAccess.CreateParameter("@ProductName", productName),
                    dataAccess.CreateParameter("@Price", price),
                    dataAccess.CreateParameter("@Description", description),
                    dataAccess.CreateParameter("@ImageUrl", imageUrl),
                    dataAccess.CreateParameter("@Quantity", quantity)
                };

                int result = dataAccess.ExecuteNonQuery(sql, parameters);

                if (result > 0)
                {
                    ShowSuccess("Thêm sản phẩm thành công!");
                    
                    // Clear form
                    txtProductName.Text = "";
                    ddlCategory.SelectedIndex = 0;
                    txtPrice.Text = "";
                    txtQuantity.Text = "";
                    txtImageUrl.Text = "";
                    txtDescription.Text = "";

                    // Close modal and reload products
                    ScriptManager.RegisterStartupScript(this, GetType(), "closeModal", 
                        "$('#addProductModal').modal('hide');", true);
                    
                    LoadProducts();
                }
                else
                {
                    ShowAlert("Thêm sản phẩm thất bại!");
                }
            }
        }
        catch (Exception ex)
        {
            ShowAlert("Lỗi khi thêm sản phẩm: " + ex.Message);
        }
    }

    protected void gvProducts_RowEditing(object sender, GridViewEditEventArgs e)
    {
        try
        {
            // Set edit index FIRST
            gvProducts.EditIndex = e.NewEditIndex;
            
            // Then reload products
            LoadProducts();
            
            // Load categories for dropdown
            GridViewRow row = gvProducts.Rows[e.NewEditIndex];
            DropDownList ddlCategoryEdit = (DropDownList)row.FindControl("ddlCategoryEdit");
            
            string sql = "SELECT * FROM Categories ORDER BY CategoryName";
            DataTable dt = dataAccess.GetDataTable(sql);
            
            ddlCategoryEdit.DataSource = dt;
            ddlCategoryEdit.DataTextField = "CategoryName";
            ddlCategoryEdit.DataValueField = "CategoryID";
            ddlCategoryEdit.DataBind();
            
            // Select current category
            DataKey dataKey = gvProducts.DataKeys[e.NewEditIndex];
            int productId = Convert.ToInt32(dataKey.Value);
            
            string getCategorySql = "SELECT CategoryID FROM Products WHERE ProductID = @ProductID";
            var parameters = new[] { dataAccess.CreateParameter("@ProductID", productId) };
            object categoryId = dataAccess.ExecuteScalar(getCategorySql, parameters);
            
            if (categoryId != null)
            {
                ddlCategoryEdit.SelectedValue = categoryId.ToString();
            }
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("RowEditing error: " + ex.Message);
            ShowAlert("Lỗi khi chỉnh sửa sản phẩm: " + ex.Message);
        }
    }

    protected void gvProducts_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        gvProducts.EditIndex = -1;
        LoadProducts();
    }

    protected void gvProducts_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        try
        {
            int productId = Convert.ToInt32(gvProducts.DataKeys[e.RowIndex].Value);
            
            GridViewRow row = gvProducts.Rows[e.RowIndex];
            
            TextBox txtProductNameEdit = (TextBox)row.FindControl("txtProductNameEdit");
            DropDownList ddlCategoryEdit = (DropDownList)row.FindControl("ddlCategoryEdit");
            TextBox txtPriceEdit = (TextBox)row.FindControl("txtPriceEdit");
            TextBox txtQuantityEdit = (TextBox)row.FindControl("txtQuantityEdit");
            
            string productName = txtProductNameEdit.Text.Trim();
            int categoryId = Convert.ToInt32(ddlCategoryEdit.SelectedValue);
            decimal price = Convert.ToDecimal(txtPriceEdit.Text);
            int quantity = Convert.ToInt32(txtQuantityEdit.Text);

            string sql = @"UPDATE Products 
                         SET ProductName = @ProductName, CategoryID = @CategoryID, Price = @Price, Quantity = @Quantity 
                         WHERE ProductID = @ProductID";

            var parameters = new[] {
                dataAccess.CreateParameter("@ProductName", productName),
                dataAccess.CreateParameter("@CategoryID", categoryId),
                dataAccess.CreateParameter("@Price", price),
                dataAccess.CreateParameter("@Quantity", quantity),
                dataAccess.CreateParameter("@ProductID", productId)
            };

            int result = dataAccess.ExecuteNonQuery(sql, parameters);

            if (result > 0)
            {
                ShowSuccess("Cập nhật sản phẩm thành công!");
                gvProducts.EditIndex = -1;
                LoadProducts();
            }
            else
            {
                ShowAlert("Cập nhật sản phẩm thất bại!");
            }
        }
        catch (Exception ex)
        {
            ShowAlert("Lỗi khi cập nhật sản phẩm: " + ex.Message);
        }
    }

    private void DeleteProduct(int productId)
    {
        try
        {
            string sql = "DELETE FROM Products WHERE ProductID = @ProductID";
            var parameters = new[] { dataAccess.CreateParameter("@ProductID", productId) };
            
            int result = dataAccess.ExecuteNonQuery(sql, parameters);

            if (result > 0)
            {
                ShowSuccess("Xóa sản phẩm thành công!");
                LoadProducts();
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

    protected void gvProducts_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        int productId = Convert.ToInt32(gvProducts.DataKeys[e.RowIndex].Value);
        DeleteProduct(productId);
    }

    protected void gvProducts_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "DeleteProduct")
        {
            int productId = Convert.ToInt32(e.CommandArgument);
            DeleteProduct(productId);
        }
        else if (e.CommandName == "EditProduct")
        {
            int productId = Convert.ToInt32(e.CommandArgument);
            Response.Redirect("EditProduct.aspx?id=" + productId);
        }
    }

    protected void lnkLogout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        Response.Redirect("../Login.aspx");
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
}

using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using FootballShop;

public partial class Admin_Categories : Page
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
            LoadCategories();
            UpdateAdminInfo();
        }
    }

    private void LoadCategories()
    {
        try
        {
            string sql = "SELECT CategoryID, CategoryName, Description FROM Categories ORDER BY CategoryName";
            DataTable dtCategories = dataAccess.GetDataTable(sql);

            if (dtCategories.Rows.Count > 0)
            {
                gvCategories.DataSource = dtCategories;
                gvCategories.DataBind();
                pnlNoCategories.Visible = false;
            }
            else
            {
                gvCategories.DataSource = null;
                gvCategories.DataBind();
                pnlNoCategories.Visible = true;
            }
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Load categories error: " + ex.Message);
            pnlNoCategories.Visible = true;
        }
    }

    private void UpdateAdminInfo()
    {
        if (Session["FullName"] != null)
        {
            lblAdminName.Text = Session["FullName"].ToString();
        }
    }

    protected void btnAddCategory_Click(object sender, EventArgs e)
    {
        // TODO: Implement add category functionality
        // For now, just reload the page
        Response.Redirect("Categories.aspx");
    }

    protected void gvCategories_RowEditing(object sender, System.Web.UI.WebControls.GridViewEditEventArgs e)
    {
        // TODO: Implement edit category functionality
        // For now, just reload the page
        Response.Redirect("Categories.aspx");
    }

    protected void gvCategories_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
    {
        // TODO: Implement delete category functionality
        // For now, just reload the page
        Response.Redirect("Categories.aspx");
    }

    protected void lnkLogout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        Response.Redirect("../Default.aspx");
    }
}

<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ManageProducts.aspx.cs" Inherits="Admin_ManageProducts" EnableViewState="true" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Quản lý sản phẩm - Football Shop Admin</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" type="text/css" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" type="text/css" />
    <link href="../Content/Css/style.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <!-- Admin Header -->
        <header class="admin-header bg-dark text-white">
            <div class="container-fluid">
                <div class="row align-items-center">
                    <div class="col-md-4">
                        <h3 class="mb-0">
                            <i class="fas fa-cog"></i> Football Shop Admin
                        </h3>
                    </div>
                    <div class="col-md-8 text-end">
                        <span class="me-3">
                            <i class="fas fa-user"></i> 
                            <asp:Label ID="lblAdminName" runat="server"></asp:Label>
                        </span>
                        <a href="../Default.aspx" class="btn btn-outline-light btn-sm me-2">
                            <i class="fas fa-home"></i> Xem website
                        </a>
                        <asp:LinkButton ID="lnkLogout" runat="server" CssClass="btn btn-danger btn-sm" OnClick="lnkLogout_Click">
                            <i class="fas fa-sign-out-alt"></i> Đăng xuất
                        </asp:LinkButton>
                    </div>
                </div>
            </div>
        </header>

        <!-- Admin Navigation -->
        <nav class="admin-nav bg-light border-bottom">
            <div class="container-fluid">
                <ul class="nav">
                    <li class="nav-item">
                        <a class="nav-link" href="Default.aspx">
                            <i class="fas fa-tachometer-alt"></i> Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="ManageProducts.aspx">
                            <i class="fas fa-box"></i> Sản phẩm
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="Categories.aspx">
                            <i class="fas fa-tags"></i> Danh mục
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="Orders.aspx">
                            <i class="fas fa-shopping-cart"></i> Đơn hàng
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="Customers.aspx">
                            <i class="fas fa-users"></i> Khách hàng
                        </a>
                    </li>
                </ul>
            </div>
        </nav>

        <!-- Main Content -->
        <main class="admin-main py-4">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-12">
                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <h4>
                                <i class="fas fa-box"></i> Quản lý sản phẩm
                            </h4>
                            <div>
                                <button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addProductModal">
                                    <i class="fas fa-plus"></i> Thêm sản phẩm mới
                                </button>
                            </div>
                        </div>

                        <!-- Alert Messages -->
                        <asp:Panel ID="pnlAlert" runat="server" CssClass="alert alert-danger alert-dismissible fade show" Visible="false">
                            <asp:Label ID="lblAlert" runat="server"></asp:Label>
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </asp:Panel>

                        <asp:Panel ID="pnlSuccess" runat="server" CssClass="alert alert-success alert-dismissible fade show" Visible="false">
                            <asp:Label ID="lblSuccess" runat="server"></asp:Label>
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </asp:Panel>

                        <!-- Products GridView -->
                        <div class="card">
                            <div class="card-body">
                                <asp:GridView ID="gvProducts" runat="server" 
                                    CssClass="table table-striped table-hover" 
                                    AutoGenerateColumns="False" 
                                    DataKeyNames="ProductID"
                                    OnRowCommand="gvProducts_RowCommand"
                                    OnRowEditing="gvProducts_RowEditing"
                                    OnRowCancelingEdit="gvProducts_RowCancelingEdit"
                                    OnRowUpdating="gvProducts_RowUpdating"
                                    OnRowDeleting="gvProducts_RowDeleting">
                                    <Columns>
                                        <asp:BoundField DataField="ProductID" HeaderText="ID" ReadOnly="True" />
                                        <asp:TemplateField HeaderText="Hình ảnh">
                                            <ItemTemplate>
                                                <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("ProductName") %>' 
                                                     style="width: 60px; height: 60px; object-fit: cover;" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Tên sản phẩm">
                                            <ItemTemplate>
                                                <%# Eval("ProductName") %>
                                            </ItemTemplate>
                                            <EditItemTemplate>
                                                <asp:TextBox ID="txtProductNameEdit" runat="server" Text='<%# Bind("ProductName") %>' 
                                                    CssClass="form-control form-control-sm"></asp:TextBox>
                                            </EditItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Danh mục">
                                            <ItemTemplate>
                                                <%# Eval("CategoryName") %>
                                            </ItemTemplate>
                                            <EditItemTemplate>
                                                <asp:DropDownList ID="ddlCategoryEdit" runat="server" CssClass="form-select form-select-sm">
                                                </asp:DropDownList>
                                            </EditItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Giá">
                                            <ItemTemplate>
                                                <%# Eval("Price", "{0:N0} VNĐ") %>
                                            </ItemTemplate>
                                            <EditItemTemplate>
                                                <asp:TextBox ID="txtPriceEdit" runat="server" Text='<%# Bind("Price") %>' 
                                                    CssClass="form-control form-control-sm" TextMode="Number"></asp:TextBox>
                                            </EditItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Số lượng">
                                            <ItemTemplate>
                                                <%# Eval("Quantity") %>
                                            </ItemTemplate>
                                            <EditItemTemplate>
                                                <asp:TextBox ID="txtQuantityEdit" runat="server" Text='<%# Bind("Quantity") %>' 
                                                    CssClass="form-control form-control-sm" TextMode="Number"></asp:TextBox>
                                            </EditItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Thao tác">
                                            <ItemTemplate>
                                                <asp:LinkButton ID="lnkEdit" runat="server" CommandName="EditProduct" 
                                                    CommandArgument='<%# Eval("ProductID") %>'
                                                    CssClass="btn btn-sm btn-outline-primary me-1">
                                                    <i class="fas fa-edit"></i> Sửa
                                                </asp:LinkButton>
                                                <asp:LinkButton ID="lnkDelete" runat="server" CommandName="DeleteProduct" 
                                                    CommandArgument='<%# Eval("ProductID") %>'
                                                    CssClass="btn btn-sm btn-outline-danger"
                                                    OnClientClick="return confirm('Bạn có chắc muốn xóa sản phẩm này?');">
                                                    <i class="fas fa-trash"></i> Xóa
                                                </asp:LinkButton>
                                            </ItemTemplate>
                                            <EditItemTemplate>
                                                <asp:LinkButton ID="lnkUpdate" runat="server" CommandName="Update" 
                                                    CssClass="btn btn-sm btn-success me-1">
                                                    <i class="fas fa-save"></i> Lưu
                                                </asp:LinkButton>
                                                <asp:LinkButton ID="lnkCancel" runat="server" CommandName="Cancel" 
                                                    CssClass="btn btn-sm btn-secondary">
                                                    <i class="fas fa-times"></i> Hủy
                                                </asp:LinkButton>
                                            </EditItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                    <HeaderStyle CssClass="table-dark" />
                                    <RowStyle CssClass="align-middle" />
                                </asp:GridView>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>

        <!-- Add Product Modal -->
        <div class="modal fade" id="addProductModal" tabindex="-1">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">
                            <i class="fas fa-plus"></i> Thêm sản phẩm mới
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="txtProductName" class="form-label">Tên sản phẩm</label>
                                <asp:TextBox ID="txtProductName" runat="server" CssClass="form-control" 
                                    placeholder="Nhập tên sản phẩm"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvProductName" runat="server" 
                                    ControlToValidate="txtProductName" 
                                    ErrorMessage="Vui lòng nhập tên sản phẩm" 
                                    CssClass="text-danger" 
                                    Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label for="ddlCategory" class="form-label">Danh mục</label>
                                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select">
                                </asp:DropDownList>
                                <asp:RequiredFieldValidator ID="rfvCategory" runat="server" 
                                    ControlToValidate="ddlCategory" 
                                    InitialValue="0"
                                    ErrorMessage="Vui lòng chọn danh mục" 
                                    CssClass="text-danger" 
                                    Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="txtPrice" class="form-label">Giá (VNĐ)</label>
                                <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" 
                                    TextMode="Number" placeholder="0"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvPrice" runat="server" 
                                    ControlToValidate="txtPrice" 
                                    ErrorMessage="Vui lòng nhập giá" 
                                    CssClass="text-danger" 
                                    Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label for="txtQuantity" class="form-label">Số lượng</label>
                                <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" 
                                    TextMode="Number" placeholder="0"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvQuantity" runat="server" 
                                    ControlToValidate="txtQuantity" 
                                    ErrorMessage="Vui lòng nhập số lượng" 
                                    CssClass="text-danger" 
                                    Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="txtImageUrl" class="form-label">URL hình ảnh</label>
                            <asp:TextBox ID="txtImageUrl" runat="server" CssClass="form-control" 
                                placeholder="https://images.unsplash.com/photo-..."></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvImageUrl" runat="server" 
                                ControlToValidate="txtImageUrl" 
                                ErrorMessage="Vui lòng nhập URL hình ảnh" 
                                CssClass="text-danger" 
                                Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <div class="mb-3">
                            <label for="txtDescription" class="form-label">Mô tả</label>
                            <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" 
                                TextMode="MultiLine" Rows="3" placeholder="Nhập mô tả sản phẩm"></asp:TextBox>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                        <asp:Button ID="btnAddProduct" runat="server" Text="Thêm sản phẩm" 
                            CssClass="btn btn-primary" OnClick="btnAddProduct_Click" />
                    </div>
                </div>
            </div>
        </div>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
        $(document).ready(function() {
            // Auto-hide alerts after 5 seconds
            setTimeout(function() {
                $('.alert').fadeOut('slow');
            }, 5000);
        });
    </script>
</body>
</html>

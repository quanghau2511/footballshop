<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Orders.aspx.cs" Inherits="Admin_Orders" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Quản lý đơn hàng - Football Shop Admin</title>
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
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
            <div class="container-fluid">
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#adminNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="adminNav">
                    <ul class="navbar-nav">
                        <li class="nav-item">
                            <a class="nav-link" href="Default.aspx">
                                <i class="fas fa-tachometer-alt"></i> Dashboard
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="ManageProducts.aspx">
                                <i class="fas fa-box"></i> Quản lý sản phẩm
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="Categories.aspx">
                                <i class="fas fa-tags"></i> Quản lý danh mục
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link active" href="Orders.aspx">
                                <i class="fas fa-shopping-cart"></i> Quản lý đơn hàng
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="Customers.aspx">
                                <i class="fas fa-users"></i> Quản lý khách hàng
                            </a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <!-- Main Content -->
        <main class="main-content py-4">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-12">
                        <div class="card">
                            <div class="card-header d-flex justify-content-between align-items-center">
                                <h5 class="mb-0">
                                    <i class="fas fa-shopping-cart"></i> Quản lý đơn hàng
                                </h5>
                                <div class="d-flex gap-2">
                                    <asp:DropDownList ID="ddlStatusFilter" runat="server" AutoPostBack="True" 
                                        CssClass="form-select form-select-sm" OnSelectedIndexChanged="ddlStatusFilter_SelectedIndexChanged">
                                        <asp:ListItem Value="">Tất cả trạng thái</asp:ListItem>
                                        <asp:ListItem Value="pending">Chờ xử lý</asp:ListItem>
                                        <asp:ListItem Value="processing">Đang xử lý</asp:ListItem>
                                        <asp:ListItem Value="completed">Hoàn thành</asp:ListItem>
                                        <asp:ListItem Value="cancelled">Đã hủy</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                            <div class="card-body">
                                <!-- Orders Grid -->
                                <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="False" 
                                    CssClass="table table-striped table-hover" DataKeyNames="OrderID"
                                    OnRowEditing="gvOrders_RowEditing"
                                    OnRowDataBound="gvOrders_RowDataBound"
                                    OnRowCommand="gvOrders_RowCommand">
                                    <Columns>
                                        <asp:BoundField DataField="OrderID" HeaderText="Mã đơn hàng" ReadOnly="True" />
                                        <asp:BoundField DataField="CustomerName" HeaderText="Khách hàng" />
                                        <asp:BoundField DataField="OrderDate" HeaderText="Ngày đặt" DataFormatString="{0:dd/MM/yyyy}" />
                                        <asp:BoundField DataField="TotalAmount" HeaderText="Tổng tiền" DataFormatString="{0:N0} VNĐ" />
                                        <asp:TemplateField HeaderText="Trạng thái">
                                            <ItemTemplate>
                                                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select form-select-sm" 
                                                    AutoPostBack="true" OnSelectedIndexChanged="ddlStatus_SelectedIndexChanged">
                                                    <asp:ListItem Value="pending" Text="Chờ xử lý"></asp:ListItem>
                                                    <asp:ListItem Value="processing" Text="Đang xử lý"></asp:ListItem>
                                                    <asp:ListItem Value="completed" Text="Hoàn thành"></asp:ListItem>
                                                    <asp:ListItem Value="cancelled" Text="Đã hủy"></asp:ListItem>
                                                </asp:DropDownList>
                                                <asp:HiddenField ID="hfOrderId" runat="server" Value='<%# Eval("OrderID") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Thao tác">
                                            <ItemTemplate>
                                                <asp:LinkButton ID="lnkEdit" runat="server" CommandName="Edit" 
                                                    CssClass="btn btn-sm btn-outline-primary me-1">
                                                    <i class="fas fa-edit"></i> Xem
                                                </asp:LinkButton>
                                                <asp:LinkButton ID="lnkDelete" runat="server" CommandName="DeleteOrder" 
                                                    CommandArgument='<%# Eval("OrderID") %>'
                                                    CssClass="btn btn-sm btn-outline-danger"
                                                    OnClientClick="return confirm('Bạn có chắc muốn xóa đơn hàng này?');">
                                                    <i class="fas fa-trash"></i> Xóa
                                                </asp:LinkButton>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                </asp:GridView>

                                <!-- No Orders Message -->
                                <asp:Panel ID="pnlNoOrders" runat="server" Visible="false" CssClass="text-center py-4">
                                    <i class="fas fa-shopping-cart fa-3x text-muted mb-3"></i>
                                    <p class="text-muted">Chưa có đơn hàng nào.</p>
                                </asp:Panel>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>

        <!-- Order Details Modal -->
        <div class="modal fade" id="orderDetailsModal" tabindex="-1">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">
                            <i class="fas fa-shopping-cart"></i> Chi tiết đơn hàng
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <strong>Mã đơn hàng:</strong> <asp:Label ID="lblDetailOrderID" runat="server"></asp:Label>
                            </div>
                            <div class="col-md-6">
                                <strong>Ngày đặt:</strong> <asp:Label ID="lblDetailOrderDate" runat="server"></asp:Label>
                            </div>
                        </div>
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <strong>Khách hàng:</strong> <asp:Label ID="lblDetailCustomerName" runat="server"></asp:Label>
                            </div>
                            <div class="col-md-6">
                                <strong>Trạng thái:</strong> <asp:Label ID="lblDetailStatus" runat="server"></asp:Label>
                            </div>
                        </div>
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <strong>Điện thoại:</strong> <asp:Label ID="lblDetailPhone" runat="server"></asp:Label>
                            </div>
                            <div class="col-md-6">
                                <strong>Tổng tiền:</strong> <asp:Label ID="lblDetailTotal" runat="server"></asp:Label>
                            </div>
                        </div>
                        <div class="row mb-3">
                            <div class="col-12">
                                <strong>Địa chỉ:</strong> <asp:Label ID="lblDetailAddress" runat="server"></asp:Label>
                            </div>
                        </div>
                        
                        <hr />
                        
                        <h6>Chi tiết sản phẩm:</h6>
                        <asp:GridView ID="gvOrderDetails" runat="server" AutoGenerateColumns="False" 
                            CssClass="table table-striped table-sm">
                            <Columns>
                                <asp:BoundField DataField="ProductName" HeaderText="Tên sản phẩm" />
                                <asp:BoundField DataField="Quantity" HeaderText="Số lượng" />
                                <asp:BoundField DataField="Price" HeaderText="Đơn giá" DataFormatString="{0:N0} VNĐ" />
                                <asp:BoundField DataField="Total" HeaderText="Thành tiền" DataFormatString="{0:N0} VNĐ" />
                            </Columns>
                        </asp:GridView>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                    </div>
                </div>
            </div>
        </div>

        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </form>
</body>
</html>

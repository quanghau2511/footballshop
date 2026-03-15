<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="Admin_Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Quản trị - Football Shop</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" type="text/css" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" type="text/css" />
    <link href="../Content/Css/style.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <!-- Header -->
        <header class="header bg-dark text-white">
            <div class="container">
                <div class="row">
                    <div class="col-md-6">
                        <div class="logo">
                            <h1><a href="../Default.aspx" class="text-white text-decoration-none">Football Shop</a></h1>
                            <small class="text-muted">Quản trị hệ thống</small>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="header-right text-end">
                            <span class="me-3">
                                <i class="fas fa-user"></i> 
                                <asp:Label ID="lblAdminName" runat="server" Text=""></asp:Label>
                            </span>
                            <asp:LinkButton ID="lnkLogout" runat="server" Text="Đăng xuất" CssClass="btn btn-outline-light btn-sm" OnClick="lnkLogout_Click">
                                <i class="fas fa-sign-out-alt"></i> Đăng xuất
                            </asp:LinkButton>
                        </div>
                    </div>
                </div>
            </div>
        </header>

        <!-- Admin Navigation -->
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
            <div class="container">
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#adminNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="adminNav">
                    <ul class="navbar-nav">
                        <li class="nav-item">
                            <a class="nav-link active" href="Default.aspx">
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
                            <a class="nav-link" href="Orders.aspx">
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
            <div class="container">
                <!-- Dashboard Statistics -->
                <div class="row mb-4">
                    <div class="col-md-3">
                        <div class="card bg-primary text-white">
                            <div class="card-body">
                                <div class="d-flex justify-content-between">
                                    <div>
                                        <h4 class="card-title">
                                            <asp:Label ID="lblTotalProducts" runat="server" Text="0"></asp:Label>
                                        </h4>
                                        <p class="card-text">Tổng sản phẩm</p>
                                    </div>
                                    <div class="align-self-center">
                                        <i class="fas fa-box fa-2x"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card bg-success text-white">
                            <div class="card-body">
                                <div class="d-flex justify-content-between">
                                    <div>
                                        <h4 class="card-title">
                                            <asp:Label ID="lblTotalOrders" runat="server" Text="0"></asp:Label>
                                        </h4>
                                        <p class="card-text">Tổng đơn hàng</p>
                                    </div>
                                    <div class="align-self-center">
                                        <i class="fas fa-shopping-cart fa-2x"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card bg-warning text-white">
                            <div class="card-body">
                                <div class="d-flex justify-content-between">
                                    <div>
                                        <h4 class="card-title">
                                            <asp:Label ID="lblTotalCustomers" runat="server" Text="0"></asp:Label>
                                        </h4>
                                        <p class="card-text">Tổng khách hàng</p>
                                    </div>
                                    <div class="align-self-center">
                                        <i class="fas fa-users fa-2x"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card bg-info text-white">
                            <div class="card-body">
                                <div class="d-flex justify-content-between">
                                    <div>
                                        <h4 class="card-title">
                                            <asp:Label ID="lblTotalRevenue" runat="server" Text="0"></asp:Label>
                                        </h4>
                                        <p class="card-text">Doanh thu</p>
                                    </div>
                                    <div class="align-self-center">
                                        <i class="fas fa-dollar-sign fa-2x"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Recent Orders -->
                <div class="row">
                    <div class="col-md-8">
                        <div class="card">
                            <div class="card-header">
                                <h5 class="card-title mb-0">
                                    <i class="fas fa-shopping-cart"></i> Đơn hàng gần đây
                                </h5>
                            </div>
                            <div class="card-body">
                                <asp:Repeater ID="rptRecentOrders" runat="server">
                                    <HeaderTemplate>
                                        <div class="table-responsive">
                                            <table class="table table-hover">
                                                <thead>
                                                    <tr>
                                                        <th>Mã ĐH</th>
                                                        <th>Khách hàng</th>
                                                        <th>Ngày đặt</th>
                                                        <th>Tổng tiền</th>
                                                        <th>Trạng thái</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                    </HeaderTemplate>
                                    <ItemTemplate>
                                        <tr>
                                            <td>#<%# Eval("OrderID") %></td>
                                            <td><%# Eval("FullName") %></td>
                                            <td><%# Eval("OrderDate", "{0:dd/MM/yyyy}") %></td>
                                            <td><%# Eval("TotalAmount", "{0:N0} VNĐ") %></td>
                                            <td>
                                                <span class="badge bg-<%# GetStatusClass(Eval("Status").ToString()) %>">
                                                    <%# GetStatusText(Eval("Status").ToString()) %>
                                                </span>
                                            </td>
                                        </tr>
                                    </ItemTemplate>
                                    <FooterTemplate>
                                                </tbody>
                                            </table>
                                        </div>
                                    </FooterTemplate>
                                </asp:Repeater>
                                
                                <asp:Panel ID="pnlNoOrders" runat="server" Visible="false" CssClass="text-center py-3">
                                    <p class="text-muted">Chưa có đơn hàng nào.</p>
                                </asp:Panel>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-4">
                        <div class="card">
                            <div class="card-header">
                                <h5 class="card-title mb-0">
                                    <i class="fas fa-box"></i> Sản phẩm hết hàng
                                </h5>
                            </div>
                            <div class="card-body">
                                <asp:Repeater ID="rptOutOfStock" runat="server">
                                    <ItemTemplate>
                                        <div class="d-flex justify-content-between align-items-center mb-2">
                                            <div>
                                                <strong><%# Eval("ProductName") %></strong>
                                                <br>
                                                <small class="text-muted">Tồn: <%# Eval("Quantity") %></small>
                                            </div>
                                            <span class="badge bg-danger">Hết hàng</span>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>
                                
                                <asp:Panel ID="pnlNoOutOfStock" runat="server" Visible="false" CssClass="text-center py-3">
                                    <p class="text-muted">Không có sản phẩm hết hàng.</p>
                                </asp:Panel>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
</body>
</html>

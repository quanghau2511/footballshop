<%@ Page Language="C#" AutoEventWireup="true" CodeFile="OrderHistory.aspx.cs" Inherits="OrderHistory" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Lịch sử đơn hàng - Football Shop</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" type="text/css" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" type="text/css" />
    <link href="Content/Css/style.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <!-- Header -->
        <header class="header">
            <div class="container">
                <div class="row">
                    <div class="col-md-4">
                        <div class="logo">
                            <h1><a href="Default.aspx">Football Shop</a></h1>
                        </div>
                    </div>
                    <div class="col-md-8">
                        <div class="header-right">
                            <div class="user-menu">
                                <asp:Label ID="lblUser" runat="server" Text=""></asp:Label>
                                <asp:LinkButton ID="lnkLogin" runat="server" Text="Đăng nhập" OnClick="lnkLogin_Click"></asp:LinkButton>
                                <asp:LinkButton ID="lnkLogout" runat="server" Text="Đăng xuất" OnClick="lnkLogout_Click" Visible="false"></asp:LinkButton>
                                <asp:LinkButton ID="lnkAdmin" runat="server" Text="Quản trị" CssClass="btn btn-warning btn-sm" OnClick="lnkAdmin_Click" Visible="false">
                                    <i class="fas fa-cog"></i> Quản trị
                                </asp:LinkButton>
                                <asp:LinkButton ID="lnkCart" runat="server" Text="Giỏ hàng (0)" OnClick="lnkCart_Click">
                                    <i class="fas fa-shopping-cart"></i> Giỏ hàng (0)
                                </asp:LinkButton>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </header>

        <!-- Navigation -->
        <nav class="main-nav">
            <div class="container">
                <ul class="nav-list">
                    <li><a href="Default.aspx">Trang chủ</a></li>
                    <li><a href="Products.aspx">Sản phẩm</a></li>
                    <li><a href="About.aspx">Giới thiệu</a></li>
                    <li><a href="Contact.aspx">Liên hệ</a></li>
                </ul>
            </div>
        </nav>

        <!-- Main Content -->
        <main class="main-content py-4">
            <div class="container">
                <div class="row">
                    <div class="col-12">
                        <div class="page-header mb-4">
                            <h2><i class="fas fa-history"></i> Lịch sử đơn hàng</h2>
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

                        <!-- Order History Content -->
                        <asp:Panel ID="pnlOrderHistory" runat="server">
                            <div class="card">
                                <div class="card-body">
                                    <div class="table-responsive">
                                        <asp:GridView ID="gvOrders" runat="server" 
                                            CssClass="table table-hover align-middle" 
                                            AutoGenerateColumns="False" 
                                            DataKeyNames="OrderID"
                                            OnRowCommand="gvOrders_RowCommand"
                                            OnRowDataBound="gvOrders_RowDataBound">
                                            <Columns>
                                                <asp:BoundField DataField="OrderID" HeaderText="Mã đơn hàng" ReadOnly="True" />
                                                <asp:BoundField DataField="OrderDate" HeaderText="Ngày đặt" DataFormatString="{0:dd/MM/yyyy HH:mm}" />
                                                <asp:BoundField DataField="TotalAmount" HeaderText="Tổng tiền" DataFormatString="{0:N0} VNĐ" />
                                                <asp:TemplateField HeaderText="Trạng thái">
                                                    <ItemTemplate>
                                                        <span class='badge bg-<%# GetStatusBadgeClass(Eval("Status").ToString()) %>'>
                                                            <%# GetStatusText(Eval("Status").ToString()) %>
                                                        </span>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Thao tác">
                                                    <ItemTemplate>
                                                        <asp:LinkButton ID="lnkViewDetails" runat="server" 
                                                            CommandName="ViewDetails" 
                                                            CommandArgument='<%# Eval("OrderID") %>'
                                                            CssClass="btn btn-sm btn-info">
                                                            <i class="fas fa-eye"></i> Chi tiết
                                                        </asp:LinkButton>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                            <HeaderStyle CssClass="table-dark" />
                                            <EmptyDataTemplate>
                                                <div class="text-center py-4">
                                                    <i class="fas fa-shopping-bag fa-3x text-muted mb-3"></i>
                                                    <h5 class="text-muted">Bạn chưa có đơn hàng nào</h5>
                                                    <p class="text-muted">Hãy mua sắm để có đơn hàng đầu tiên!</p>
                                                    <a href="Default.aspx" class="btn btn-primary">
                                                        <i class="fas fa-shopping-cart"></i> Mua sắm ngay
                                                    </a>
                                                </div>
                                            </EmptyDataTemplate>
                                        </asp:GridView>
                                    </div>
                                </div>
                            </div>
                        </asp:Panel>

                        <!-- Order Details Modal -->
                        <div class="modal fade" id="orderDetailsModal" tabindex="-1">
                            <div class="modal-dialog modal-lg">
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <h5 class="modal-title">Chi tiết đơn hàng</h5>
                                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                    </div>
                                    <div class="modal-body">
                                        <div class="row mb-3">
                                            <div class="col-md-6">
                                                <strong>Mã đơn hàng:</strong> <asp:Label ID="lblOrderID" runat="server"></asp:Label>
                                            </div>
                                            <div class="col-md-6">
                                                <strong>Ngày đặt:</strong> <asp:Label ID="lblOrderDate" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                        <div class="row mb-3">
                                            <div class="col-md-6">
                                                <strong>Trạng thái:</strong> <asp:Label ID="lblOrderStatus" runat="server"></asp:Label>
                                            </div>
                                            <div class="col-md-6">
                                                <strong>Tổng tiền:</strong> <asp:Label ID="lblOrderTotal" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                        <hr>
                                        <h6>Sản phẩm:</h6>
                                        <div class="table-responsive">
                                            <asp:GridView ID="gvOrderDetails" runat="server" 
                                                CssClass="table table-sm" 
                                                AutoGenerateColumns="False">
                                                <Columns>
                                                    <asp:BoundField DataField="ProductName" HeaderText="Sản phẩm" />
                                                    <asp:BoundField DataField="Quantity" HeaderText="Số lượng" />
                                                    <asp:BoundField DataField="Price" HeaderText="Đơn giá" DataFormatString="{0:N0} VNĐ" />
                                                    <asp:BoundField DataField="Total" HeaderText="Thành tiền" DataFormatString="{0:N0} VNĐ" />
                                                </Columns>
                                                <HeaderStyle CssClass="table-light" />
                                            </asp:GridView>
                                        </div>
                                    </div>
                                    <div class="modal-footer">
                                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>

        <!-- Footer -->
        <footer class="footer">
            <div class="container">
                <div class="row">
                    <div class="col-md-4">
                        <h3>Football Shop</h3>
                        <p>Chuyên cung cấp quần áo bóng đá chính hãng</p>
                    </div>
                    <div class="col-md-4">
                        <h3>Liên kết</h3>
                        <ul>
                            <li><a href="Default.aspx">Trang chủ</a></li>
                            <li><a href="Products.aspx">Sản phẩm</a></li>
                            <li><a href="About.aspx">Giới thiệu</a></li>
                            <li><a href="Contact.aspx">Liên hệ</a></li>
                        </ul>
                    </div>
                    <div class="col-md-4">
                        <h3>Liên hệ</h3>
                        <p>Địa chỉ: 123 Nguyễn Huệ, Q.1, TP.HCM</p>
                        <p>Điện thoại: (028) 1234 5678</p>
                        <p>Email: info@footballshop.vn</p>
                    </div>
                </div>
                <div class="copyright">
                    <p>&copy; 2024 Football Shop. All rights reserved.</p>
                </div>
            </div>
        </footer>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
</body>
</html>

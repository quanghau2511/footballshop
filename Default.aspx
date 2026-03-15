<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Football Shop - Cửa hàng quần áo bóng đá</title>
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
                            <div class="search-box">
                                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Tìm kiếm sản phẩm..."></asp:TextBox>
                                <asp:Button ID="btnSearch" runat="server" Text="Tìm kiếm" CssClass="btn btn-primary" OnClick="btnSearch_Click" />
                            </div>
                            <div class="user-menu">
                                <asp:Label ID="lblUser" runat="server" Text=""></asp:Label>
                                <asp:LinkButton ID="lnkOrderHistory" runat="server" Text="Lịch sử đơn hàng" OnClick="lnkOrderHistory_Click" Visible="false">
                                    <i class="fas fa-history"></i> Lịch sử đơn hàng
                                </asp:LinkButton>
                                <asp:LinkButton ID="lnkAdmin" runat="server" Text="Quản trị" CssClass="btn btn-warning btn-sm" OnClick="lnkAdmin_Click" Visible="false">
                                    <i class="fas fa-cog"></i> Quản trị
                                </asp:LinkButton>
                                <asp:LinkButton ID="lnkLogin" runat="server" Text="Đăng nhập" OnClick="lnkLogin_Click"></asp:LinkButton>
                                <asp:LinkButton ID="lnkLogout" runat="server" Text="Đăng xuất" OnClick="lnkLogout_Click" Visible="false"></asp:LinkButton>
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
        <main class="main-content">
            <div class="container">
                <!-- Categories -->
                <section class="categories">
                    <h2>Danh mục sản phẩm</h2>
                    <asp:Repeater ID="rptCategories" runat="server" OnItemCommand="rptCategories_ItemCommand">
                        <HeaderTemplate>
                            <div class="row">
                        </HeaderTemplate>
                        <ItemTemplate>
                            <div class="col-md-4">
                                <div class="category-item">
                                    <asp:LinkButton ID="lnkCategory" runat="server" CommandName="SelectCategory" CommandArgument='<%# Eval("CategoryID") %>'>
                                        <h3><%# Eval("CategoryName") %></h3>
                                    </asp:LinkButton>
                                </div>
                            </div>
                        </ItemTemplate>
                        <FooterTemplate>
                            </div>
                        </FooterTemplate>
                    </asp:Repeater>
                </section>

                <!-- Featured Products -->
                <section class="featured-products">
                    <h2 class="mb-4">Sản phẩm nổi bật</h2>
                    <div class="row">
                        <asp:Repeater ID="rptFeaturedProducts" runat="server" OnItemCommand="rptFeaturedProducts_ItemCommand">
                            <ItemTemplate>
                                <div class="col-lg-3 col-md-4 col-sm-6 mb-4">
                                    <div class="card h-100 product-card">
                                        <div class="product-image-container">
                                            <img src='<%# Eval("ImageUrl") %>' class="card-img-top product-image" alt='<%# Eval("ProductName") %>' />
                                            <div class="product-badge">
                                                <span class="badge bg-danger">Hot</span>
                                            </div>
                                        </div>
                                        <div class="card-body d-flex flex-column">
                                            <h5 class="card-title product-title">
                                                <asp:Label ID="lblProductName" runat="server" Text='<%# Eval("ProductName") %>'></asp:Label>
                                            </h5>
                                            <p class="card-text product-category">
                                                <small class="text-muted">
                                                    <i class="fas fa-tag"></i> <%# Eval("CategoryName") %>
                                                </small>
                                            </p>
                                            <p class="card-text product-description">
                                                <asp:Label ID="lblDescription" runat="server" Text='<%# Eval("Description") %>'></asp:Label>
                                            </p>
                                            <div class="product-price-section mt-auto">
                                                <div class="price-row">
                                                    <span class="current-price">
                                                        <%# Eval("Price", "{0:N0} VNĐ") %>
                                                    </span>
                                                </div>
                                                <div class="stock-info">
                                                    <small class="text-success">
                                                        <i class="fas fa-check-circle"></i> Còn hàng: <%# Eval("Quantity") %>
                                                    </small>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="card-footer bg-transparent border-top-0">
                                            <div class="btn-group w-100" role="group">
                                                <asp:LinkButton ID="lnkViewDetail" runat="server" 
                                                    CommandName="ViewDetail" 
                                                    CommandArgument='<%# Eval("ProductID") %>' 
                                                    CssClass="btn btn-outline-primary btn-sm">
                                                    <i class="fas fa-eye"></i> Chi tiết
                                                </asp:LinkButton>
                                                <asp:LinkButton ID="lnkAddToCart" runat="server" 
                                                    CommandName="AddToCart" 
                                                    CommandArgument='<%# Eval("ProductID") %>' 
                                                    CssClass="btn btn-primary btn-sm">
                                                    <i class="fas fa-shopping-cart"></i> Thêm vào giỏ
                                                </asp:LinkButton>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                    
                    <!-- Empty State -->
                    <asp:Panel ID="pnlEmptyProducts" runat="server" Visible="false" CssClass="text-center py-5">
                        <div class="empty-state">
                            <i class="fas fa-box-open fa-3x text-muted mb-3"></i>
                            <h4 class="text-muted">Không tìm thấy sản phẩm</h4>
                            <p class="text-muted">Vui lòng thử lại với từ khóa khác hoặc chọn danh mục khác.</p>
                        </div>
                    </asp:Panel>
                </section>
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
    <script src="Content/Scripts/script.js"></script>
</body>
</html>

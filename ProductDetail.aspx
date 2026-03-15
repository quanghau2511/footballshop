<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ProductDetail.aspx.cs" Inherits="ProductDetail" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Chi tiết sản phẩm - Football Shop</title>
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
                <!-- Alert Messages -->
                <asp:Panel ID="pnlAlert" runat="server" CssClass="alert alert-danger alert-dismissible fade show" Visible="false">
                    <asp:Label ID="lblAlert" runat="server"></asp:Label>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </asp:Panel>

                <asp:Panel ID="pnlSuccess" runat="server" CssClass="alert alert-success alert-dismissible fade show" Visible="false">
                    <asp:Label ID="lblSuccess" runat="server"></asp:Label>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </asp:Panel>

                <!-- Product Detail -->
                <asp:Panel ID="pnlProductDetail" runat="server">
                    <div class="row">
                        <div class="col-md-5">
                            <div class="product-image-container">
                                <asp:Image ID="imgProduct" runat="server" CssClass="img-fluid rounded product-main-image" />
                            </div>
                        </div>
                        <div class="col-md-7">
                            <div class="product-info">
                                <h2 class="product-title">
                                    <asp:Label ID="lblProductName" runat="server"></asp:Label>
                                </h2>
                                
                                <div class="product-category mb-3">
                                    <span class="badge bg-secondary">
                                        <i class="fas fa-tag"></i> 
                                        <asp:Label ID="lblCategory" runat="server"></asp:Label>
                                    </span>
                                </div>

                                <div class="product-price mb-3">
                                    <h3 class="text-danger">
                                        <asp:Label ID="lblPrice" runat="server"></asp:Label>
                                    </h3>
                                </div>

                                <div class="product-stock mb-3">
                                    <span class="stock-info">
                                        <i class="fas fa-box"></i> Tồn kho: 
                                        <asp:Label ID="lblQuantity" runat="server"></asp:Label> sản phẩm
                                    </span>
                                </div>

                                <div class="product-description mb-4">
                                    <h5>Mô tả sản phẩm</h5>
                                    <div class="description-content" style="background: #f8f9fa; padding: 20px; border-radius: 8px; border-left: 4px solid #007bff; margin: 15px 0; line-height: 1.6;">
                                        <asp:Label ID="lblDescription" runat="server" style="color: #555; font-size: 14px; text-align: justify; word-wrap: break-word; white-space: normal; display: block;"></asp:Label>
                                    </div>
                                </div>

                                <div class="product-actions">
                                    <div class="d-flex gap-3 mb-3">
                                        <div class="quantity-selector">
                                            <label class="form-label">Số lượng:</label>
                                            <div class="input-group" style="width: 150px;">
                                                <asp:LinkButton ID="btnDecrease" runat="server" CssClass="btn btn-outline-secondary" OnClick="btnDecrease_Click">
                                                    <i class="fas fa-minus"></i>
                                                </asp:LinkButton>
                                                <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control text-center" Text="1"></asp:TextBox>
                                                <asp:LinkButton ID="btnIncrease" runat="server" CssClass="btn btn-outline-secondary" OnClick="btnIncrease_Click">
                                                    <i class="fas fa-plus"></i>
                                                </asp:LinkButton>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="d-grid gap-2 d-md-flex">
                                        <asp:Button ID="btnAddToCart" runat="server" Text="Thêm vào giỏ hàng" CssClass="btn btn-primary btn-lg" OnClick="btnAddToCart_Click" />
                                        <asp:Button ID="btnBuyNow" runat="server" Text="Mua ngay" CssClass="btn btn-success btn-lg" OnClick="btnBuyNow_Click" />
                                    </div>
                                </div>

                                <div class="product-features mt-4">
                                    <div class="row">
                                        <div class="col-6">
                                            <div class="feature-item">
                                                <i class="fas fa-shipping-fast text-primary"></i>
                                                <span>Giao hàng nhanh</span>
                                            </div>
                                        </div>
                                        <div class="col-6">
                                            <div class="feature-item">
                                                <i class="fas fa-shield-alt text-success"></i>
                                                <span>Bảo hành chính hãng</span>
                                            </div>
                                        </div>
                                        <div class="col-6">
                                            <div class="feature-item">
                                                <i class="fas fa-undo text-warning"></i>
                                                <span>Đổi trả trong 7 ngày</span>
                                            </div>
                                        </div>
                                        <div class="col-6">
                                            <div class="feature-item">
                                                <i class="fas fa-headset text-info"></i>
                                                <span>Hỗ trợ 24/7</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Product Tabs -->
                    <div class="row mt-3">
                        <div class="col-12">
                            <ul class="nav nav-tabs" id="productTabs" role="tablist">
                                <li class="nav-item" role="presentation">
                                    <button class="nav-link active" id="description-tab" data-bs-toggle="tab" data-bs-target="#description" type="button" role="tab">
                                        Mô tả chi tiết
                                    </button>
                                </li>
                                <li class="nav-item" role="presentation">
                                    <button class="nav-link" id="specifications-tab" data-bs-toggle="tab" data-bs-target="#specifications" type="button" role="tab">
                                        Thông số kỹ thuật
                                    </button>
                                </li>
                                <li class="nav-item" role="presentation">
                                    <button class="nav-link" id="reviews-tab" data-bs-toggle="tab" data-bs-target="#reviews" type="button" role="tab">
                                        Đánh giá
                                    </button>
                                </li>
                            </ul>
                            <div class="tab-content" id="productTabContent">
                                <div class="tab-pane fade show active" id="description" role="tabpanel">
                                    <div class="p-3" style="background: #fff; padding: 25px; border-radius: 10px; border: 1px solid #e9ecef; box-shadow: 0 2px 10px rgba(0,0,0,0.05); margin: 10px 0;">
                                        <h5>Mô tả chi tiết sản phẩm</h5>
                                        <div style="color: #555; font-size: 14px; text-align: justify; line-height: 1.6; margin: 15px 0;">
                                            <asp:Label ID="lblFullDescription" runat="server"></asp:Label>
                                        </div>
                                        <h5 class="mt-4">Đặc điểm nổi bật:</h5>
                                        <ul style="list-style: none; padding: 0;">
                                            <li style="padding: 8px 0; border-bottom: 1px solid #f0f0f0; display: flex; align-items: center;">
                                                <i class="fas fa-check text-success" style="margin-right: 10px; width: 20px;"></i> Chất liệu cao cấp, thoáng mát
                                            </li>
                                            <li style="padding: 8px 0; border-bottom: 1px solid #f0f0f0; display: flex; align-items: center;">
                                                <i class="fas fa-check text-success" style="margin-right: 10px; width: 20px;"></i> Thiết kế hiện đại, thời trang
                                            </li>
                                            <li style="padding: 8px 0; border-bottom: 1px solid #f0f0f0; display: flex; align-items: center;">
                                                <i class="fas fa-check text-success" style="margin-right: 10px; width: 20px;"></i> Công nghệ Dri-FIT giúp thấm hút mồ hôi
                                            </li>
                                            <li style="padding: 8px 0; border-bottom: 1px solid #f0f0f0; display: flex; align-items: center;">
                                                <i class="fas fa-check text-success" style="margin-right: 10px; width: 20px;"></i> Form dáng chuẩn, phù hợp mọi vóc dáng
                                            </li>
                                            <li style="padding: 8px 0; display: flex; align-items: center;">
                                                <i class="fas fa-check text-success" style="margin-right: 10px; width: 20px;"></i> Đường may chắc chắn, bền đẹp
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="tab-pane fade" id="specifications" role="tabpanel">
                                    <div class="p-3">
                                        <h5>Thông số kỹ thuật</h5>
                                        <table class="table table-bordered">
                                            <tr>
                                                <td><strong>Chất liệu</strong></td>
                                                <td>100% Polyester</td>
                                            </tr>
                                            <tr>
                                                <td><strong>Xuất xứ</strong></td>
                                                <td>Việt Nam</td>
                                            </tr>
                                            <tr>
                                                <td><strong>Thương hiệu</strong></td>
                                                <td>Nike/Adidas/Puma</td>
                                            </tr>
                                            <tr>
                                                <td><strong>Size</strong></td>
                                                <td>S, M, L, XL, XXL</td>
                                            </tr>
                                            <tr>
                                                <td><strong>Màu sắc</strong></td>
                                                <td>Đủ màu theo thiết kế</td>
                                            </tr>
                                        </table>
                                    </div>
                                </div>
                                <div class="tab-pane fade" id="reviews" role="tabpanel">
                                    <div class="p-3">
                                        <h5>Đánh giá từ khách hàng</h5>
                                        <p class="text-muted">Chưa có đánh giá nào. Hãy là người đầu tiên đánh giá sản phẩm này!</p>
                                        <button class="btn btn-outline-primary">Viết đánh giá</button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </asp:Panel>

                <!-- Error Panel -->
                <asp:Panel ID="pnlError" runat="server" Visible="false">
                    <div class="text-center py-5">
                        <i class="fas fa-exclamation-triangle fa-3x text-warning mb-3"></i>
                        <h3 class="text-warning">Không tìm thấy sản phẩm</h3>
                        <p class="text-muted">Sản phẩm bạn tìm kiếm không tồn tại hoặc đã bị xóa.</p>
                        <a href="Default.aspx" class="btn btn-primary">
                            <i class="fas fa-arrow-left"></i> Quay lại trang chủ
                        </a>
                    </div>
                </asp:Panel>
            </div>
        </main>

        <!-- Related Products -->
        <section class="related-products py-4">
            <div class="container">
                <h3 class="text-center mb-4">Sản phẩm liên quan</h3>
                <div class="row">
                    <asp:Repeater ID="rptRelatedProducts" runat="server" OnItemCommand="rptRelatedProducts_ItemCommand">
                        <ItemTemplate>
                            <div class="col-md-3 col-sm-6 mb-4">
                                <div class="card h-100 product-card">
                                    <div class="product-image-container">
                                        <img src='<%# Eval("ImageUrl") %>' class="card-img-top product-image" alt='<%# Eval("ProductName") %>' />
                                    </div>
                                    <div class="card-body d-flex flex-column">
                                        <h6 class="card-title product-title">
                                            <asp:Label ID="lblRelatedProductName" runat="server" Text='<%# Eval("ProductName") %>'></asp:Label>
                                        </h6>
                                        <p class="card-text product-price">
                                            <asp:Label ID="lblRelatedPrice" runat="server" Text='<%# Eval("Price", "{0:N0} VNĐ") %>'></asp:Label>
                                        </p>
                                        <div class="mt-auto">
                                            <asp:LinkButton ID="lnkViewDetail" runat="server" CommandName="ViewDetail" CommandArgument='<%# Eval("ProductID") %>' CssClass="btn btn-outline-primary btn-sm">
                                                Xem chi tiết
                                            </asp:LinkButton>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </section>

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

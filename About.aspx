<%@ Page Language="C#" AutoEventWireup="true" CodeFile="About.aspx.cs" Inherits="About" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Giới thiệu - Football Shop</title>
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
                    <li><a href="About.aspx" class="active">Giới thiệu</a></li>
                    <li><a href="Contact.aspx">Liên hệ</a></li>
                </ul>
            </div>
        </nav>

        <!-- Main Content -->
        <main class="main-content py-4">
            <div class="container">
                <div class="row">
                    <div class="col-12">
                        <div class="page-header text-center mb-5">
                            <h1 class="display-4">Về Football Shop</h1>
                            <p class="lead text-muted">Chuyên cung cấp quần áo bóng đá chính hãng</p>
                        </div>

                        <!-- About Content -->
                        <div class="row">
                            <div class="col-md-6 mb-4">
                                <div class="card h-100">
                                    <div class="card-body">
                                        <h4 class="card-title">
                                            <i class="fas fa-history text-primary"></i> Lịch sử hình thành
                                        </h4>
                                        <p class="card-text">
                                            Football Shop được thành lập vào năm 2020 với sứ mệnh mang đến những sản phẩm 
                                            quần áo bóng đá chất lượng cao cho người hâm mộ tại Việt Nam. Với hơn 5 năm kinh nghiệm, 
                                            chúng tôi đã trở thành một trong những địa chỉ uy tín nhất trong lĩnh vực này.
                                        </p>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-6 mb-4">
                                <div class="card h-100">
                                    <div class="card-body">
                                        <h4 class="card-title">
                                            <i class="fas fa-bullseye text-success"></i> Sứ mệnh & Tầm nhìn
                                        </h4>
                                        <p class="card-text">
                                            <strong>Sứ mệnh:</strong> Cung cấp sản phẩm chất lượng, giá cả hợp lý và dịch vụ 
                                            khách hàng tốt nhất.<br><br>
                                            <strong>Tầm nhìn:</strong> Trở thành hệ thống bán lẻ quần áo bóng đá 
                                            lớn nhất Việt Nam vào năm 2030.
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-4">
                                <div class="card h-100">
                                    <div class="card-body">
                                        <h4 class="card-title">
                                            <i class="fas fa-star text-warning"></i> Giá trị cốt lõi
                                        </h4>
                                        <ul class="card-text">
                                            <li><strong>Chất lượng:</strong> Sản phẩm chính hãng 100%</li>
                                            <li><strong>Uy tín:</strong> Luôn đặt khách hàng lên hàng đầu</li>
                                            <li><strong>Giá cả:</strong> Cạnh tranh nhất thị trường</li>
                                            <li><strong>Dịch vụ:</strong> Hỗ trợ 24/7</li>
                                        </ul>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-6 mb-4">
                                <div class="card h-100">
                                    <div class="card-body">
                                        <h4 class="card-title">
                                            <i class="fas fa-trophy text-danger"></i> Thành tựu
                                        </h4>
                                        <p class="card-text">
                                            <ul>
                                                <li>Phục vụ hơn 50,000 khách hàng</li>
                                                <li>Bán hơn 100,000 sản phẩm</li>
                                                <li>Đạt 4.8/5 sao đánh giá</li>
                                                <li>Đối tác chính thức của nhiều CLB</li>
                                            </ul>
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Features Section -->
                        <section class="features-section mb-5">
                            <h3 class="text-center mb-4">Tại sao chọn Football Shop?</h3>
                            <div class="row">
                                <div class="col-md-3 col-sm-6 mb-4">
                                    <div class="text-center">
                                        <div class="feature-icon mb-3">
                                            <i class="fas fa-certificate fa-3x text-primary"></i>
                                        </div>
                                        <h5>Sản phẩm chính hãng</h5>
                                        <p>Cam kết 100% hàng chính hãng, có đầy đủ tem mác và chứng từ</p>
                                    </div>
                                </div>

                                <div class="col-md-3 col-sm-6 mb-4">
                                    <div class="text-center">
                                        <div class="feature-icon mb-3">
                                            <i class="fas fa-shipping-fast fa-3x text-success"></i>
                                        </div>
                                        <h5>Giao hàng nhanh</h5>
                                        <p>Giao hàng trong 24h nội thành, 2-3 ngày toàn quốc</p>
                                    </div>
                                </div>

                                <div class="col-md-3 col-sm-6 mb-4">
                                    <div class="text-center">
                                        <div class="feature-icon mb-3">
                                            <i class="fas fa-shield-alt fa-3x text-warning"></i>
                                        </div>
                                        <h5>Bảo hành 6 tháng</h5>
                                        <p>Bảo hành mọi lỗi nhà sản xuất trong 6 tháng</p>
                                    </div>
                                </div>

                                <div class="col-md-3 col-sm-6 mb-4">
                                    <div class="text-center">
                                        <div class="feature-icon mb-3">
                                            <i class="fas fa-undo fa-3x text-danger"></i>
                                        </div>
                                        <h5>Đổi trả 7 ngày</h5>
                                        <p>Đổi trả miễn phí trong 7 ngày nếu không hài lòng</p>
                                    </div>
                                </div>
                            </div>
                        </section>

                        <!-- Team Section -->
                        <section class="team-section mb-5">
                            <h3 class="text-center mb-4">Đội ngũ của chúng tôi</h3>
                            <div class="row">
                                <div class="col-md-4 mb-4">
                                    <div class="card">
                                        <div class="card-body text-center">
                                            <div class="team-avatar mb-3">
                                                <i class="fas fa-user-tie fa-3x text-primary"></i>
                                            </div>
                                            <h5>Nguyễn Văn A</h5>
                                            <p class="text-muted">Giám đốc điều hành</p>
                                            <p>10 năm kinh nghiệm trong ngành bán lẻ thể thao</p>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-4 mb-4">
                                    <div class="card">
                                        <div class="card-body text-center">
                                            <div class="team-avatar mb-3">
                                                <i class="fas fa-user-tie fa-3x text-success"></i>
                                            </div>
                                            <h5>Trần Thị B</h5>
                                            <p class="text-muted">Trưởng phòng kinh doanh</p>
                                            <p>Chuyên gia về marketing và quản lý khách hàng</p>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-4 mb-4">
                                    <div class="card">
                                        <div class="card-body text-center">
                                            <div class="team-avatar mb-3">
                                                <i class="fas fa-user-tie fa-3x text-warning"></i>
                                            </div>
                                            <h5>Lê Văn C</h5>
                                            <p class="text-muted">Trưởng phòng vận hành</p>
                                            <p>Chuyên gia về logistics và chuỗi cung ứng</p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </section>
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

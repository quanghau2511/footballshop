<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Contact.aspx.cs" Inherits="Contact" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Liên hệ - Football Shop</title>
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
                    <li><a href="Contact.aspx" class="active">Liên hệ</a></li>
                </ul>
            </div>
        </nav>

        <!-- Main Content -->
        <main class="main-content py-4">
            <div class="container">
                <div class="row">
                    <div class="col-12">
                        <div class="page-header text-center mb-5">
                            <h1 class="display-4">Liên hệ với Football Shop</h1>
                            <p class="lead text-muted">Chúng tôi luôn sẵn sàng lắng nghe và hỗ trợ bạn</p>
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

                        <div class="row">
                            <!-- Contact Form -->
                            <div class="col-md-6 mb-4">
                                <div class="card">
                                    <div class="card-header">
                                        <h4><i class="fas fa-envelope"></i> Gửi tin nhắn cho chúng tôi</h4>
                                    </div>
                                    <div class="card-body">
                                        <div class="mb-3">
                                            <label for="txtName" class="form-label">Họ và tên <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Nhập họ và tên của bạn"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvName" runat="server" 
                                                ControlToValidate="txtName" 
                                                ErrorMessage="Vui lòng nhập họ và tên" 
                                                CssClass="text-danger" 
                                                Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>

                                        <div class="mb-3">
                                            <label for="txtEmail" class="form-label">Email <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="email@example.com" TextMode="Email"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                                                ControlToValidate="txtEmail" 
                                                ErrorMessage="Vui lòng nhập email" 
                                                CssClass="text-danger" 
                                                Display="Dynamic"></asp:RequiredFieldValidator>
                                            <asp:RegularExpressionValidator ID="revEmail" runat="server" 
                                                ControlToValidate="txtEmail" 
                                                ErrorMessage="Email không hợp lệ" 
                                                CssClass="text-danger" 
                                                Display="Dynamic"
                                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
                                        </div>

                                        <div class="mb-3">
                                            <label for="txtPhone" class="form-label">Điện thoại</label>
                                            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Nhập số điện thoại"></asp:TextBox>
                                        </div>

                                        <div class="mb-3">
                                            <label for="txtSubject" class="form-label">Chủ đề <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" placeholder="Nhập chủ đề"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvSubject" runat="server" 
                                                ControlToValidate="txtSubject" 
                                                ErrorMessage="Vui lòng nhập chủ đề" 
                                                CssClass="text-danger" 
                                                Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>

                                        <div class="mb-3">
                                            <label for="txtMessage" class="form-label">Nội dung <span class="text-danger">*</span></label>
                                            <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" 
                                                TextMode="MultiLine" Rows="5" placeholder="Nhập nội dung tin nhắn..."></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvMessage" runat="server" 
                                                ControlToValidate="txtMessage" 
                                                ErrorMessage="Vui lòng nhập nội dung" 
                                                CssClass="text-danger" 
                                                Display="Dynamic"></asp:RequiredFieldValidator>
                                        </div>

                                        <div class="mb-3">
                                            <div class="form-check">
                                                <asp:CheckBox ID="chkCopy" runat="server" CssClass="form-check-input" />
                                                <label class="form-check-label" for="chkCopy">
                                                    Gửi một bản sao đến email của tôi
                                                </label>
                                            </div>
                                        </div>

                                        <div class="d-grid">
                                            <asp:Button ID="btnSend" runat="server" Text="Gửi tin nhắn" 
                                                CssClass="btn btn-primary btn-lg" OnClick="btnSend_Click" />
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Contact Information -->
                            <div class="col-md-6 mb-4">
                                <div class="card">
                                    <div class="card-header">
                                        <h4><i class="fas fa-info-circle"></i> Thông tin liên hệ</h4>
                                    </div>
                                    <div class="card-body">
                                        <div class="contact-info">
                                            <div class="contact-item mb-3">
                                                <i class="fas fa-map-marker-alt text-primary fa-2x"></i>
                                                <div class="contact-details">
                                                    <h5>Địa chỉ</h5>
                                                    <p>123 Nguyễn Huệ, Phường Bến Nghé, Quận 1<br>TP. Hồ Chí Minh, Việt Nam</p>
                                                </div>
                                            </div>

                                            <div class="contact-item mb-3">
                                                <i class="fas fa-phone text-success fa-2x"></i>
                                                <div class="contact-details">
                                                    <h5>Điện thoại</h5>
                                                    <p>(028) 1234 5678<br>Hotline: 1900 1234</p>
                                                </div>
                                            </div>

                                            <div class="contact-item mb-3">
                                                <i class="fas fa-envelope text-warning fa-2x"></i>
                                                <div class="contact-details">
                                                    <h5>Email</h5>
                                                    <p>info@footballshop.vn<br>support@footballshop.vn</p>
                                                </div>
                                            </div>

                                            <div class="contact-item mb-3">
                                                <i class="fas fa-clock text-info fa-2x"></i>
                                                <div class="contact-details">
                                                    <h5>Giờ làm việc</h5>
                                                    <p>Thứ 2 - Thứ 6: 8:00 - 18:00<br>Thứ 7 - Chủ nhật: 9:00 - 17:00</p>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- Map Card -->
                                <div class="card">
                                    <div class="card-header">
                                        <h4><i class="fas fa-map"></i> Bản đồ</h4>
                                    </div>
                                    <div class="card-body">
                                        <div class="map-container">
                                            <iframe 
                                                src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3919.3121896!2d106.695172!3d10.776769!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x31752f3996f4b1d5%3A0x8b5e5a5f5f5f5f5f!2s123%20Nguy%E1%BB%85n%20Hu%E1%BB%87!5e0!3m2!1sen!2svn!4v1234567890!5m2!1sen!2svn" 
                                                width="100%" 
                                                height="300" 
                                                style="border:0;" 
                                                allowfullscreen="" 
                                                loading="lazy">
                                            </iframe>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Social Media Section -->
                        <section class="social-section mt-5">
                            <div class="text-center mb-4">
                                <h3>Theo dõi chúng tôi trên mạng xã hội</h3>
                                <p class="text-muted">Cập nhật thông tin sản phẩm mới và các chương trình khuyến mãi</p>
                            </div>
                            <div class="text-center">
                                <a href="#" class="btn btn-primary btn-lg me-2 mb-2">
                                    <i class="fab fa-facebook-f"></i> Facebook
                                </a>
                                <a href="#" class="btn btn-info btn-lg me-2 mb-2">
                                    <i class="fab fa-twitter"></i> Twitter
                                </a>
                                <a href="#" class="btn btn-danger btn-lg me-2 mb-2">
                                    <i class="fab fa-instagram"></i> Instagram
                                </a>
                                <a href="#" class="btn btn-success btn-lg mb-2">
                                    <i class="fab fa-tiktok"></i> TikTok
                                </a>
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

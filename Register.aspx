<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Register.aspx.cs" Inherits="Register" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Đăng ký - Football Shop</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" type="text/css" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" type="text/css" />
    <link href="Content/Css/style.css" rel="stylesheet" type="text/css" />
</head>
<body class="bg-light">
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
                                <a href="Default.aspx" class="btn btn-outline-primary">
                                    <i class="fas fa-home"></i> Trang chủ
                                </a>
                                <a href="Login.aspx" class="btn btn-primary">
                                    <i class="fas fa-sign-in-alt"></i> Đăng nhập
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </header>

        <!-- Main Content -->
        <main class="main-content py-5">
            <div class="container">
                <div class="row justify-content-center">
                    <div class="col-md-8 col-lg-6">
                        <div class="card shadow">
                            <div class="card-header bg-success text-white text-center">
                                <h4 class="mb-0">
                                    <i class="fas fa-user-plus"></i> Đăng ký tài khoản
                                </h4>
                            </div>
                            <div class="card-body">
                                <!-- Alert Messages -->
                                <asp:Panel ID="pnlAlert" runat="server" CssClass="alert alert-danger alert-dismissible fade show" Visible="false">
                                    <asp:Label ID="lblAlert" runat="server"></asp:Label>
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </asp:Panel>

                                <asp:Panel ID="pnlSuccess" runat="server" CssClass="alert alert-success alert-dismissible fade show" Visible="false">
                                    <asp:Label ID="lblSuccess" runat="server"></asp:Label>
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </asp:Panel>

                                <!-- Register Form -->
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="txtUsername" class="form-label">
                                            <i class="fas fa-user"></i> Tên đăng nhập <span class="text-danger">*</span>
                                        </label>
                                        <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" 
                                            placeholder="Nhập tên đăng nhập"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvUsername" runat="server" 
                                            ControlToValidate="txtUsername" 
                                            ErrorMessage="Vui lòng nhập tên đăng nhập" 
                                            CssClass="text-danger" 
                                            Display="Dynamic"></asp:RequiredFieldValidator>
                                    </div>

                                    <div class="col-md-6 mb-3">
                                        <label for="txtFullName" class="form-label">
                                            <i class="fas fa-id-card"></i> Họ và tên <span class="text-danger">*</span>
                                        </label>
                                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" 
                                            placeholder="Nhập họ và tên"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvFullName" runat="server" 
                                            ControlToValidate="txtFullName" 
                                            ErrorMessage="Vui lòng nhập họ và tên" 
                                            CssClass="text-danger" 
                                            Display="Dynamic"></asp:RequiredFieldValidator>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label for="txtEmail" class="form-label">
                                        <i class="fas fa-envelope"></i> Email <span class="text-danger">*</span>
                                    </label>
                                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" 
                                        placeholder="email@example.com" TextMode="Email"></asp:TextBox>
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

                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="txtPassword" class="form-label">
                                            <i class="fas fa-lock"></i> Mật khẩu <span class="text-danger">*</span>
                                        </label>
                                        <div class="input-group">
                                            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" 
                                                TextMode="Password" placeholder="Nhập mật khẩu"></asp:TextBox>
                                            <button class="btn btn-outline-secondary" type="button" id="togglePassword">
                                                <i class="fas fa-eye"></i>
                                            </button>
                                        </div>
                                        <asp:RequiredFieldValidator ID="rfvPassword" runat="server" 
                                            ControlToValidate="txtPassword" 
                                            ErrorMessage="Vui lòng nhập mật khẩu" 
                                            CssClass="text-danger" 
                                            Display="Dynamic"></asp:RequiredFieldValidator>
                                        <asp:RegularExpressionValidator ID="revPassword" runat="server" 
                                            ControlToValidate="txtPassword" 
                                            ErrorMessage="Mật khẩu tối thiểu 6 ký tự" 
                                            CssClass="text-danger" 
                                            Display="Dynamic"
                                            ValidationExpression=".{6,}"></asp:RegularExpressionValidator>
                                    </div>

                                    <div class="col-md-6 mb-3">
                                        <label for="txtConfirmPassword" class="form-label">
                                            <i class="fas fa-lock"></i> Xác nhận mật khẩu <span class="text-danger">*</span>
                                        </label>
                                        <div class="input-group">
                                            <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" 
                                                TextMode="Password" placeholder="Nhập lại mật khẩu"></asp:TextBox>
                                            <button class="btn btn-outline-secondary" type="button" id="toggleConfirmPassword">
                                                <i class="fas fa-eye"></i>
                                            </button>
                                        </div>
                                        <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" 
                                            ControlToValidate="txtConfirmPassword" 
                                            ErrorMessage="Vui lòng xác nhận mật khẩu" 
                                            CssClass="text-danger" 
                                            Display="Dynamic"></asp:RequiredFieldValidator>
                                        <asp:CompareValidator ID="cvPassword" runat="server" 
                                            ControlToValidate="txtConfirmPassword" 
                                            ControlToCompare="txtPassword" 
                                            ErrorMessage="Mật khẩu không khớp" 
                                            CssClass="text-danger" 
                                            Display="Dynamic"></asp:CompareValidator>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="txtPhone" class="form-label">
                                            <i class="fas fa-phone"></i> Điện thoại
                                        </label>
                                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" 
                                            placeholder="Nhập số điện thoại"></asp:TextBox>
                                    </div>

                                    <div class="col-md-6 mb-3">
                                        <label for="txtAddress" class="form-label">
                                            <i class="fas fa-map-marker-alt"></i> Địa chỉ
                                        </label>
                                        <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" 
                                            placeholder="Nhập địa chỉ"></asp:TextBox>
                                    </div>
                                </div>

                                <div class="mb-3 form-check">
                                    <asp:CheckBox ID="chkAgree" runat="server" CssClass="form-check-input" />
                                    <label class="form-check-label" for="chkAgree">
                                        Tôi đồng ý với <a href="#" class="text-primary">điều khoản sử dụng</a>
                                    </label>
                                    <asp:CustomValidator ID="cvAgree" runat="server" 
                                        ErrorMessage="Vui lòng đồng ý với điều khoản sử dụng" 
                                        CssClass="text-danger" 
                                        Display="Dynamic"
                                        OnServerValidate="cvAgree_ServerValidate"></asp:CustomValidator>
                                </div>

                                <div class="d-grid mb-3">
                                    <asp:Button ID="btnRegister" runat="server" Text="Đăng ký" 
                                        CssClass="btn btn-success btn-lg" OnClick="btnRegister_Click" />
                                </div>

                                <div class="text-center">
                                    <p class="mb-0">Đã có tài khoản?</p>
                                    <a href="Login.aspx" class="btn btn-outline-primary">
                                        <i class="fas fa-sign-in-alt"></i> Đăng nhập
                                    </a>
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
    <script>
        $(document).ready(function() {
            // Toggle password visibility
            $('#togglePassword').click(function() {
                var passwordField = $('#<%= txtPassword.ClientID %>');
                var passwordType = passwordField.attr('type');
                var icon = $(this).find('i');
                
                if (passwordType === 'password') {
                    passwordField.attr('type', 'text');
                    icon.removeClass('fa-eye').addClass('fa-eye-slash');
                } else {
                    passwordField.attr('type', 'password');
                    icon.removeClass('fa-eye-slash').addClass('fa-eye');
                }
            });

            $('#toggleConfirmPassword').click(function() {
                var passwordField = $('#<%= txtConfirmPassword.ClientID %>');
                var passwordType = passwordField.attr('type');
                var icon = $(this).find('i');
                
                if (passwordType === 'password') {
                    passwordField.attr('type', 'text');
                    icon.removeClass('fa-eye').addClass('fa-eye-slash');
                } else {
                    passwordField.attr('type', 'password');
                    icon.removeClass('fa-eye-slash').addClass('fa-eye');
                }
            });

            // Auto-hide alerts after 5 seconds
            setTimeout(function() {
                $('.alert').fadeOut('slow');
            }, 5000);
        });
    </script>
</body>
</html>

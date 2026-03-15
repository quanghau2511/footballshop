<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Checkout.aspx.cs" Inherits="Checkout" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Thanh toán - Football Shop</title>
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
                                <asp:LinkButton ID="lnkLogout" runat="server" Text="Đăng xuất" OnClick="lnkLogout_Click"></asp:LinkButton>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </header>

        <!-- Main Content -->
        <main class="main-content py-4">
            <div class="container">
                <div class="row">
                    <div class="col-lg-8">
                        <!-- Customer Information -->
                        <div class="card mb-4">
                            <div class="card-header">
                                <h5 class="mb-0">
                                    <i class="fas fa-user"></i> Thông tin khách hàng
                                </h5>
                            </div>
                            <div class="card-body">
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="txtFullName" class="form-label">Họ và tên <span class="text-danger">*</span></label>
                                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" required></asp:TextBox>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label for="txtPhone" class="form-label">Số điện thoại <span class="text-danger">*</span></label>
                                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" required></asp:TextBox>
                                    </div>
                                </div>
                                <div class="mb-3">
                                    <label for="txtEmail" class="form-label">Email</label>
                                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email"></asp:TextBox>
                                </div>
                                <div class="mb-3">
                                    <label for="txtAddress" class="form-label">Địa chỉ giao hàng <span class="text-danger">*</span></label>
                                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" required></asp:TextBox>
                                </div>
                                <div class="mb-3">
                                    <label for="txtNotes" class="form-label">Ghi chú</label>
                                    <asp:TextBox ID="txtNotes" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" placeholder="Ghi chú thêm về đơn hàng..."></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <!-- Payment Method -->
                        <div class="card mb-4">
                            <div class="card-header">
                                <h5 class="mb-0">
                                    <i class="fas fa-credit-card"></i> Phương thức thanh toán
                                </h5>
                            </div>
                            <div class="card-body">
                                <div class="form-check mb-2">
                                    <asp:RadioButton ID="radCOD" runat="server" GroupName="Payment" CssClass="form-check-input" Checked="true" />
                                    <label class="form-check-label" for="radCOD">
                                        <strong>Thanh toán khi nhận hàng (COD)</strong>
                                        <br>
                                        <small class="text-muted">Thanh toán bằng tiền mặt khi nhận được hàng</small>
                                    </label>
                                </div>
                                <div class="form-check mb-2">
                                    <asp:RadioButton ID="radBank" runat="server" GroupName="Payment" CssClass="form-check-input" />
                                    <label class="form-check-label" for="radBank">
                                        <strong>Chuyển khoản ngân hàng</strong>
                                        <br>
                                        <small class="text-muted">Chuyển khoản trước khi giao hàng</small>
                                    </label>
                                </div>
                                <div class="form-check">
                                    <asp:RadioButton ID="radCard" runat="server" GroupName="Payment" CssClass="form-check-input" />
                                    <label class="form-check-label" for="radCard">
                                        <strong>Thẻ tín dụng/Ghi nợ</strong>
                                        <br>
                                        <small class="text-muted">Thanh toán trực tuyến qua thẻ</small>
                                    </label>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-4">
                        <!-- Order Summary -->
                        <div class="card">
                            <div class="card-header">
                                <h5 class="mb-0">Tóm tắt đơn hàng</h5>
                            </div>
                            <div class="card-body">
                                <!-- Cart Items Summary -->
                                <asp:Repeater ID="rptOrderSummary" runat="server">
                                    <ItemTemplate>
                                        <div class="d-flex justify-content-between align-items-center mb-2">
                                            <div>
                                                <h6 class="mb-0"><%# Eval("ProductName") %></h6>
                                                <small class="text-muted">SL: <%# Eval("Quantity") %> x <%# Eval("Price", "{0:N0}") %></small>
                                            </div>
                                            <strong><%# Eval("Total", "{0:N0} VNĐ") %></strong>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>

                                <hr>

                                <!-- Pricing -->
                                <div class="d-flex justify-content-between mb-2">
                                    <span>Tạm tính:</span>
                                    <span><asp:Label ID="lblSubtotal" runat="server" Text="0 VNĐ"></asp:Label></span>
                                </div>
                                <div class="d-flex justify-content-between mb-2">
                                    <span>Phí vận chuyển:</span>
                                    <span><asp:Label ID="lblShipping" runat="server" Text="30,000 VNĐ"></asp:Label></span>
                                </div>
                                <div class="d-flex justify-content-between mb-3">
                                    <strong>Tổng cộng:</strong>
                                    <strong class="text-danger"><asp:Label ID="lblTotal" runat="server" Text="0 VNĐ"></asp:Label></strong>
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

                                <!-- Place Order Button -->
                                <div class="d-grid">
                                    <asp:Button ID="btnPlaceOrder" runat="server" Text="Đặt hàng" CssClass="btn btn-success btn-lg" OnClick="btnPlaceOrder_Click" />
                                    <a href="Cart.aspx" class="btn btn-secondary">Quay lại giỏ hàng</a>
                                </div>
                            </div>
                        </div>

                        <!-- Bank Information (hidden by default) -->
                        <asp:Panel ID="pnlBankInfo" runat="server" CssClass="card mt-3" Visible="false">
                            <div class="card-header">
                                <h6 class="mb-0">Thông tin chuyển khoản</h6>
                            </div>
                            <div class="card-body">
                                <p><strong>Ngân hàng:</strong> Vietcombank</p>
                                <p><strong>Số tài khoản:</strong> 1234567890</p>
                                <p><strong>Chủ tài khoản:</strong> FOOTBALL SHOP</p>
                                <p><strong>Nội dung:</strong> THANH TOAN DON HANG [Mã đơn hàng]</p>
                            </div>
                        </asp:Panel>
                    </div>
                </div>
            </div>
        </main>

        <!-- Footer -->
        <footer class="footer">
            <div class="container">
                <div class="row">
                    <div class="col-md-12">
                        <div class="copyright text-center">
                            <p>&copy; 2024 Football Shop. All rights reserved.</p>
                        </div>
                    </div>
                </div>
            </div>
        </footer>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
        $(document).ready(function() {
            // Show/hide bank info based on payment method
            $('input[name="Payment"]').change(function() {
                if ($('#<%= radBank.ClientID %>').is(':checked')) {
                    $('#<%= pnlBankInfo.ClientID %>').show();
                } else {
                    $('#<%= pnlBankInfo.ClientID %>').hide();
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

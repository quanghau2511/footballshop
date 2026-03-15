<%@ Page Language="C#" AutoEventWireup="true" CodeFile="OrderConfirmation.aspx.cs" Inherits="OrderConfirmation" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Xác nhận đơn hàng - Football Shop</title>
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
                    <div class="col-md-12">
                        <div class="logo text-center">
                            <h1><a href="Default.aspx">Football Shop</a></h1>
                        </div>
                    </div>
                </div>
            </div>
        </header>

        <!-- Main Content -->
        <main class="main-content py-5">
            <div class="container">
                <div class="row justify-content-center">
                    <div class="col-md-8">
                        <div class="card">
                            <div class="card-body text-center py-5">
                                <!-- Success Icon -->
                                <div class="mb-4">
                                    <i class="fas fa-check-circle fa-5x text-success"></i>
                                </div>
                                
                                <!-- Success Message -->
                                <h2 class="text-success mb-3">Đặt hàng thành công!</h2>
                                <p class="text-muted mb-4">Cảm ơn bạn đã đặt hàng tại Football Shop. Chúng tôi sẽ liên hệ với bạn sớm nhất.</p>
                                
                                <!-- Order Information -->
                                <div class="alert alert-info text-start">
                                    <h5><i class="fas fa-info-circle"></i> Thông tin đơn hàng</h5>
                                    <p class="mb-2"><strong>Mã đơn hàng:</strong> #<asp:Label ID="lblOrderID" runat="server" Text=""></asp:Label></p>
                                    <p class="mb-2"><strong>Ngày đặt:</strong> <asp:Label ID="lblOrderDate" runat="server" Text=""></asp:Label></p>
                                    <p class="mb-2"><strong>Tổng tiền:</strong> <asp:Label ID="lblTotalAmount" runat="server" Text=""></asp:Label></p>
                                    <p class="mb-0"><strong>Trạng thái:</strong> <span class="badge bg-warning">Chờ xử lý</span></p>
                                </div>

                                <!-- Customer Information -->
                                <div class="alert alert-light text-start">
                                    <h5><i class="fas fa-user"></i> Thông tin giao hàng</h5>
                                    <p class="mb-2"><strong>Khách hàng:</strong> <asp:Label ID="lblCustomerName" runat="server" Text=""></asp:Label></p>
                                    <p class="mb-2"><strong>Điện thoại:</strong> <asp:Label ID="lblCustomerPhone" runat="server" Text=""></asp:Label></p>
                                    <p class="mb-2"><strong>Email:</strong> <asp:Label ID="lblCustomerEmail" runat="server" Text=""></asp:Label></p>
                                    <p class="mb-0"><strong>Địa chỉ:</strong> <asp:Label ID="lblCustomerAddress" runat="server" Text=""></asp:Label></p>
                                </div>

                                <!-- Order Items -->
                                <div class="table-responsive">
                                    <h5 class="mb-3"><i class="fas fa-box"></i> Sản phẩm đã đặt</h5>
                                    <asp:Repeater ID="rptOrderItems" runat="server">
                                        <HeaderTemplate>
                                            <table class="table table-hover">
                                                <thead>
                                                    <tr>
                                                        <th>Sản phẩm</th>
                                                        <th>Giá</th>
                                                        <th>Số lượng</th>
                                                        <th>Thành tiền</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <tr>
                                                <td>
                                                    <div class="d-flex align-items-center">
                                                        <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("ProductName") %>' style="width: 40px; height: 40px; object-fit: cover;" class="rounded me-2" />
                                                        <span><%# Eval("ProductName") %></span>
                                                    </div>
                                                </td>
                                                <td><%# Eval("Price", "{0:N0} VNĐ") %></td>
                                                <td><%# Eval("Quantity") %></td>
                                                <td><strong><%# Eval("Total", "{0:N0} VNĐ") %></strong></td>
                                            </tr>
                                        </ItemTemplate>
                                        <FooterTemplate>
                                                </tbody>
                                            </table>
                                        </FooterTemplate>
                                    </asp:Repeater>
                                </div>

                                <!-- Action Buttons -->
                                <div class="d-grid gap-2 d-md-flex justify-content-md-center mt-4">
                                    <a href="Default.aspx" class="btn btn-primary">
                                        <i class="fas fa-home"></i> Về trang chủ
                                    </a>
                                    <a href="OrderHistory.aspx" class="btn btn-outline-primary">
                                        <i class="fas fa-list"></i> Xem lịch sử đơn hàng
                                    </a>
                                    <asp:Button ID="btnPrintOrder" runat="server" Text="In đơn hàng" CssClass="btn btn-outline-secondary" OnClick="btnPrintOrder_Click" />
                                </div>

                                <!-- Additional Information -->
                                <div class="mt-4">
                                    <div class="alert alert-warning">
                                        <h6><i class="fas fa-exclamation-triangle"></i> Lưu ý quan trọng</h6>
                                        <ul class="mb-0 text-start">
                                            <li>Đơn hàng của bạn đang được xử lý và sẽ được giao trong 2-3 ngày làm việc.</li>
                                            <li>Bạn sẽ nhận được email xác nhận khi đơn hàng được gửi đi.</li>
                                            <li>Nếu có bất kỳ câu hỏi nào, vui lòng liên hệ hotline: 1900-1234</li>
                                        </ul>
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
            // Auto-print functionality
            function printOrder() {
                window.print();
            }
        });
    </script>
</body>
</html>

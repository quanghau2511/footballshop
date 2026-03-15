<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Cart.aspx.cs" Inherits="Cart" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Giỏ hàng - Football Shop</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="Content/Css/style.css" rel="stylesheet" />
</head>

<body>

<form id="form1" runat="server">

<!-- HEADER -->
<header class="header">
<div class="container">
<div class="row">

<div class="col-md-4">
<h2>
<a href="Default.aspx">Football Shop</a>
</h2>
</div>

<div class="col-md-8 text-end">

<asp:Label ID="lblUser" runat="server"></asp:Label>

<asp:LinkButton ID="lnkLogin" runat="server"
Text="Đăng nhập"
OnClick="lnkLogin_Click" />

<asp:LinkButton ID="lnkLogout" runat="server"
Text="Đăng xuất"
Visible="false"
OnClick="lnkLogout_Click" />

<asp:LinkButton ID="lnkAdmin" runat="server"
Text="Quản trị"
Visible="false"
CssClass="btn btn-warning btn-sm"
OnClick="lnkAdmin_Click" />

<asp:LinkButton ID="lnkCart" runat="server"
Text="Giỏ hàng"
OnClick="lnkCart_Click" />

</div>

</div>
</div>
</header>

<!-- NAV -->
<nav class="main-nav">
<div class="container">
<ul class="nav">

<li><a href="Default.aspx">Trang chủ</a></li>
<li><a href="Products.aspx">Sản phẩm</a></li>
<li><a href="About.aspx">Giới thiệu</a></li>
<li><a href="Contact.aspx">Liên hệ</a></li>

</ul>
</div>
</nav>

<!-- MAIN -->
<div class="container mt-4">

<h2>
<i class="fas fa-shopping-cart"></i>
Giỏ hàng của bạn
</h2>

<br>

<!-- ALERT -->

<asp:Panel ID="pnlAlert" runat="server"
CssClass="alert alert-danger"
Visible="false">

<asp:Label ID="lblAlert" runat="server"></asp:Label>

</asp:Panel>

<asp:Panel ID="pnlSuccess" runat="server"
CssClass="alert alert-success"
Visible="false">

<asp:Label ID="lblSuccess" runat="server"></asp:Label>

</asp:Panel>

<!-- CART -->

<asp:Panel ID="pnlCartContent" runat="server">

<asp:GridView ID="gvCart"
runat="server"
AutoGenerateColumns="false"
CssClass="table table-bordered"
DataKeyNames="ProductID"
OnRowCommand="gvCart_RowCommand"
OnRowDeleting="gvCart_RowDeleting"
OnRowDataBound="gvCart_RowDataBound">

<Columns>

<asp:BoundField DataField="ProductName" HeaderText="Sản phẩm" />

<asp:BoundField DataField="Price"
HeaderText="Đơn giá"
DataFormatString="{0:N0} VNĐ" />

<asp:TemplateField HeaderText="Số lượng">
<ItemTemplate>
<asp:TextBox ID="txtQuantity" runat="server" 
    Text='<%# Eval("Quantity") %>' 
    CssClass="form-control form-control-sm" 
    Width="80px"
    AutoPostBack="true"
    OnTextChanged="txtQuantity_TextChanged" />
</ItemTemplate>
</asp:TemplateField>

<asp:BoundField DataField="Total"
HeaderText="Thành tiền"
DataFormatString="{0:N0} VNĐ" />

<asp:TemplateField HeaderText="Thao tác">
<ItemTemplate>
<asp:LinkButton ID="lnkDecrease" runat="server" 
    CommandName="DecreaseQuantity"
    CssClass="btn btn-sm btn-outline-secondary me-1">
    <i class="fas fa-minus"></i>
</asp:LinkButton>
<asp:LinkButton ID="lnkIncrease" runat="server" 
    CommandName="IncreaseQuantity"
    CssClass="btn btn-sm btn-outline-primary">
    <i class="fas fa-plus"></i>
</asp:LinkButton>
</ItemTemplate>
</asp:TemplateField>

<asp:CommandField ShowDeleteButton="true" ButtonType="Button" ControlStyle-CssClass="btn btn-sm btn-danger" />

</Columns>

</asp:GridView>

<br>

<div class="row">
<div class="col-md-6">

<!-- Coupon Section -->
<div class="card mb-3">
<div class="card-body">
<h6>Mã giảm giá</h6>
<div class="input-group">
<asp:TextBox ID="txtCouponCode" runat="server" 
    CssClass="form-control" 
    placeholder="Nhập mã giảm giá">
</asp:TextBox>
<asp:Button ID="btnApplyCoupon" runat="server" 
    Text="Áp dụng" 
    CssClass="btn btn-outline-primary"
    OnClick="btnApplyCoupon_Click" />
</div>
</div>
</div>

<a href="Default.aspx" class="btn btn-primary">
Tiếp tục mua sắm
</a>

</div>

<div class="col-md-6">

<!-- Cart Summary -->
<div class="card">
<div class="card-body">
<h6>Tóm tắt giỏ hàng</h6>
<div class="row mb-2">
<div class="col-6">Tạm tính:</div>
<div class="col-6 text-end">
<asp:Label ID="lblSubtotal" runat="server" Text="0 VNĐ"></asp:Label>
</div>
</div>
<div class="row mb-2">
<div class="col-6">Phí vận chuyển:</div>
<div class="col-6 text-end">
<asp:Label ID="lblShipping" runat="server" Text="30,000 VNĐ"></asp:Label>
</div>
</div>
<hr>
<div class="row mb-3">
<div class="col-6"><strong>Tổng cộng:</strong></div>
<div class="col-6 text-end">
<asp:Label ID="lblTotal" runat="server" Text="30,000 VNĐ" CssClass="fw-bold"></asp:Label>
</div>
</div>

<asp:Button ID="btnUpdateCart"
runat="server"
Text="Cập nhật giỏ hàng"
CssClass="btn btn-outline-secondary btn-sm me-2"
OnClick="btnUpdateCart_Click" />

<asp:Button ID="btnClearCart"
runat="server"
Text="Xóa giỏ hàng"
CssClass="btn btn-danger btn-sm me-2"
OnClick="btnClearCart_Click" />

<asp:Button ID="btnCheckout"
runat="server"
Text="Thanh toán"
CssClass="btn btn-success"
OnClick="btnCheckout_Click" />

</div>
</div>

</div>

</div>

</asp:Panel>

<!-- EMPTY CART -->

<asp:Panel ID="pnlEmptyCart"
runat="server"
Visible="false">

<h3>Giỏ hàng trống</h3>

<a href="Default.aspx" class="btn btn-primary">
Mua sắm ngay
</a>

</asp:Panel>

</div>

</form>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
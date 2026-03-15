<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Customers.aspx.cs" Inherits="Admin_Customers" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Quản lý khách hàng - Football Shop Admin</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" type="text/css" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" type="text/css" />
    <link href="../Content/Css/style.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <!-- Admin Header -->
        <header class="admin-header bg-dark text-white">
            <div class="container-fluid">
                <div class="row align-items-center">
                    <div class="col-md-4">
                        <h3 class="mb-0">
                            <i class="fas fa-cog"></i> Football Shop Admin
                        </h3>
                    </div>
                    <div class="col-md-8 text-end">
                        <span class="me-3">
                            <i class="fas fa-user"></i> 
                            <asp:Label ID="lblAdminName" runat="server"></asp:Label>
                        </span>
                        <a href="../Default.aspx" class="btn btn-outline-light btn-sm me-2">
                            <i class="fas fa-home"></i> Xem website
                        </a>
                        <asp:LinkButton ID="lnkLogout" runat="server" CssClass="btn btn-danger btn-sm" OnClick="lnkLogout_Click">
                            <i class="fas fa-sign-out-alt"></i> Đăng xuất
                        </asp:LinkButton>
                    </div>
                </div>
            </div>
        </header>

        <!-- Admin Navigation -->
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
            <div class="container-fluid">
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#adminNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="adminNav">
                    <ul class="navbar-nav">
                        <li class="nav-item">
                            <a class="nav-link" href="Default.aspx">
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
                            <a class="nav-link active" href="Customers.aspx">
                                <i class="fas fa-users"></i> Quản lý khách hàng
                            </a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <!-- Main Content -->
        <main class="main-content py-4">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-12">
                        <div class="card">
                            <!-- Alert Messages -->
                            <asp:Panel ID="pnlAlert" runat="server" CssClass="alert alert-danger alert-dismissible fade show" Visible="false">
                                <asp:Label ID="lblAlert" runat="server"></asp:Label>
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </asp:Panel>

                            <asp:Panel ID="pnlSuccess" runat="server" CssClass="alert alert-success alert-dismissible fade show" Visible="false">
                                <asp:Label ID="lblSuccess" runat="server"></asp:Label>
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </asp:Panel>

                            <div class="card-header d-flex justify-content-between align-items-center">
                                <h5 class="mb-0">
                                    <i class="fas fa-users"></i> Quản lý khách hàng
                                </h5>
                                <div class="d-flex gap-2">
                                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control form-control-sm" 
                                        placeholder="Tìm kiếm khách hàng..." Width="200px"></asp:TextBox>
                                    <asp:Button ID="btnSearch" runat="server" Text="Tìm kiếm" 
                                        CssClass="btn btn-outline-primary btn-sm" OnClick="btnSearch_Click" />
                                </div>
                            </div>
                            <div class="card-body">
                                <!-- Customers Grid -->
                                <asp:GridView ID="gvCustomers" runat="server" AutoGenerateColumns="False" 
                                    CssClass="table table-striped table-hover" DataKeyNames="CustomerID"
                                    OnRowDeleting="gvCustomers_RowDeleting">
                                    <Columns>
                                        <asp:BoundField DataField="CustomerID" HeaderText="ID" ReadOnly="True" />
                                        <asp:BoundField DataField="Username" HeaderText="Tên đăng nhập" />
                                        <asp:BoundField DataField="FullName" HeaderText="Họ tên" />
                                        <asp:BoundField DataField="Phone" HeaderText="Điện thoại" />
                                        <asp:TemplateField HeaderText="Vai trò">
                                            <ItemTemplate>
                                                <asp:Label ID="lblRole" runat="server" 
                                                    Text='<%# GetRoleText(Eval("Role").ToString()) %>'
                                                    CssClass='<%# "badge bg-" + GetRoleClass(Eval("Role").ToString()) %>'>
                                                </asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Thao tác">
                                            <ItemTemplate>
                                                <asp:LinkButton ID="lnkDelete" runat="server" CommandName="Delete" 
                                                    CssClass="btn btn-sm btn-outline-danger"
                                                    OnClientClick="return confirm('Bạn có chắc muốn xóa khách hàng này?');">
                                                    <i class="fas fa-trash"></i> Xóa
                                                </asp:LinkButton>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                </asp:GridView>

                                <!-- No Customers Message -->
                                <asp:Panel ID="pnlNoCustomers" runat="server" Visible="false" CssClass="text-center py-4">
                                    <i class="fas fa-users fa-3x text-muted mb-3"></i>
                                    <p class="text-muted">Chưa có khách hàng nào.</p>
                                </asp:Panel>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>

        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </form>
</body>
</html>

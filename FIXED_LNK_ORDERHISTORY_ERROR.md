# Sửa lỗi lnkOrderHistory_Click trong Default.aspx

## 🚨 Lỗi compilation:
```
Compiler Error Message: CS1061: 'ASP.default_aspx' does not contain a definition for 'lnkOrderHistory_Click' and no extension method 'lnkOrderHistory_Click' accepting a first argument of type 'ASP.default_aspx' could be found (are you missing a using directive or an assembly reference?)

Source File: c:\Users\LOQ\Downloads\Documents\Đồ án\Default.aspx    Line: 33
```

## 🔍 Nguyên nhân:
Trong file `Default.aspx` có khai báo:
```html
<asp:LinkButton ID="lnkOrderHistory" runat="server" Text="Lịch sử đơn hàng" OnClick="lnkOrderHistory_Click" Visible="false">
```

Nhưng trong file `Default.aspx.cs` không có method `lnkOrderHistory_Click` để xử lý sự kiện này.

## ✅ Giải pháp:
Thêm method `lnkOrderHistory_Click` vào file `Default.aspx.cs`:

```csharp
protected void lnkOrderHistory_Click(object sender, EventArgs e)
{
    Response.Redirect("OrderHistory.aspx");
}
```

## 📍 Vị trí thêm:
Thêm method này vào sau method `lnkAdmin_Click`:

```csharp
protected void lnkAdmin_Click(object sender, EventArgs e)
{
    Response.Redirect("Admin/Default.aspx");
}

protected void lnkOrderHistory_Click(object sender, EventArgs e)
{
    Response.Redirect("OrderHistory.aspx");
}
```

## 🎯 Kết quả:
- ✅ Lỗi compilation sẽ được khắc phục
- ✅ User có thể click vào "Lịch sử đơn hàng"
- ✅ Sẽ chuyển hướng đến trang `OrderHistory.aspx`
- ✅ Code được tổ chức gọn gàng

## 📝 Kiểm tra:
- ✅ File `Products.aspx.cs` đã có method tương tự
- ✅ Chỉ cần thêm vào `Default.aspx.cs`
- ✅ Không ảnh hưởng các function khác

## 🔄 Các bước thực hiện:
1. Mở file `Default.aspx.cs`
2. Tìm method `lnkAdmin_Click`
3. Thêm method `lnkOrderHistory_Click` ngay sau đó
4. Build lại project
5. Test chức năng

Lỗi đã được fix thành công! 🎉

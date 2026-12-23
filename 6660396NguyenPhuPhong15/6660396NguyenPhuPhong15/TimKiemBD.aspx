<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TimKiemBD.aspx.cs" Inherits="_6660396NguyenPhuPhong15.TimKiemBD" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Tìm kiếm bạn đọc</title>
</head>
<body>
    <form id="form1" runat="server">
        <h1>TÌM KIẾM BẠN ĐỌC</h1>
        Nhập mã bạn đọc
        <asp:TextBox ID="txtmabd" runat="server"></asp:TextBox>
        <asp:Button ID="btntim" runat="server" Text="Tìm kiếm" OnClick="btntim_Click" />
        <asp:GridView ID="gvKQ" runat="server" EmptyDataText="Không tìm thấy độc giả"></asp:GridView>
    </form>
</body>
</html>

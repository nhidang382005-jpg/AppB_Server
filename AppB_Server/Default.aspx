<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="AppB_Server.Default" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>AppB - Server</title>
</head>
<body>
    <form id="form1" runat="server">
        <div style="font-family:Arial; padding:20px; border:2px solid green; width:450px; border-radius:10px;">
            <h2 style="color:green;">ỨNG DỤNG B (APPB_SERVER)</h2>
            <hr />
            <p>Tên SP nhận từ AppA: <asp:Label ID="lblTen" runat="server" Text="..." Font-Bold="true"></asp:Label></p>
            <p>Giá nhận từ AppA: <asp:Label ID="lblGia" runat="server" Text="..." Font-Bold="true"></asp:Label></p>
            <hr />
            <p><b>Nhập phản hồi gửi lại cho AppA:</b></p>
            <asp:TextBox ID="txtPhanHoi" runat="server" Width="250px"></asp:TextBox>
            <asp:Button ID="btnSendBack" runat="server" Text="SendBack -> AppA" OnClick="btnSendBack_Click" />
        </div>
    </form>
</body>
</html>
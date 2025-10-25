<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="Login.aspx.cs" Inherits="centerfeedback.Login" %>

<asp:Content ID="c1" ContentPlaceHolderID="MainContent" runat="server">
  <style>
    .login{max-width:380px;margin:10px auto;text-align:center}
    .login h2{color:#1e4b7a;margin-bottom:18px;animation:fadeIn .8s ease}
    .login input{width:100%;padding:10px;border:1px solid #d7e3f1;border-radius:10px;margin:6px 0}
    .btn{background:#2c7dc9;color:#fff;border:none;border-radius:10px;padding:12px;width:100%;margin-top:8px;cursor:pointer}
    .err{color:#e63946;margin-top:8px}
    @keyframes fadeIn{from{opacity:0;transform:translateY(6px)}to{opacity:1;transform:none}}
  </style>

  <div class="login">
    <h2>Login / تسجيل الدخول</h2>
    <asp:TextBox ID="txtUser" runat="server" placeholder="Username / اسم المستخدم"></asp:TextBox>
    <asp:TextBox ID="txtPass" runat="server" TextMode="Password" placeholder="Password / كلمة المرور"></asp:TextBox>
    <asp:Button ID="btnLogin" runat="server" CssClass="btn" Text="Login / دخول" OnClick="btnLogin_Click" />
    <asp:Label ID="lblMessage" runat="server" CssClass="err"></asp:Label>
  </div>
</asp:Content>
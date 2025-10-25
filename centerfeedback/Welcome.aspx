<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="Welcome.aspx.cs" Inherits="centerfeedback.Welcome" %>

<asp:Content ID="c1" ContentPlaceHolderID="MainContent" runat="server">
  <style>
    .w-wrap{text-align:center;padding:30px 10px}
    h1{color:#1e4b7a;margin:0 0 10px}
    p{color:#4a6b8f}
    .lang{margin-top:22px;display:flex;gap:12px;justify-content:center}
    .btn{background:#2c7dc9;color:#fff;border:none;border-radius:10px;padding:12px 20px;cursor:pointer}
  </style>
  <div class="w-wrap">
    <h1 id="hdr" runat="server"></h1>
    <p id="msg" runat="server"></p>
    <div class="lang">
      <asp:Button ID="btnAr" runat="server" CssClass="btn" Text="العربية 🇸🇦" OnClick="btnAr_Click" />
      <asp:Button ID="btnEn" runat="server" CssClass="btn" Text="English 🇬🇧" OnClick="btnEn_Click" />
    </div>
  </div>
</asp:Content>
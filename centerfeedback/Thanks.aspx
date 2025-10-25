<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="Thanks.aspx.cs" Inherits="centerfeedback.Thanks" %>

<asp:Content ID="c1" ContentPlaceHolderID="MainContent" runat="server">
  <style>
    .t-wrap{text-align:center;padding:40px 10px}
    h2{color:#1e4b7a;margin:0 0 8px}
    p{color:#4a6b8f}
  </style>
  <div class="t-wrap">
    <h2 id="ttl" runat="server"></h2>
    <p id="sub" runat="server"></p>
  </div>
</asp:Content>
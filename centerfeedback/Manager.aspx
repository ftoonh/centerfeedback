<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="Manager.aspx.cs" Inherits="centerfeedback.Manager" %>

<asp:Content ID="c1" ContentPlaceHolderID="MainContent" runat="server">
  <style>
    body {
        font-family: 'Segoe UI', Tahoma, sans-serif;
        background-color: #f3f8fc;
        animation: fadeInPage 0.8s ease-in-out;
    }

    @keyframes fadeInPage {
        from { opacity: 0; transform: translateY(10px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .filters {
        display: flex; gap: 10px; align-items: center; justify-content: center;
        flex-wrap: wrap; margin-bottom: 16px; padding-top: 10px;
        animation: fadeSlide 0.8s ease;
    }

    .filters input, .filters button {
        padding: 10px; border-radius: 8px; border: 1px solid #d7e3f1;
    }

    .filters .btn {
        background: #2c7dc9; color: #fff; border: none; cursor: pointer; transition: 0.3s;
    }
    .filters .btn:hover { background: #1e5fa3; }

    .lang-btn {
        background: #f0f4ff; color: #1e4b7a; border: 1px solid #bcd2f0;
        padding: 8px 14px; border-radius: 8px; cursor: pointer; transition: 0.3s;
    }
    .lang-btn:hover { background: #dbe9ff; }

    .cards {
        display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
        gap: 18px; margin: 25px;
    }

    .card {
        background: #f7fbff; border: 1px solid #e2eef8; border-radius: 12px;
        padding: 18px; text-align: center;
        box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        transform: translateY(15px);
        opacity: 0;
        animation: fadeUp 1s ease forwards;
        transition: 0.3s;
    }

    .card:hover {
        transform: scale(1.04);
        box-shadow: 0 4px 14px rgba(0,0,0,0.15);
    }

    .card:nth-child(1) { animation-delay: 0.2s; }
    .card:nth-child(2) { animation-delay: 0.4s; }
    .card:nth-child(3) { animation-delay: 0.6s; }

    @keyframes fadeUp {
        to { transform: translateY(0); opacity: 1; }
    }

    .kpi { font-size: 28px; color: #1e4b7a; margin-top: 6px; }

    .tbl {
        width: 95%; border-collapse: collapse; margin: 25px auto;
        background: #fff; border-radius: 10px;
        box-shadow: 0 3px 12px rgba(0,0,0,0.06);
        animation: fadeTable 1s ease-in-out;
    }

    @keyframes fadeTable {
        from { opacity: 0; transform: scale(0.98); }
        to { opacity: 1; transform: scale(1); }
    }

    .tbl th, .tbl td {
        border-bottom: 1px solid #eef2f7; padding: 10px; text-align: center;
    }

    .tbl th {
        background: #1e4b7a; color: #fff; font-weight: normal;
    }

    .tbl tr:nth-child(even) { background: #f8fbff; }

    .chartWrap {
        margin-top: 30px; text-align: center;
        animation: fadeSlide 0.8s ease-in;
    }

    @keyframes fadeSlide {
        from { opacity: 0; transform: translateY(8px); }
        to { opacity: 1; transform: translateY(0); }
    }
  </style>

  <!-- الفلاتر -->
  <div class="filters">
    <span id="lblPick" runat="server"></span>
    <asp:TextBox ID="txtDay" runat="server" TextMode="Date"></asp:TextBox>
    <input type="month" id="txtMonth" name="txtMonth" />
    <asp:Button ID="btnFilter" runat="server" CssClass="btn" OnClick="btnFilter_Click" />
    <asp:Button ID="btnAll" runat="server" CssClass="btn" OnClick="btnAll_Click" />
    <asp:Button ID="btnLang" runat="server" CssClass="lang-btn" OnClick="btnLang_Click" />
  </div>

  <!-- المؤشرات -->
  <div class="cards">
    <div class="card">
      <div id="lblSatis" runat="server"></div>
      <canvas id="satisfaction" width="240" height="140"></canvas>
      <div class="kpi" id="kpiSatis" runat="server"></div>
    </div>
    <div class="card">
      <div id="lblBest" runat="server"></div>
      <div class="kpi" id="kpiBest" runat="server"></div>
    </div>
    <div class="card">
      <div id="lblWorst" runat="server"></div>
      <div class="kpi" id="kpiWorst" runat="server"></div>
    </div>
  </div>

  <!-- الجدول -->
  <asp:Literal ID="ltlTable" runat="server"></asp:Literal>

  <!-- الرسم -->
  <div class="chartWrap">
    <canvas id="bar" height="260"></canvas>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</asp:Content>
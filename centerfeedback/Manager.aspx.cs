using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text;
using System.Web.UI;

namespace centerfeedback
{
    public partial class Manager : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["admin"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                if (Session["lang"] == null) Session["lang"] = "ar";
                Localize();
                LoadData();
            }
        }

        void Localize()
        {
            bool ar = ((Session["lang"] as string) ?? "ar") == "ar";
            lblPick.InnerText = ar ? "اختر تاريخ (يوم أو شهر):" : "Pick a date (day or month):";
            btnFilter.Text = ar ? "عرض" : "Show";
            btnAll.Text = ar ? "عرض الكل" : "Show All";
            btnLang.Text = ar ? "English" : "العربية";
            lblSatis.InnerText = ar ? "نسبة الرضا العامة" : "Overall Satisfaction";
            lblBest.InnerText = ar ? "أكثر قسم إيجابي" : "Top Positive Section";
            lblWorst.InnerText = ar ? "أكثر قسم سلبي" : "Top Negative Section";
        }

        protected void btnLang_Click(object sender, EventArgs e)
        {
            Session["lang"] = ((Session["lang"] as string) == "ar") ? "en" : "ar";
            Localize();
            LoadData();
        }

        protected void btnFilter_Click(object sender, EventArgs e) => LoadData();

        protected void btnAll_Click(object sender, EventArgs e)
        {
            txtDay.Text = "";
            LoadData(); // حذف السطر اللي يسبب الخطأ ✅
        }

        void LoadData()
        {
            string path = Server.MapPath("~/App_Data/feedbacks.txt");
            if (!File.Exists(path))
            {
                ltlTable.Text = "<p style='text-align:center;'>لا توجد بيانات.</p>";
                return;
            }

            var rows = new List<(DateTime Dt, string Section, string Rating, string Comment, string Lang)>();
            foreach (var line in File.ReadAllLines(path))
            {
                var p = line.Split('|');
                if (p.Length < 5) continue;

                if (!DateTime.TryParseExact(p[0], "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out DateTime d))
                    continue;

                rows.Add((d, p[1], p[2], p[3], p[4]));
            }

            string day = txtDay.Text;
            string month = Request.Form["txtMonth"];

            if (!string.IsNullOrEmpty(day) && DateTime.TryParse(day, out DateTime dd))
                rows = rows.Where(r => r.Dt.Date == dd.Date).ToList();
            else if (!string.IsNullOrEmpty(month))
                rows = rows.Where(r => r.Dt.ToString("yyyy-MM") == month).ToList();

            bool ar = ((Session["lang"] as string) ?? "ar") == "ar";
            string[] headers = ar ? new[] { "التاريخ", "القسم", "التقييم", "الملاحظة", "اللغة" }
                                  : new[] { "Date", "Section", "Rating", "Comment", "Language" };

            var sb = new StringBuilder();
            sb.Append("<table class='tbl'><tr>");
            foreach (var h in headers) sb.Append($"<th>{h}</th>");
            sb.Append("</tr>");

            foreach (var r in rows)
            {
                string langDisplay = r.Lang == "en" ? "English" : "العربية";
                sb.Append($"<tr><td>{r.Dt:yyyy-MM-dd}</td><td>{r.Section}</td><td>{r.Rating}</td><td>{r.Comment}</td><td>{langDisplay}</td></tr>");
            }
            sb.Append("</table>");
            ltlTable.Text = sb.ToString();

            int total = rows.Count;
            int pos = rows.Count(r => IsPositive(r.Rating));
            int neg = rows.Count(r => IsNegative(r.Rating));
            int neu = total - pos - neg;
            int pct = total == 0 ? 0 : (int)Math.Round(100.0 * pos / total);

            var bySec = rows.GroupBy(r => r.Section).Select(g => new
            {
                Sec = g.Key,
                Pos = g.Count(x => IsPositive(x.Rating)),
                Neg = g.Count(x => IsNegative(x.Rating))
            }).ToList();

            string best = bySec.OrderByDescending(x => x.Pos).ThenBy(x => x.Neg).FirstOrDefault()?.Sec ?? "-";
            string worst = bySec.OrderByDescending(x => x.Neg).ThenBy(x => x.Pos).FirstOrDefault()?.Sec ?? "-";

            kpiSatis.InnerText = pct + "%";
            kpiBest.InnerText = best;
            kpiWorst.InnerText = worst;

            string js = $@"
                (function(){{
                    const ctx = document.getElementById('satisfaction').getContext('2d');
                    new Chart(ctx, {{
                        type: 'doughnut',
                        data: {{
                            labels: ['Positive','Neutral','Negative'],
                            datasets: [{{ data: [{pos},{neu},{neg}], backgroundColor:['#28a745','#ffb347','#e74c3c'] }}]
                        }},
                        options: {{ cutout:'60%', plugins:{{legend:{{display:false}}}} }}
                    }});

                    const ctx2 = document.getElementById('bar').getContext('2d');
                    new Chart(ctx2, {{
                        type: 'bar',
                        data: {{
                            labels: [{string.Join(",", bySec.Select(x => $"'{x.Sec.Replace("'", "\\'")}'"))}],
                            datasets: [{{ label:'Counts', data:[{string.Join(",", bySec.Select(x => x.Pos + x.Neg))}], backgroundColor:'#2c7dc9' }}]
                        }},
                        options: {{ responsive:true, scales:{{ y:{{ beginAtZero:true }} }} }}
                    }});
                }})();";
            ScriptManager.RegisterStartupScript(this, GetType(), "charts", js, true);
        }

        bool IsPositive(string r)
        {
            r = (r ?? "").ToLower();
            return r.Contains("ممتاز") || r.Contains("جيد") || r.Contains("excellent") || r.Contains("good");
        }

        bool IsNegative(string r)
        {
            r = (r ?? "").ToLower();
            return r.Contains("سيئ") || r.Contains("ضعيف") || r.Contains("bad") || r.Contains("poor");
        }
    }
}
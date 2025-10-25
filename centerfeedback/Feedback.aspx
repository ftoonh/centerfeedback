<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Feedback.aspx.cs" Inherits="centerfeedback.Feedback" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Feedback</title>
    <meta charset="utf-8" />
    <style>
        body {
            font-family: "Segoe UI", Tahoma, sans-serif;
            text-align: center;
            background: #f4f8fb;
            margin: 0;
            padding: 0;
        }
        .container {
            margin-top: 70px;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            padding: 30px;
            display: inline-block;
            width: 85%;
            max-width: 800px;
        }
        .section-btn {
            background-color: #2c7dc9;
            color: #fff;
            border: none;
            padding: 12px 25px;
            margin: 8px;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
            font-size: 17px;
        }
        .section-btn:hover { background-color: #1e5fa3; }
        .sub-sections {
            display: none;
            margin-top: 10px;
            animation: fadeIn .4s ease-in;
        }
        .sub-btn {
            background-color: #e9f2fb;
            color: #1e4b7a;
            border: 1px solid #c6d9ef;
            padding: 8px 20px;
            margin: 5px;
            border-radius: 6px;
            cursor: pointer;
            transition: 0.2s;
        }
        .sub-btn:hover { background-color: #d4e6f7; }
        .rating-btn {
            font-size: 35px;
            margin: 10px;
            cursor: pointer;
            transition: transform 0.2s;
        }
        .rating-btn:hover { transform: scale(1.2); }
        textarea {
            width: 90%;
            height: 90px;
            margin-top: 20px;
            border-radius: 8px;
            border: 1px solid #ccc;
            padding: 10px;
            font-size: 15px;
            resize: none;
        }
        .submit-btn {
            background-color: #28a745;
            color: #fff;
            border: none;
            padding: 12px 35px;
            margin-top: 20px;
            border-radius: 6px;
            cursor: pointer;
            transition: 0.3s;
            font-size: 17px;
        }
        .submit-btn:hover { background-color: #218838; }
        @keyframes fadeIn { from{opacity:0;transform:translateY(10px);} to{opacity:1;transform:none;} }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2 id="pageTitle" runat="server">اختر القسم الذي ترغب في تقييمه</h2>

            <!-- الأقسام الرئيسية -->
            <div>
                <button type="button" class="section-btn" onclick="showSub('admin')">إدارة المركز</button>
                <button type="button" class="section-btn" onclick="showSub('doctors')">الأطباء والعيادات</button>
                <button type="button" class="section-btn" onclick="showSub('maintenance')">الصيانة العامة</button>
            </div>

            <!-- الأقسام الفرعية -->
            <div id="sub-admin" class="sub-sections">
                <button type="button" class="sub-btn" onclick="pickSection('الإدارة العامة')">الإدارة العامة</button>
                <button type="button" class="sub-btn" onclick="pickSection('الاستقبال')">الاستقبال</button>
            </div>

            <div id="sub-doctors" class="sub-sections">
                <button type="button" class="sub-btn" onclick="pickSection('السكري')">السكري</button>
                <button type="button" class="sub-btn" onclick="pickSection('الغدد')">الغدد</button>
                <button type="button" class="sub-btn" onclick="pickSection('مضخات الأنسولين')">مضخات الأنسولين</button>
                <button type="button" class="sub-btn" onclick="pickSection('التثقيف الصحي')">التثقيف الصحي</button>
                <button type="button" class="sub-btn" onclick="pickSection('المختبر')">المختبر</button>
                <button type="button" class="sub-btn" onclick="pickSection('التغذية')">التغذية</button>
            </div>

            <div id="sub-maintenance" class="sub-sections">
                <button type="button" class="sub-btn" onclick="pickSection('نظافة المكان')">نظافة المكان</button>
                <button type="button" class="sub-btn" onclick="pickSection('دورات المياه')">دورات المياه</button>
                <button type="button" class="sub-btn" onclick="pickSection('الكهرباء')">الكهرباء</button>
            </div>

            <h3 id="rateTitle" runat="server">اختر التقييم</h3>

            <!-- التقييم -->
            <div>
                <span class="rating-btn" onclick="pickRating('😄 ممتاز')">😄</span>
                <span class="rating-btn" onclick="pickRating('😊 جيد')">😊</span>
                <span class="rating-btn" onclick="pickRating('😐 مقبول')">😐</span>
                <span class="rating-btn" onclick="pickRating('☹ ضعيف')">☹</span>
                <span class="rating-btn" onclick="pickRating('😡 سيئ')">😡</span>
            </div>

            <!-- التعليق -->
            <textarea id="txtComment" runat="server" name="txtComment" placeholder="اكتب ملاحظتك هنا..."></textarea><br />

            <!-- الحقول المخفية -->
            <input type="hidden" id="selectedSection" name="selectedSection" />
            <input type="hidden" id="selectedRating" name="selectedRating" />

            <br />
            <asp:Button ID="btnSubmit" runat="server" CssClass="submit-btn" Text="إرسال التقييم" OnClick="btnSubmit_Click" />
        </div>
    </form>

    <script>
        function showSub(section) {
            document.querySelectorAll('.sub-sections').forEach(div => div.style.display = 'none');
            document.getElementById('sub-' + section).style.display = 'block';
        }

        function pickSection(section) {
            document.getElementById("selectedSection").value = section;
        }

        function pickRating(rating) {
            document.getElementById("selectedRating").value = rating;
        }
    </script>
</body>
</html>
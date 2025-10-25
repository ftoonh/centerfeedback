using System;
using System.IO;
using System.Web.UI;

namespace centerfeedback
{
    public partial class Feedback : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string lang = Session["lang"] != null ? Session["lang"].ToString() : "ar";

                if (lang == "en")
                {
                    pageTitle.InnerText = "Select the section you want to rate";
                    rateTitle.InnerText = "Select Rating";
                    btnSubmit.Text = "Submit Feedback";
                    txtComment.Attributes["placeholder"] = "Write your comment here...";

                    // تغيير النصوص للأزرار الرئيسية والفرعية بالإنجليزية
                    ClientScript.RegisterStartupScript(this.GetType(), "SetLabelsEn", @"
                        document.querySelectorAll('.section-btn')[0].innerText = 'Center Management';
                        document.querySelectorAll('.section-btn')[1].innerText = 'Doctors & Clinics';
                        document.querySelectorAll('.section-btn')[2].innerText = 'General Maintenance';

                        document.getElementById('sub-admin').innerHTML = `
                            <button type='button' class='sub-btn' onclick=""pickSection('Administration')"">Administration</button>
                            <button type='button' class='sub-btn' onclick=""pickSection('Reception')"">Reception</button>`;

                        document.getElementById('sub-doctors').innerHTML = `
                            <button type='button' class='sub-btn' onclick=""pickSection('Diabetes')"">Diabetes</button>
                            <button type='button' class='sub-btn' onclick=""pickSection('Endocrine')"">Endocrine</button>
                            <button type='button' class='sub-btn' onclick=""pickSection('Insulin Pumps')"">Insulin Pumps</button>
                            <button type='button' class='sub-btn' onclick=""pickSection('Health Education')"">Health Education</button>
                            <button type='button' class='sub-btn' onclick=""pickSection('Laboratory')"">Laboratory</button>
                            <button type='button' class='sub-btn' onclick=""pickSection('Nutrition')"">Nutrition</button>`;

                        document.getElementById('sub-maintenance').innerHTML = `
                            <button type='button' class='sub-btn' onclick=""pickSection('Cleaning')"">Cleaning</button>
                            <button type='button' class='sub-btn' onclick=""pickSection('Restrooms')"">Restrooms</button>
                            <button type='button' class='sub-btn' onclick=""pickSection('Electricity')"">Electricity</button>`;
                    ", true);
                }
                else
                {
                    pageTitle.InnerText = "اختر القسم الذي ترغب في تقييمه";
                    rateTitle.InnerText = "اختر التقييم";
                    btnSubmit.Text = "إرسال التقييم";
                    txtComment.Attributes["placeholder"] = "اكتب ملاحظتك هنا...";
                }
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string section = Request.Form["selectedSection"];
            string rating = Request.Form["selectedRating"];
            string comment = txtComment.Value.Trim();
            string lang = (Session["lang"] as string) ?? "ar";

            if (string.IsNullOrEmpty(section) || string.IsNullOrEmpty(rating))
            {
                string msg = lang == "ar" ? "الرجاء اختيار القسم والتقييم." : "Please select a section and rating.";
                Response.Write($"<script>alert('{msg}');</script>");
                return;
            }

            string path = Server.MapPath("~/App_Data/feedbacks.txt");
            Directory.CreateDirectory(Path.GetDirectoryName(path));

            string line = $"{DateTime.Now:yyyy-MM-dd}|{section}|{rating}|{comment}|{lang}";
            File.AppendAllText(path, line + Environment.NewLine);

            Response.Redirect("Thanks.aspx");
        }
    }
}
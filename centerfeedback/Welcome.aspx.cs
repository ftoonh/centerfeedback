using System;

namespace centerfeedback
{
    public partial class Welcome : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var lang = (Session["lang"] as string) ?? "ar";
            if (!IsPostBack)
            {
                if (lang == "ar")
                {
                    hdr.InnerText = "مرحبًا بك";
                    msg.InnerText = "الرجاء اختيار اللغة للمتابعة.";
                    btnAr.Text = "العربية 🇸🇦";
                    btnEn.Text = "English 🇬🇧";
                }
                else
                {
                    hdr.InnerText = "Welcome";
                    msg.InnerText = "Please select your preferred language.";
                    btnAr.Text = "Arabic 🇸🇦";
                    btnEn.Text = "English 🇬🇧";
                }
            }
        }

        protected void btnAr_Click(object sender, EventArgs e)
        {
            Session["lang"] = "ar";
            Response.Redirect("~/Feedback.aspx");
        }

        protected void btnEn_Click(object sender, EventArgs e)
        {
            Session["lang"] = "en";
            Response.Redirect("~/Feedback.aspx");
        }
    }
}
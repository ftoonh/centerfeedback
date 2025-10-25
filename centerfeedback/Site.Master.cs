using System;

namespace centerfeedback
{
    public partial class SiteMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var lang = (Session["lang"] as string) ?? "ar";

            if (lang == "ar")
                btnLang.Text = "English";
            else
                btnLang.Text = "العربية";

            // زر تسجيل الخروج يطلع بس إذا المدير داخل
            btnLogout.Visible = Session["admin"] != null;
        }

        protected void btnLang_Click(object sender, EventArgs e)
        {
            var current = (Session["lang"] as string) ?? "ar";
            Session["lang"] = current == "ar" ? "en" : "ar";
            Response.Redirect(Request.RawUrl);
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session["admin"] = null;
            Response.Redirect("~/Login.aspx");
        }
    }
}
using System;

namespace centerfeedback
{
    public partial class Thanks : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var lang = (Session["lang"] as string) ?? "ar";
            if (lang == "ar")
            {
                ttl.InnerText = "شكرًا لك";
                sub.InnerText = "تم استلام تقييمك بنجاح.";
            }
            else
            {
                ttl.InnerText = "Thank you";
                sub.InnerText = "Your feedback has been submitted successfully.";
            }
        }
    }
}
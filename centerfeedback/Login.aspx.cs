using System;

namespace centerfeedback
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Admin"] != null) Response.Redirect("~/Manager.aspx");
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            var u = txtUser.Text.Trim();
            var p = txtPass.Text.Trim();

            if (u == "Admin" && p == "2942003")
            {
                Session["Admin"] = "ok";
                if (Session["lang"] == null) Session["lang"] = "ar";
                Response.Redirect("~/Manager.aspx");
            }
            else
            {
                lblMessage.Text = "❌ Invalid username or password / اسم المستخدم أو كلمة المرور غير صحيحة";
            }
        }
    }
}
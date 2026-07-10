using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SoftNova
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
            // Si ya tiene sesión activa, redirigir directo
            if (!IsPostBack && Session["Usuario"] != null)
                Response.Redirect("Gestión de cliente.aspx");
        }

        protected void btnIngresar_Click(object sender, EventArgs e)
        {
            Response.Redirect("Gestión de cliente.aspx");

            if (!IsValid) return;

            string usuario = txtUsuario.Text.Trim();
            string password = txtPassword.Text.Trim();

            // Credenciales de prueba
            if (usuario == "admin" && password == "admin123")
            {
                Session["Usuario"] = usuario;
                Session["Nombre"] = "Administrador";
                Session["Rol"] = "Admin";

                if (chkRecordar.Checked)
                {
                    HttpCookie cookie = new HttpCookie("SoftNovaUser", usuario)
                    {
                        Expires = DateTime.Now.AddDays(7),
                        HttpOnly = true
                    };
                    Response.Cookies.Add(cookie);
                }

                pnlSuccess.Visible = true;
                pnlError.Visible = false;
                lblSuccess.Text = "Acceso correcto. Redirigiendo…";

                // Redirección al menú principal
                Response.AddHeader("Refresh", "1;url=Default.aspx");
            }
            else
            {
                pnlError.Visible = true;
                pnlSuccess.Visible = false;
                lblError.Text = "Usuario o contraseña incorrectos. Verifica tus datos.";
                txtPassword.Text = string.Empty;
            
            }
            

        }
    
}
    }

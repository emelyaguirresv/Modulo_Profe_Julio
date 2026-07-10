using System;
using System.Linq;
using System.Web.UI.WebControls;

namespace SoftNova
{
    public partial class Encuestas : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarClientes();
                CargarProyectos();
                CargarEncuestas();
                LimpiarFormulario();
            }
        }

        private void CargarClientes()
        {
            using (var db = new SoftNovaEntities())
            {
                ddlCliente.DataSource = db.CLIENTES
                    .OrderBy(c => c.nombre)
                    .Select(c => new { c.id_cliente, c.nombre })
                    .ToList();
                ddlCliente.DataBind();
            }
        }

        private void CargarProyectos()
        {
            using (var db = new SoftNovaEntities())
            {
                ddlProyecto.DataSource = db.PROYECTOS
                    .OrderBy(p => p.nombre)
                    .Select(p => new { p.id_proyecto, p.nombre })
                    .ToList();
                ddlProyecto.DataBind();
            }
        }

        private void CargarEncuestas()
        {
            using (var db = new SoftNovaEntities())
            {
                gvEncuestas.DataSource = db.ENCUESTAS
                    .Include("CLIENTES")
                    .Include("PROYECTOS")
                    .OrderByDescending(en => en.fecha)
                    .ToList();
                gvEncuestas.DataBind();
            }
        }

        private void LimpiarFormulario()
        {
            hfIdEncuesta.Value = "0";
            txtTitulo.Text = string.Empty;
            ddlTipo.SelectedIndex = 0;
            txtFecha.Text = string.Empty;
            ddlCliente.SelectedIndex = 0;
            ddlProyecto.SelectedIndex = 0;
            btnGuardar.Text = "Guardar";
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            int idEncuesta = int.Parse(hfIdEncuesta.Value);

            DateTime fecha = DateTime.Now;
            if (DateTime.TryParse(txtFecha.Text, out DateTime fechaParseada))
                fecha = fechaParseada;

            int? idCliente = string.IsNullOrEmpty(ddlCliente.SelectedValue)
                ? (int?)null : int.Parse(ddlCliente.SelectedValue);

            int? idProyecto = string.IsNullOrEmpty(ddlProyecto.SelectedValue)
                ? (int?)null : int.Parse(ddlProyecto.SelectedValue);

            using (var db = new SoftNovaEntities())
            {
                if (idEncuesta == 0)
                {
                    // INSERT
                    var nueva = new ENCUESTAS
                    {
                        titulo = txtTitulo.Text.Trim(),
                        tipo = ddlTipo.SelectedValue,
                        fecha = fecha,
                        id_cliente = idCliente,
                        id_proyecto = idProyecto
                    };
                    db.ENCUESTAS.Add(nueva);
                    MostrarMensaje("Encuesta registrada correctamente.", false);
                }
                else
                {
                    // UPDATE
                    var existente = db.ENCUESTAS.FirstOrDefault(en => en.id_encuesta == idEncuesta);
                    if (existente != null)
                    {
                        existente.titulo = txtTitulo.Text.Trim();
                        existente.tipo = ddlTipo.SelectedValue;
                        existente.fecha = fecha;
                        existente.id_cliente = idCliente;
                        existente.id_proyecto = idProyecto;
                        MostrarMensaje("Encuesta actualizada correctamente.", false);
                    }
                }

                db.SaveChanges();
            }

            LimpiarFormulario();
            CargarEncuestas();
        }

        protected void btnCancelar_Click(object sender, EventArgs e)
        {
            LimpiarFormulario();
        }

        protected void gvEncuestas_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int idEncuesta = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditarEncuesta")
            {
                using (var db = new SoftNovaEntities())
                {
                    var enc = db.ENCUESTAS.FirstOrDefault(x => x.id_encuesta == idEncuesta);
                    if (enc != null)
                    {
                        hfIdEncuesta.Value = enc.id_encuesta.ToString();
                        txtTitulo.Text = enc.titulo;
                        ddlTipo.SelectedValue = enc.tipo;
                        txtFecha.Text = enc.fecha.ToString("yyyy-MM-dd");
                        ddlCliente.SelectedValue = enc.id_cliente.HasValue
                            ? enc.id_cliente.Value.ToString() : "";
                        ddlProyecto.SelectedValue = enc.id_proyecto.HasValue
                            ? enc.id_proyecto.Value.ToString() : "";
                        btnGuardar.Text = "Actualizar";
                    }
                }
            }
            else if (e.CommandName == "EliminarEncuesta")
            {
                using (var db = new SoftNovaEntities())
                {
                    var enc = db.ENCUESTAS.FirstOrDefault(x => x.id_encuesta == idEncuesta);
                    if (enc != null)
                    {
                        db.ENCUESTAS.Remove(enc);
                        db.SaveChanges();
                        MostrarMensaje("Encuesta eliminada correctamente.", false);
                    }
                }
                LimpiarFormulario();
                CargarEncuestas();
            }
        }

        private void MostrarMensaje(string texto, bool esError)
        {
            lblMensaje.Text = texto;
            lblMensaje.CssClass = esError ? "msg-err" : "msg-ok";
        }
    }
}

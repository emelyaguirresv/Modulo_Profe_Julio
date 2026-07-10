using System;
using System.Linq;
using System.Web.UI.WebControls;

namespace SoftNova
{
    public partial class CampanasMarketing : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarProyectos();
                CargarCampanas();
                LimpiarFormulario();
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

        private void CargarCampanas()
        {
            using (var db = new SoftNovaEntities())
            {
                gvCampanas.DataSource = db.CAMPANAS_MARKETING
                    .Include("PROYECTOS")
                    .OrderBy(c => c.nombre)
                    .ToList();
                gvCampanas.DataBind();
            }
        }

        private void LimpiarFormulario()
        {
            hfIdCampana.Value = "0";
            txtNombre.Text = string.Empty;
            txtPlataforma.Text = string.Empty;
            txtObjetivo.Text = string.Empty;
            txtPresupuesto.Text = string.Empty;
            txtAlcance.Text = string.Empty;
            txtInteracciones.Text = string.Empty;
            txtFechaInicio.Text = string.Empty;
            txtFechaFin.Text = string.Empty;
            ddlProyecto.SelectedIndex = 0;
            btnGuardar.Text = "Guardar";
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            int idCampana = int.Parse(hfIdCampana.Value);

            decimal? presupuesto = null;
            if (decimal.TryParse(txtPresupuesto.Text, out decimal presupuestoParseado))
                presupuesto = presupuestoParseado;

            int? alcance = null;
            if (int.TryParse(txtAlcance.Text, out int alcanceParseado))
                alcance = alcanceParseado;

            int? interacciones = null;
            if (int.TryParse(txtInteracciones.Text, out int interaccionesParseadas))
                interacciones = interaccionesParseadas;

            DateTime? fechaInicio = null;
            if (DateTime.TryParse(txtFechaInicio.Text, out DateTime fechaInicioParseada))
                fechaInicio = fechaInicioParseada;

            DateTime? fechaFin = null;
            if (DateTime.TryParse(txtFechaFin.Text, out DateTime fechaFinParseada))
                fechaFin = fechaFinParseada;

            using (var db = new SoftNovaEntities())
            {
                if (idCampana == 0)
                {
                    // INSERT
                    var nueva = new CAMPANAS_MARKETING
                    {
                        nombre = txtNombre.Text.Trim(),
                        plataforma = txtPlataforma.Text.Trim(),
                        objetivo = txtObjetivo.Text.Trim(),
                        presupuesto = presupuesto,
                        alcance = alcance,
                        interacciones = interacciones,
                        fecha_inicio = fechaInicio,
                        fecha_fin = fechaFin,
                        id_proyecto = int.Parse(ddlProyecto.SelectedValue)
                    };
                    db.CAMPANAS_MARKETING.Add(nueva);
                    MostrarMensaje("Campaña registrada correctamente.", false);
                }
                else
                {
                    // UPDATE
                    var existente = db.CAMPANAS_MARKETING.FirstOrDefault(c => c.id_campana == idCampana);
                    if (existente != null)
                    {
                        existente.nombre = txtNombre.Text.Trim();
                        existente.plataforma = txtPlataforma.Text.Trim();
                        existente.objetivo = txtObjetivo.Text.Trim();
                        existente.presupuesto = presupuesto;
                        existente.alcance = alcance;
                        existente.interacciones = interacciones;
                        existente.fecha_inicio = fechaInicio;
                        existente.fecha_fin = fechaFin;
                        existente.id_proyecto = int.Parse(ddlProyecto.SelectedValue);
                        MostrarMensaje("Campaña actualizada correctamente.", false);
                    }
                }

                db.SaveChanges();
            }

            LimpiarFormulario();
            CargarCampanas();
        }

        protected void btnCancelar_Click(object sender, EventArgs e)
        {
            LimpiarFormulario();
        }

        protected void gvCampanas_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int idCampana = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditarCampana")
            {
                using (var db = new SoftNovaEntities())
                {
                    var camp = db.CAMPANAS_MARKETING.FirstOrDefault(x => x.id_campana == idCampana);
                    if (camp != null)
                    {
                        hfIdCampana.Value = camp.id_campana.ToString();
                        txtNombre.Text = camp.nombre;
                        txtPlataforma.Text = camp.plataforma;
                        txtObjetivo.Text = camp.objetivo;
                        txtPresupuesto.Text = camp.presupuesto?.ToString();
                        txtAlcance.Text = camp.alcance?.ToString();
                        txtInteracciones.Text = camp.interacciones?.ToString();
                        txtFechaInicio.Text = camp.fecha_inicio.HasValue
                            ? camp.fecha_inicio.Value.ToString("yyyy-MM-dd") : string.Empty;
                        txtFechaFin.Text = camp.fecha_fin.HasValue
                            ? camp.fecha_fin.Value.ToString("yyyy-MM-dd") : string.Empty;
                        ddlProyecto.SelectedValue = camp.id_proyecto.ToString();
                        btnGuardar.Text = "Actualizar";
                    }
                }
            }
            else if (e.CommandName == "EliminarCampana")
            {
                using (var db = new SoftNovaEntities())
                {
                    var camp = db.CAMPANAS_MARKETING.FirstOrDefault(x => x.id_campana == idCampana);
                    if (camp != null)
                    {
                        db.CAMPANAS_MARKETING.Remove(camp);
                        db.SaveChanges();
                        MostrarMensaje("Campaña eliminada correctamente.", false);
                    }
                }
                LimpiarFormulario();
                CargarCampanas();
            }
        }

        private void MostrarMensaje(string texto, bool esError)
        {
            lblMensaje.Text = texto;
            lblMensaje.CssClass = esError ? "msg-err" : "msg-ok";
        }
    }
}

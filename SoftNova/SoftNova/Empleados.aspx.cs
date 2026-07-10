using System;
using System.Linq;
using System.Data.Entity; // Asegura soporte para .Include()
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SoftNova
{
    public partial class Empleados : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarProyectos();
                CargarEmpleados();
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

        private void CargarEmpleados()
        {
            using (var db = new SoftNovaEntities())
            {
                gvEmpleados.DataSource = db.EMPLEADOS
                    .Include("PROYECTOS")
                    .OrderBy(emp => emp.nombre)
                    .ToList();
                gvEmpleados.DataBind();
            }
        }

        private void LimpiarFormulario()
        {
            hfIdEmpleado.Value = "0";
            txtNombre.Text = string.Empty;
            txtPuesto.Text = string.Empty;
            txtEspecialidad.Text = string.Empty;
            txtCorreo.Text = string.Empty;
            txtFechaInicio.Text = string.Empty;
            ddlProyecto.SelectedIndex = 0;
            btnGuardar.Text = "Guardar";
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            int idEmpleado = int.Parse(hfIdEmpleado.Value);
            DateTime? fechaInicio = null;
            if (DateTime.TryParse(txtFechaInicio.Text, out DateTime fechaParseada))
                fechaInicio = fechaParseada;

            using (var db = new SoftNovaEntities())
            {
                bool correoExiste = db.EMPLEADOS
                    .Any(emp => emp.correo == txtCorreo.Text.Trim() && emp.id_empleado != idEmpleado);

                if (correoExiste)
                {
                    MostrarMensaje("Ya existe un empleado con ese correo.", true);
                    return;
                }

                if (idEmpleado == 0)
                {
                    var nuevo = new EMPLEADOS
                    {
                        nombre = txtNombre.Text.Trim(),
                        puesto = txtPuesto.Text.Trim(),
                        especialidad = txtEspecialidad.Text.Trim(),
                        correo = txtCorreo.Text.Trim(),
                        fecha_inicio = fechaInicio,
                        id_proyecto = int.Parse(ddlProyecto.SelectedValue)
                    };
                    db.EMPLEADOS.Add(nuevo);
                    MostrarMensaje("Empleado registrado correctamente.", false);
                }
                else
                {
                    var existente = db.EMPLEADOS.FirstOrDefault(emp => emp.id_empleado == idEmpleado);
                    if (existente != null)
                    {
                        existente.nombre = txtNombre.Text.Trim();
                        existente.puesto = txtPuesto.Text.Trim();
                        existente.especialidad = txtEspecialidad.Text.Trim();
                        existente.correo = txtCorreo.Text.Trim();
                        existinge.fecha_inicio = fechaInicio;
                        existente.id_proyecto = int.Parse(ddlProyecto.SelectedValue);
                        MostrarMensaje("Empleado actualizado correctamente.", false);
                    }
                }

                db.SaveChanges();
            }

            LimpiarFormulario();
            CargarEmpleados();
        }

        protected void btnCancelar_Click(object sender, EventArgs e)
        {
            LimpiarFormulario();
        }

        protected void gvEmpleados_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int idEmpleado = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditarEmpleado")
            {
                using (var db = new SoftNovaEntities())
                {
                    var emp = db.EMPLEADOS.FirstOrDefault(x => x.id_empleado == idEmpleado);
                    if (emp != null)
                    {
                        hfIdEmpleado.Value = emp.id_empleado.ToString();
                        txtNombre.Text = emp.nombre;
                        txtPuesto.Text = emp.puesto;
                        txtEspecialidad.Text = emp.especialidad;
                        txtCorreo.Text = emp.correo;
                        txtFechaInicio.Text = emp.fecha_inicio.HasValue
                            ? emp.fecha_inicio.Value.ToString("yyyy-MM-dd") : string.Empty;
                        ddlProyecto.SelectedValue = emp.id_proyecto.ToString();
                        btnGuardar.Text = "Actualizar";
                    }
                }
            }
            else if (e.CommandName == "EliminarEmpleado")
            {
                using (var db = new SoftNovaEntities())
                {
                    var emp = db.EMPLEADOS.FirstOrDefault(x => x.id_empleado == idEmpleado);
                    if (emp != null)
                    {
                        db.EMPLEADOS.Remove(emp);
                        db.SaveChanges();
                        MostrarMensaje("Empleado eliminado correctamente.", false);
                    }
                }
                LimpiarFormulario();
                CargarEmpleados();
            }
        }

        private void MostrarMensaje(string texto, bool esError)
        {
            lblMensaje.Text = texto;
            lblMensaje.CssClass = esError ? "msg-err" : "msg-ok";
        }
    }
}
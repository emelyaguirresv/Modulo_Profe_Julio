using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SoftNova
{
    public partial class Gestión_de_cliente : System.Web.UI.Page
    {
        static DataTable dt = new DataTable();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (dt.Columns.Count == 0)
                {
                    dt.Columns.Add("Nombre");
                    dt.Columns.Add("Empresa");
                    dt.Columns.Add("Correo");
                    dt.Columns.Add("Telefono");
                    dt.Columns.Add("Direccion");
                }

                CargarDatos();
            }
        }
        private void CargarDatos()
        {
            string connStr = ConfigurationManager.ConnectionStrings["SoftNova"].ConnectionString;
            string sql = "SELECT id_cliente, nombre, empresa, correo, telefono, direccion, fecha_registro FROM Clientes";

            using (SqlConnection cn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand(sql,cn);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();

                da.Fill(dt); // Llena el DataTable con los datos reales y actualizados de SQL

                GridView1.DataSource = dt; // Le asigna los datos nuevos al GridView
                GridView1.DataBind();      // Refresca la tabla visualmente
            }

            GridView1.Visible = true;
            if (GridView1.HeaderRow != null)
            {
                GridView1.HeaderRow.TableSection = TableRowSection.TableHeader;
            }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            // 1. Recuperar la cadena de conexión del Web.config
            string connStr = ConfigurationManager.ConnectionStrings["SoftNova"].ConnectionString;

            string sql = "INSERT INTO Clientes (nombre, empresa, correo, telefono, direccion, fecha_registro) " +
                         "VALUES (@nombre, @empresa, @correo, @telefono, @direccion, GETDATE())";

            // OJO: Pasamos 'connStr' dentro de los paréntesis de SqlConnection
            using (SqlConnection cn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand(sql, cn);

                cmd.Parameters.AddWithValue("@nombre", txtNombre.Text);
                cmd.Parameters.AddWithValue("@empresa", txtEmpresa.Text);
                cmd.Parameters.AddWithValue("@correo", txtCorreo.Text);
                cmd.Parameters.AddWithValue("@telefono", txtTelefono.Text);
                cmd.Parameters.AddWithValue("@direccion", txtDireccion.Text);

                // ¡ESTO ES LO QUE FALTA EN TU CÓDIGO! 
                cn.Open();              // Abre la conexión con SQL
                cmd.ExecuteNonQuery();  // Ejecuta el INSERT en la base de datos
            }

            // Volvemos a consultar la BD para traer el nuevo cliente y limpiamos las cajas de texto
            CargarDatos();
            Limpiar();
        }

        protected void btnCancelar_Click(object sender, EventArgs e)
        {
            Limpiar();
        }
        private void Limpiar()
        {
            txtNombre.Text = "";
            txtEmpresa.Text = "";
            txtCorreo.Text = "";
            txtTelefono.Text = "";
            txtDireccion.Text = "";
        }
    }
}
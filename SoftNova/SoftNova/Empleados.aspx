<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Empleados.aspx.cs" Inherits="SoftNova.Empleados" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Gestión de Empleados</title>
    <style>
        body { font-family: Segoe UI, Arial, sans-serif; margin: 30px; background: #f4f6f8; }
        h2 { color: #2c3e50; }
        .form-panel { background: #fff; padding: 20px; border-radius: 8px; box-shadow: 0 1px 4px rgba(0,0,0,.1); max-width: 600px; margin-bottom: 25px; }
        .form-row { margin-bottom: 12px; }
        .form-row label { display: block; font-weight: 600; margin-bottom: 4px; color: #34495e; }
        .form-row input[type=text], .form-row input[type=email], .form-row select {
            width: 100%; padding: 8px; box-sizing: border-box; border: 1px solid #ccd1d9; border-radius: 4px;
        }
        .btn { padding: 8px 18px; border: none; border-radius: 4px; cursor: pointer; font-weight: 600; margin-right: 8px; }
        .btn-save { background: #2ecc71; color: #fff; }
        .btn-cancel { background: #95a5a6; color: #fff; }
        .btn-edit { background: #3498db; color: #fff; padding: 4px 10px; }
        .btn-delete { background: #e74c3c; color: #fff; padding: 4px 10px; }
        table.gv { width: 100%; border-collapse: collapse; background: #fff; }
        table.gv th { background: #2c3e50; color: #fff; padding: 10px; text-align: left; }
        table.gv td { padding: 10px; border-bottom: 1px solid #eee; }
        .msg-ok { color: #27ae60; font-weight: 600; }
        .msg-err { color: #e74c3c; font-weight: 600; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="sidebar">
    <ul>
        <li>Clientes</li>
        <li>Proyectos</li>
        <li>Empleados</li>
        <li>Campañas</li>
        <li>Encuestas</li>
    </ul>
</div>
        <h2>Gestión de Empleados</h2>

        <asp:Label ID="lblMensaje" runat="server" CssClass="msg-ok" EnableViewState="false"></asp:Label>

        <div class="form-panel">
            <asp:HiddenField ID="hfIdEmpleado" runat="server" Value="0" />

            <div class="form-row">
                <label for="txtNombre">Nombre</label>
                <asp:TextBox ID="txtNombre" runat="server" MaxLength="50" required="required"></asp:TextBox>
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtNombre"
                    ErrorMessage="El nombre es obligatorio" ForeColor="Red" Display="Dynamic" />
            </div>

            <div class="form-row">
                <label for="txtPuesto">Puesto</label>
                <asp:TextBox ID="txtPuesto" runat="server" MaxLength="80" required="required"></asp:TextBox>
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPuesto"
                    ErrorMessage="El puesto es obligatorio" ForeColor="Red" Display="Dynamic" />
            </div>

            <div class="form-row">
                <label for="txtEspecialidad">Especialidad</label>
                <asp:TextBox ID="txtEspecialidad" runat="server" MaxLength="80"></asp:TextBox>
            </div>

            <div class="form-row">
                <label for="txtCorreo">Correo</label>
                <asp:TextBox ID="txtCorreo" runat="server" MaxLength="50" TextMode="Email" required="required"></asp:TextBox>
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtCorreo"
                    ErrorMessage="El correo es obligatorio" ForeColor="Red" Display="Dynamic" />
                <asp:RegularExpressionValidator runat="server" ControlToValidate="txtCorreo"
                    ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                    ErrorMessage="Correo no válido" ForeColor="Red" Display="Dynamic" />
            </div>

            <div class="form-row">
                <label for="txtFechaInicio">Fecha de inicio</label>
                <asp:TextBox ID="txtFechaInicio" runat="server" TextMode="Date"></asp:TextBox>
            </div>

            <div class="form-row">
                <label for="ddlProyecto">Proyecto asignado</label>
                <asp:DropDownList ID="ddlProyecto" runat="server"
                    DataTextField="nombre" DataValueField="id_proyecto"
                    AppendDataBoundItems="true">
                    <asp:ListItem Text="-- Seleccione un proyecto --" Value="" />
                </asp:DropDownList>
                <asp:RequiredFieldValidator runat="server" ControlToValidate="ddlProyecto"
                    InitialValue="" ErrorMessage="Debe seleccionar un proyecto" ForeColor="Red" Display="Dynamic" />
            </div>

            <asp:Button ID="btnGuardar" runat="server" Text="Guardar" CssClass="btn btn-save" OnClick="btnGuardar_Click" />
            <asp:Button ID="btnCancelar" runat="server" Text="Cancelar" CssClass="btn btn-cancel" CausesValidation="false" OnClick="btnCancelar_Click" />
        </div>

        <asp:GridView ID="gvEmpleados" runat="server" CssClass="gv" AutoGenerateColumns="false"
            DataKeyNames="id_empleado" OnRowCommand="gvEmpleados_RowCommand" EmptyDataText="No hay empleados registrados.">
            <Columns>
                <asp:BoundField DataField="id_empleado" HeaderText="ID" />
                <asp:BoundField DataField="nombre" HeaderText="Nombre" />
                <asp:BoundField DataField="puesto" HeaderText="Puesto" />
                <asp:BoundField DataField="especialidad" HeaderText="Especialidad" />
                <asp:BoundField DataField="correo" HeaderText="Correo" />
                <asp:BoundField DataField="fecha_inicio" HeaderText="Fecha Inicio" DataFormatString="{0:dd/MM/yyyy}" />
                <asp:TemplateField HeaderText="Proyecto">
                    <ItemTemplate><%# Eval("PROYECTOS.nombre") %></ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Acciones">
                    <ItemTemplate>
                        <asp:Button runat="server" Text="Editar" CssClass="btn btn-edit"
                            CommandName="EditarEmpleado" CommandArgument='<%# Eval("id_empleado") %>' CausesValidation="false" />
                        <asp:Button runat="server" Text="Eliminar" CssClass="btn btn-delete"
                            CommandName="EliminarEmpleado" CommandArgument='<%# Eval("id_empleado") %>' CausesValidation="false"
                            OnClientClick="return confirm('¿Eliminar este empleado?');" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </form>
</body>
</html>


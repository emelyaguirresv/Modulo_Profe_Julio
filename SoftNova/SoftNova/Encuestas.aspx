<%@ Page Title="Encuestas" Language="C#" AutoEventWireup="true" CodeBehind="Encuestas.aspx.cs" Inherits="SoftNova.Encuestas" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Gestión de Encuestas</title>
    <style>
        body { font-family: Segoe UI, Arial, sans-serif; margin: 30px; background: #f4f6f8; }
        h2 { color: #2c3e50; }
        .form-panel { background: #fff; padding: 20px; border-radius: 8px; box-shadow: 0 1px 4px rgba(0,0,0,.1); max-width: 600px; margin-bottom: 25px; }
        .form-row { margin-bottom: 12px; }
        .form-row label { display: block; font-weight: 600; margin-bottom: 4px; color: #34495e; }
        .form-row input[type=text], .form-row select {
            width: 100%; padding: 8px; box-sizing: border-box; border: 1px solid #ccd1d9; border-radius: 4px;
        }
        .hint { font-size: 12px; color: #7f8c8d; margin-top: 3px; }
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
        <h2>Gestión de Encuestas</h2>

        <asp:Label ID="lblMensaje" runat="server" CssClass="msg-ok" EnableViewState="false"></asp:Label>

        <div class="form-panel">
            <asp:HiddenField ID="hfIdEncuesta" runat="server" Value="0" />

            <div class="form-row">
                <label for="txtTitulo">Título</label>
                <asp:TextBox ID="txtTitulo" runat="server" MaxLength="150" required="required"></asp:TextBox>
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtTitulo"
                    ErrorMessage="El título es obligatorio" ForeColor="Red" Display="Dynamic" />
            </div>

            <div class="form-row">
                <label for="ddlTipo">Tipo</label>
                <asp:DropDownList ID="ddlTipo" runat="server">
                    <asp:ListItem Text="-- Seleccione un tipo --" Value="" />
                    <asp:ListItem Text="Satisfacción" Value="Satisfaccion" />
                    <asp:ListItem Text="Capacitación" Value="Capacitacion" />
                    <asp:ListItem Text="Uso" Value="Uso" />
                    <asp:ListItem Text="Preferencia" Value="Preferencia" />
                </asp:DropDownList>
                <asp:RequiredFieldValidator runat="server" ControlToValidate="ddlTipo"
                    InitialValue="" ErrorMessage="Debe seleccionar un tipo" ForeColor="Red" Display="Dynamic" />
            </div>

            <div class="form-row">
                <label for="txtFecha">Fecha</label>
                <asp:TextBox ID="txtFecha" runat="server" TextMode="Date"></asp:TextBox>
                <div class="hint">Si se deja en blanco, se registrará con la fecha actual.</div>
            </div>

            <div class="form-row">
                <label for="ddlCliente">Cliente (opcional)</label>
                <asp:DropDownList ID="ddlCliente" runat="server"
                    DataTextField="nombre" DataValueField="id_cliente"
                    AppendDataBoundItems="true">
                    <asp:ListItem Text="-- Ninguno --" Value="" />
                </asp:DropDownList>
            </div>

            <div class="form-row">
                <label for="ddlProyecto">Proyecto (opcional)</label>
                <asp:DropDownList ID="ddlProyecto" runat="server"
                    DataTextField="nombre" DataValueField="id_proyecto"
                    AppendDataBoundItems="true">
                    <asp:ListItem Text="-- Ninguno --" Value="" />
                </asp:DropDownList>
            </div>

            <asp:Button ID="btnGuardar" runat="server" Text="Guardar" CssClass="btn btn-save" OnClick="btnGuardar_Click" />
            <asp:Button ID="btnCancelar" runat="server" Text="Cancelar" CssClass="btn btn-cancel" CausesValidation="false" OnClick="btnCancelar_Click" />
        </div>

        <asp:GridView ID="gvEncuestas" runat="server" CssClass="gv" AutoGenerateColumns="false"
            DataKeyNames="id_encuesta" OnRowCommand="gvEncuestas_RowCommand" EmptyDataText="No hay encuestas registradas.">
            <Columns>
                <asp:BoundField DataField="id_encuesta" HeaderText="ID" />
                <asp:BoundField DataField="titulo" HeaderText="Título" />
                <asp:BoundField DataField="tipo" HeaderText="Tipo" />
                <asp:BoundField DataField="fecha" HeaderText="Fecha" DataFormatString="{0:dd/MM/yyyy}" />
                <asp:TemplateField HeaderText="Cliente">
                    <ItemTemplate><%# Eval("CLIENTES.nombre") %></ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Proyecto">
                    <ItemTemplate><%# Eval("PROYECTOS.nombre") %></ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Acciones">
                    <ItemTemplate>
                        <asp:Button runat="server" Text="Editar" CssClass="btn btn-edit"
                            CommandName="EditarEncuesta" CommandArgument='<%# Eval("id_encuesta") %>' CausesValidation="false" />
                        <asp:Button runat="server" Text="Eliminar" CssClass="btn btn-delete"
                            CommandName="EliminarEncuesta" CommandArgument='<%# Eval("id_encuesta") %>' CausesValidation="false"
                            OnClientClick="return confirm('¿Eliminar esta encuesta?');" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </form>
</body>
</html>

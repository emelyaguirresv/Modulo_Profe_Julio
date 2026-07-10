<%@ Page Title="Campañas de Marketing" Language="C#" AutoEventWireup="true" CodeBehind="CampanasMarketing.aspx.cs" Inherits="SoftNova.CampanasMarketing" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Gestión de Campañas de Marketing</title>
    <style>
        body { font-family: Segoe UI, Arial, sans-serif; margin: 30px; background: #f4f6f8; }
        h2 { color: #2c3e50; }
        .form-panel { background: #fff; padding: 20px; border-radius: 8px; box-shadow: 0 1px 4px rgba(0,0,0,.1); max-width: 650px; margin-bottom: 25px; }
        .form-row { margin-bottom: 12px; }
        .form-row label { display: block; font-weight: 600; margin-bottom: 4px; color: #34495e; }
        .form-row input[type=text], .form-row input[type=number], .form-row select, .form-row textarea {
            width: 100%; padding: 8px; box-sizing: border-box; border: 1px solid #ccd1d9; border-radius: 4px;
        }
        .two-col { display: flex; gap: 12px; }
        .two-col .form-row { flex: 1; }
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
        <h2>Gestión de Campañas de Marketing</h2>

        <asp:Label ID="lblMensaje" runat="server" CssClass="msg-ok" EnableViewState="false"></asp:Label>

        <div class="form-panel">
            <asp:HiddenField ID="hfIdCampana" runat="server" Value="0" />

            <div class="form-row">
                <label for="txtNombre">Nombre de la campaña</label>
                <asp:TextBox ID="txtNombre" runat="server" MaxLength="150" required="required"></asp:TextBox>
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtNombre"
                    ErrorMessage="El nombre es obligatorio" ForeColor="Red" Display="Dynamic" />
            </div>

            <div class="two-col">
                <div class="form-row">
                    <label for="txtPlataforma">Plataforma</label>
                    <asp:TextBox ID="txtPlataforma" runat="server" MaxLength="80" placeholder="Facebook, Google Ads, Instagram..."></asp:TextBox>
                </div>
                <div class="form-row">
                    <label for="txtPresupuesto">Presupuesto</label>
                    <asp:TextBox ID="txtPresupuesto" runat="server" TextMode="Number" step="0.01"></asp:TextBox>
                    <asp:CompareValidator runat="server" ControlToValidate="txtPresupuesto"
                        Operator="DataTypeCheck" Type="Currency" ErrorMessage="Presupuesto no válido"
                        ForeColor="Red" Display="Dynamic" />
                </div>
            </div>

            <div class="form-row">
                <label for="txtObjetivo">Objetivo</label>
                <asp:TextBox ID="txtObjetivo" runat="server" MaxLength="200" TextMode="MultiLine" Rows="2"></asp:TextBox>
            </div>

            <div class="two-col">
                <div class="form-row">
                    <label for="txtAlcance">Alcance (personas)</label>
                    <asp:TextBox ID="txtAlcance" runat="server" TextMode="Number"></asp:TextBox>
                </div>
                <div class="form-row">
                    <label for="txtInteracciones">Interacciones</label>
                    <asp:TextBox ID="txtInteracciones" runat="server" TextMode="Number"></asp:TextBox>
                </div>
            </div>

            <div class="two-col">
                <div class="form-row">
                    <label for="txtFechaInicio">Fecha de inicio</label>
                    <asp:TextBox ID="txtFechaInicio" runat="server" TextMode="Date"></asp:TextBox>
                </div>
                <div class="form-row">
                    <label for="txtFechaFin">Fecha de fin</label>
                    <asp:TextBox ID="txtFechaFin" runat="server" TextMode="Date"></asp:TextBox>
                    <asp:CompareValidator runat="server" ControlToValidate="txtFechaFin" ControlToCompare="txtFechaInicio"
                        Operator="GreaterThanEqual" Type="Date" ErrorMessage="La fecha de fin debe ser posterior a la de inicio"
                        ForeColor="Red" Display="Dynamic" />
                </div>
            </div>

            <div class="form-row">
                <label for="ddlProyecto">Proyecto relacionado</label>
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

        <asp:GridView ID="gvCampanas" runat="server" CssClass="gv" AutoGenerateColumns="false"
            DataKeyNames="id_campana" OnRowCommand="gvCampanas_RowCommand" EmptyDataText="No hay campañas registradas.">
            <Columns>
                <asp:BoundField DataField="id_campana" HeaderText="ID" />
                <asp:BoundField DataField="nombre" HeaderText="Nombre" />
                <asp:BoundField DataField="plataforma" HeaderText="Plataforma" />
                <asp:BoundField DataField="presupuesto" HeaderText="Presupuesto" DataFormatString="{0:C}" />
                <asp:BoundField DataField="alcance" HeaderText="Alcance" />
                <asp:BoundField DataField="interacciones" HeaderText="Interacciones" />
                <asp:BoundField DataField="fecha_inicio" HeaderText="Inicio" DataFormatString="{0:dd/MM/yyyy}" />
                <asp:BoundField DataField="fecha_fin" HeaderText="Fin" DataFormatString="{0:dd/MM/yyyy}" />
                <asp:TemplateField HeaderText="Proyecto">
                    <ItemTemplate><%# Eval("PROYECTOS.nombre") %></ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Acciones">
                    <ItemTemplate>
                        <asp:Button runat="server" Text="Editar" CssClass="btn btn-edit"
                            CommandName="EditarCampana" CommandArgument='<%# Eval("id_campana") %>' CausesValidation="false" />
                        <asp:Button runat="server" Text="Eliminar" CssClass="btn btn-delete"
                            CommandName="EliminarCampana" CommandArgument='<%# Eval("id_campana") %>' CausesValidation="false"
                            OnClientClick="return confirm('¿Eliminar esta campaña?');" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </form>
</body>
</html>

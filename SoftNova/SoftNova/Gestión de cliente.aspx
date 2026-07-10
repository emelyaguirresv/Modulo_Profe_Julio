<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Gestión de cliente.aspx.cs" Inherits="SoftNova.Gestión_de_cliente" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>SoftNova - Gestión de Clientes</title>

    <style>
        body {
            margin: 0;
            font-family: Segoe UI;
            background: #111;
            color: white;
        }

        .header {
            background: #1565c0;
            height: 70px;
            display: flex;
            align-items: center;
            padding: 0 20px;
        }

        .header h2 {
            margin: 0;
        }

        .container {
            display: flex;
            height: calc(100vh - 70px);
        }

        .sidebar {
            width: 220px;
            background: #1d1d1d;
            padding-top: 20px;
        }

        .sidebar ul {
            list-style: none;
            padding: 0;
        }

        .sidebar li {
            padding: 15px 25px;
            cursor: pointer;
        }

        .sidebar li:hover {
            background: #2b2b2b;
        }

        .content {
            flex: 1;
            padding: 20px;
        }

        .card {
            background: #252525;
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 20px;
        }

        .row {
            display: flex;
            gap: 15px;
            margin-bottom: 15px;
        }

        .col {
            flex: 1;
        }

        .form-control {
            width: 100%;
            padding: 10px;
            border-radius: 8px;
            border: 1px solid #444;
            background: #333;
            color: white;
        }

        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            margin-right: 10px;
        }

        .btn-primary {
            background: #1565c0;
            color: white;
        }

        .btn-danger {
            background: #d32f2f;
            color: white;
        }

        .grid {
            width: 100%;
            margin-top: 15px;
        }

        .grid th {
            background: #1565c0;
            color: white;
            padding: 10px;
        }

        .grid td {
            background: #2b2b2b;
            padding: 10px;
        }

        h2, h3 {
            margin-top: 0;
        }
    </style>

</head>
<body>

<form id="form1" runat="server">

<div class="header">
    <h2>SoftNova - Sistema de Gestión</h2>
</div>

<div class="container">

    <div class="sidebar">
        <ul>
            <li>Clientes</li>
            <li>Proyectos</li>
            <li>Empleados</li>
            <li>Campañas</li>
            <li>Encuestas</li>
        </ul>
    </div>

    <div class="content">

        <h2>Gestión de Clientes</h2>

        <div class="card">

            <h3>Nuevo Cliente</h3>

            <div class="row">
                <div class="col">
                    <asp:TextBox ID="txtNombre" runat="server"
                        CssClass="form-control"
                        placeholder="Nombre Completo"></asp:TextBox>
                </div>

                <div class="col">
                    <asp:TextBox ID="txtEmpresa" runat="server"
                        CssClass="form-control"
                        placeholder="Empresa"></asp:TextBox>
                </div>
            </div>

            <div class="row">
                <div class="col">
                    <asp:TextBox ID="txtCorreo" runat="server"
                        CssClass="form-control"
                        placeholder="Correo"></asp:TextBox>
                </div>

                <div class="col">
                    <asp:TextBox ID="txtTelefono" runat="server"
                        CssClass="form-control"
                        placeholder="Teléfono"></asp:TextBox>
                </div>
            </div>

            <div class="row">
                <div class="col">
                    <asp:TextBox ID="txtDireccion" runat="server"
                        CssClass="form-control"
                        placeholder="Dirección"></asp:TextBox>
                </div>
            </div>

            <asp:Button ID="btnGuardar"
                runat="server"
                Text="Guardar"
                CssClass="btn btn-primary"
                OnClick="btnGuardar_Click" />

            <asp:Button ID="btnCancelar"
                runat="server"
                Text="Cancelar"
                CssClass="btn btn-danger"
                OnClick="btnCancelar_Click" />

        </div>

        <div class="card">

            <h3>Listado de Clientes 
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="id_cliente" DataSourceID="SqlDataSource1">
                    <Columns>
                        <asp:BoundField DataField="id_cliente" HeaderText="id_cliente" InsertVisible="False" ReadOnly="True" SortExpression="id_cliente" />
                        <asp:BoundField DataField="nombre" HeaderText="nombre" SortExpression="nombre" />
                        <asp:BoundField DataField="empresa" HeaderText="empresa" SortExpression="empresa" />
                        <asp:BoundField DataField="correo" HeaderText="correo" SortExpression="correo" />
                        <asp:BoundField DataField="telefono" HeaderText="telefono" SortExpression="telefono" />
                        <asp:BoundField DataField="direccion" HeaderText="direccion" SortExpression="direccion" />
                        <asp:BoundField DataField="fecha_registro" HeaderText="fecha_registro" SortExpression="fecha_registro" />
                    </Columns>
                </asp:GridView>
            </h3>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConflictDetection="CompareAllValues" ConnectionString="<%$ ConnectionStrings:SoftNovaConnectionString %>" DeleteCommand="DELETE FROM [CLIENTES] WHERE [id_cliente] = @original_id_cliente AND [nombre] = @original_nombre AND (([empresa] = @original_empresa) OR ([empresa] IS NULL AND @original_empresa IS NULL)) AND [correo] = @original_correo AND (([telefono] = @original_telefono) OR ([telefono] IS NULL AND @original_telefono IS NULL)) AND (([direccion] = @original_direccion) OR ([direccion] IS NULL AND @original_direccion IS NULL)) AND (([fecha_registro] = @original_fecha_registro) OR ([fecha_registro] IS NULL AND @original_fecha_registro IS NULL))" InsertCommand="INSERT INTO [CLIENTES] ([nombre], [empresa], [correo], [telefono], [direccion], [fecha_registro]) VALUES (@nombre, @empresa, @correo, @telefono, @direccion, @fecha_registro)" OldValuesParameterFormatString="original_{0}" SelectCommand="SELECT * FROM [CLIENTES]" UpdateCommand="UPDATE [CLIENTES] SET [nombre] = @nombre, [empresa] = @empresa, [correo] = @correo, [telefono] = @telefono, [direccion] = @direccion, [fecha_registro] = @fecha_registro WHERE [id_cliente] = @original_id_cliente AND [nombre] = @original_nombre AND (([empresa] = @original_empresa) OR ([empresa] IS NULL AND @original_empresa IS NULL)) AND [correo] = @original_correo AND (([telefono] = @original_telefono) OR ([telefono] IS NULL AND @original_telefono IS NULL)) AND (([direccion] = @original_direccion) OR ([direccion] IS NULL AND @original_direccion IS NULL)) AND (([fecha_registro] = @original_fecha_registro) OR ([fecha_registro] IS NULL AND @original_fecha_registro IS NULL))">
                    <DeleteParameters>
                        <asp:Parameter Name="original_id_cliente" Type="Int32" />
                        <asp:Parameter Name="original_nombre" Type="String" />
                        <asp:Parameter Name="original_empresa" Type="String" />
                        <asp:Parameter Name="original_correo" Type="String" />
                        <asp:Parameter Name="original_telefono" Type="String" />
                        <asp:Parameter Name="original_direccion" Type="String" />
                        <asp:Parameter DbType="Date" Name="original_fecha_registro" />
                    </DeleteParameters>
                    <InsertParameters>
                        <asp:Parameter Name="nombre" Type="String" />
                        <asp:Parameter Name="empresa" Type="String" />
                        <asp:Parameter Name="correo" Type="String" />
                        <asp:Parameter Name="telefono" Type="String" />
                        <asp:Parameter Name="direccion" Type="String" />
                        <asp:Parameter DbType="Date" Name="fecha_registro" />
                    </InsertParameters>
                    <UpdateParameters>
                        <asp:Parameter Name="nombre" Type="String" />
                        <asp:Parameter Name="empresa" Type="String" />
                        <asp:Parameter Name="correo" Type="String" />
                        <asp:Parameter Name="telefono" Type="String" />
                        <asp:Parameter Name="direccion" Type="String" />
                        <asp:Parameter DbType="Date" Name="fecha_registro" />
                        <asp:Parameter Name="original_id_cliente" Type="Int32" />
                        <asp:Parameter Name="original_nombre" Type="String" />
                        <asp:Parameter Name="original_empresa" Type="String" />
                        <asp:Parameter Name="original_correo" Type="String" />
                        <asp:Parameter Name="original_telefono" Type="String" />
                        <asp:Parameter Name="original_direccion" Type="String" />
                        <asp:Parameter DbType="Date" Name="original_fecha_registro" />
                    </UpdateParameters>
                </asp:SqlDataSource>
            

        </div>

    </div>

</div>

</form>

</body>  
</html>

<%@ Page Language="C#" %>
<!DOCTYPE html>
<html>
<head>
    <title>Sistema de Soporte Técnico</title>
    <link href="css/estilos.css" rel="stylesheet" />
</head>
<body>

<form runat="server">

  
    <div class="login-container">
        <h2>Iniciar Sesión</h2>

        <asp:TextBox ID="txtUsuario" runat="server" placeholder="Usuario" />
        <asp:TextBox ID="txtClave" runat="server" TextMode="Password" placeholder="Contraseña" />

        <asp:Button ID="btnLogin" runat="server" Text="Ingresar" />
        <asp:Label ID="lblMensaje" runat="server" />
        <asp:Literal runat="server" Text="<link rel='stylesheet' type='text/css' href='estilos.css' />" />

    </div>

    <hr />

  
    <div class="menu">
        <a href="#">Usuarios</a>
        <a href="#">Técnicos</a>
        <a href="#">Equipos</a>
        <a href="#">Cerrar sesión</a>
    </div>

  
    <div class="contenedor">

        <h1>Mantenimiento de Usuarios</h1>

        <div class="formulario">
            <asp:TextBox ID="txtUsuarioCrud" runat="server" placeholder="Usuario" />
            <asp:TextBox ID="txtClaveCrud" runat="server" placeholder="Clave" />
            <asp:Button ID="btnGuardarUsuario" runat="server" Text="Guardar Usuario" />
        </div>
       

    <Columns>
        <asp:BoundField DataField="IdUsuario" HeaderText="ID" ReadOnly="true" />
        <asp:BoundField DataField="Usuario" HeaderText="Usuario" />
        <asp:BoundField DataField="Clave" HeaderText="Clave" />

        <asp:CommandField ShowEditButton="true" ShowDeleteButton="true" />
    </Columns>
</asp:GridView>


        <table>
            <tr>
                <th>ID</th>
                <th>Usuario</th>
                <th>Clave</th>
                <th>Acciones</th>
            </tr>
            <tr>
                <td>1</td>
                <td>admin</td>
                <td>123</td>
                <td>Editar | Eliminar</td>
            </tr>
        </table>

        <br /><br />

     
        <h1>Mantenimiento de Técnicos</h1>

        <div class="formulario">
            <asp:TextBox ID="txtNombreTecnico" runat="server" placeholder="Nombre del técnico" />
            <asp:TextBox ID="txtEspecialidad" runat="server" placeholder="Especialidad" />
            <asp:Button ID="btnGuardarTecnico" runat="server" Text="Guardar Técnico" />
        </div>

        <table>
            <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Especialidad</th>
                <th>Acciones</th>
            </tr>
        </table>

        <br /><br />

       
        <h1>Mantenimiento de Equipos</h1>

        <div class="formulario">
            <asp:TextBox ID="txtEquipo" runat="server" placeholder="Nombre del equipo" />
            <asp:TextBox ID="txtEstado" runat="server" placeholder="Estado" />
            <asp:Button ID="btnGuardarEquipo" runat="server" Text="Guardar Equipo" />
        </div>
        
       
        <table>
            <tr>
                <th>ID</th>
                <th>Equipo</th>
                <th>Estado</th>
                <th>Acciones</th>
            </tr>
        </table>

    </div>

</form>

</body>
</html>

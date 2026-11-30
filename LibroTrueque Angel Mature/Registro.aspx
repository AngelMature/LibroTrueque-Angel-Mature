<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Registro.aspx.cs" Inherits="Registro" %>
<!DOCTYPE html>
<html lang="es">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>LibroTrueque - Registro</title>
    <link href="Estilos.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="navbar">
            <div class="navbar-contenedor">
                <a href="Default.aspx" class="navbar-marca">LibroTrueque</a>
                <div class="navbar-links">
                    <a href="Default.aspx">Iniciar sesión</a>
                    <a href="Registro.aspx" class="activo">Registrarse</a>
                </div>
            </div>
        </div>

        <div class="contenedor-auth">
            <div class="tarjeta">
                <h1>Crear cuenta</h1>
                <p class="subtitulo">Regístrate como padre o madre para intercambiar libros.</p>

                <asp:Label ID="lblMensaje" runat="server" Visible="false"></asp:Label>

                <div class="campo">
                    <label for="txtNombre">Nombre completo</label>
                    <asp:TextBox ID="txtNombre" runat="server" CssClass="control" MaxLength="100" placeholder="Ej: María Pérez"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvNombre" runat="server" ControlToValidate="txtNombre"
                        ErrorMessage="El nombre es obligatorio." CssClass="validador" Display="Dynamic" />
                </div>

                <div class="campo">
                    <label for="txtCorreo">Correo electrónico</label>
                    <asp:TextBox ID="txtCorreo" runat="server" CssClass="control" TextMode="Email" MaxLength="120" placeholder="ejemplo@correo.com"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvCorreo" runat="server" ControlToValidate="txtCorreo"
                        ErrorMessage="El correo es obligatorio." CssClass="validador" Display="Dynamic" />
                    <asp:RegularExpressionValidator ID="revCorreo" runat="server" ControlToValidate="txtCorreo"
                        ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                        ErrorMessage="Ingrese un correo electrónico válido." CssClass="validador" Display="Dynamic" />
                </div>

                <div class="campo">
                    <label for="txtTelefono">Teléfono</label>
                    <asp:TextBox ID="txtTelefono" runat="server" CssClass="control" MaxLength="30" placeholder="Ej: 809-555-1234"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvTelefono" runat="server" ControlToValidate="txtTelefono"
                        ErrorMessage="El teléfono es obligatorio." CssClass="validador" Display="Dynamic" />
                    <asp:RegularExpressionValidator ID="revTelefono" runat="server" ControlToValidate="txtTelefono"
                        ValidationExpression="^[0-9+\-\s()]{7,20}$"
                        ErrorMessage="Ingrese un teléfono válido." CssClass="validador" Display="Dynamic" />
                </div>

                <div class="campo">
                    <label for="txtContrasena">Contraseña</label>
                    <asp:TextBox ID="txtContrasena" runat="server" CssClass="control" TextMode="Password" MaxLength="100"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvContrasena" runat="server" ControlToValidate="txtContrasena"
                        ErrorMessage="La contraseña es obligatoria." CssClass="validador" Display="Dynamic" />
                </div>

                <div class="acciones-form">
                    <asp:Button ID="btnRegistrar" runat="server" Text="Registrarme" CssClass="btn btn-primario" OnClick="btnRegistrar_Click" />
                </div>

                <div class="enlace-auth">
                    ¿Ya tienes cuenta? <a href="Default.aspx">Inicia sesión aquí</a>
                </div>
            </div>
        </div>
    </form>
</body>
</html>

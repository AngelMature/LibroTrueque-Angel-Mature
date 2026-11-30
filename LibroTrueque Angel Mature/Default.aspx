<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>
<!DOCTYPE html>
<html lang="es">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>LibroTrueque - Iniciar sesión</title>
    <link href="Estilos.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="navbar">
            <div class="navbar-contenedor">
                <a href="Default.aspx" class="navbar-marca">LibroTrueque</a>
                <div class="navbar-links">
                    <a href="Default.aspx" class="activo">Iniciar sesión</a>
                    <a href="Registro.aspx">Registrarse</a>
                </div>
            </div>
        </div>

        <div class="contenedor-auth">
            <div class="tarjeta">
                <h1>Iniciar sesión</h1>
                <p class="subtitulo">Intercambia libros escolares con otros padres.</p>

                <asp:Label ID="lblMensaje" runat="server" Visible="false"></asp:Label>

                <div class="campo">
                    <label for="txtCorreo">Correo electrónico</label>
                    <asp:TextBox ID="txtCorreo" runat="server" CssClass="control" TextMode="Email" placeholder="ejemplo@correo.com"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvCorreo" runat="server" ControlToValidate="txtCorreo"
                        ErrorMessage="Ingrese su correo electrónico." CssClass="validador" Display="Dynamic" />
                    <asp:RegularExpressionValidator ID="revCorreo" runat="server" ControlToValidate="txtCorreo"
                        ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                        ErrorMessage="Ingrese un correo electrónico válido." CssClass="validador" Display="Dynamic" />
                </div>

                <div class="campo">
                    <label for="txtContrasena">Contraseña</label>
                    <asp:TextBox ID="txtContrasena" runat="server" CssClass="control" TextMode="Password" placeholder="Tu contraseña"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvContrasena" runat="server" ControlToValidate="txtContrasena"
                        ErrorMessage="Ingrese su contraseña." CssClass="validador" Display="Dynamic" />
                </div>

                <div class="acciones-form">
                    <asp:Button ID="btnIngresar" runat="server" Text="Entrar" CssClass="btn btn-primario" OnClick="btnIngresar_Click" />
                </div>

                <div class="enlace-auth">
                    ¿Aún no tienes cuenta? <a href="Registro.aspx">Regístrate aquí</a>
                </div>
            </div>
        </div>
    </form>
</body>
</html>

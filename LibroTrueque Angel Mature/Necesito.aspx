<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Necesito.aspx.cs" Inherits="Necesito" %>
<!DOCTYPE html>
<html lang="es">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>LibroTrueque - Libros que necesito</title>
    <link href="Estilos.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="navbar">
            <div class="navbar-contenedor">
                <a href="Catalogo.aspx" class="navbar-marca">LibroTrueque</a>
                <div class="navbar-links">
                    <a href="Catalogo.aspx">Catálogo</a>
                    <a href="MisLibros.aspx">Mis libros</a>
                    <a href="Necesito.aspx" class="activo">Libros que necesito</a>
                    <a href="Intercambios.aspx">Mis intercambios</a>
                </div>
                <div class="navbar-usuario">
                    <asp:Label ID="lblUsuario" runat="server"></asp:Label>
                    <asp:Button ID="btnSalir" runat="server" Text="Cerrar sesión" CssClass="btn-salir"
                        CausesValidation="false" OnClick="btnSalir_Click" />
                </div>
            </div>
        </div>

        <div class="contenedor">
            <div class="tarjeta">
                <h1>Libros que necesito</h1>
                <p class="subtitulo">Anota los libros escolares que buscas para este año.</p>

                <asp:Label ID="lblMensaje" runat="server" Visible="false"></asp:Label>

                <div class="grid-form">
                    <div class="campo">
                        <label for="txtTitulo">Título del libro</label>
                        <asp:TextBox ID="txtTitulo" runat="server" CssClass="control" MaxLength="150" placeholder="Ej: Lengua Española 5"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvTitulo" runat="server" ControlToValidate="txtTitulo"
                            ValidationGroup="Necesito" ErrorMessage="El título es obligatorio." CssClass="validador" Display="Dynamic" />
                    </div>

                    <div class="campo">
                        <label for="txtMateria">Materia</label>
                        <asp:TextBox ID="txtMateria" runat="server" CssClass="control" MaxLength="100" placeholder="Ej: Lengua Española"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvMateria" runat="server" ControlToValidate="txtMateria"
                            ValidationGroup="Necesito" ErrorMessage="La materia es obligatoria." CssClass="validador" Display="Dynamic" />
                    </div>

                    <div class="campo">
                        <label for="ddlGrado">Grado</label>
                        <asp:DropDownList ID="ddlGrado" runat="server" CssClass="control">
                            <asp:ListItem Value="">-- Seleccione --</asp:ListItem>
                            <asp:ListItem Value="1ro de Primaria">1ro de Primaria</asp:ListItem>
                            <asp:ListItem Value="2do de Primaria">2do de Primaria</asp:ListItem>
                            <asp:ListItem Value="3ro de Primaria">3ro de Primaria</asp:ListItem>
                            <asp:ListItem Value="4to de Primaria">4to de Primaria</asp:ListItem>
                            <asp:ListItem Value="5to de Primaria">5to de Primaria</asp:ListItem>
                            <asp:ListItem Value="6to de Primaria">6to de Primaria</asp:ListItem>
                            <asp:ListItem Value="1ro de Secundaria">1ro de Secundaria</asp:ListItem>
                            <asp:ListItem Value="2do de Secundaria">2do de Secundaria</asp:ListItem>
                            <asp:ListItem Value="3ro de Secundaria">3ro de Secundaria</asp:ListItem>
                            <asp:ListItem Value="4to de Secundaria">4to de Secundaria</asp:ListItem>
                            <asp:ListItem Value="5to de Secundaria">5to de Secundaria</asp:ListItem>
                            <asp:ListItem Value="6to de Secundaria">6to de Secundaria</asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvGrado" runat="server" ControlToValidate="ddlGrado" InitialValue=""
                            ValidationGroup="Necesito" ErrorMessage="Seleccione el grado." CssClass="validador" Display="Dynamic" />
                    </div>
                </div>

                <div class="acciones-form">
                    <asp:Button ID="btnAgregar" runat="server" Text="Agregar a mi lista" CssClass="btn btn-primario"
                        ValidationGroup="Necesito" OnClick="btnAgregar_Click" />
                </div>
            </div>

            <div class="tarjeta">
                <h2>Mi lista de libros buscados</h2>
                <div class="tabla-responsive">
                    <asp:GridView ID="gvNecesito" runat="server" AutoGenerateColumns="False" CssClass="tabla"
                        EmptyDataText="Todavía no has agregado libros que necesites." OnRowCommand="gvNecesito_RowCommand">
                        <Columns>
                            <asp:BoundField DataField="Titulo" HeaderText="Título" />
                            <asp:BoundField DataField="Materia" HeaderText="Materia" />
                            <asp:BoundField DataField="Grado" HeaderText="Grado" />
                            <asp:TemplateField HeaderText="Acciones">
                                <ItemTemplate>
                                    <asp:Button ID="btnEliminar" runat="server" Text="Eliminar"
                                        CommandName="EliminarNecesito" CommandArgument='<%# Eval("Id") %>'
                                        CausesValidation="false" CssClass="btn btn-peligro btn-chico"
                                        OnClientClick="return confirm('¿Quitar este libro de tu lista?');" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </form>
</body>
</html>

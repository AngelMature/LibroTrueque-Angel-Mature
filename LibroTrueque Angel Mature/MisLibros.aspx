<%@ Page Language="C#" AutoEventWireup="true" CodeFile="MisLibros.aspx.cs" Inherits="MisLibros" %>
<!DOCTYPE html>
<html lang="es">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>LibroTrueque - Mis libros disponibles</title>
    <link href="Estilos.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="navbar">
            <div class="navbar-contenedor">
                <a href="Catalogo.aspx" class="navbar-marca">LibroTrueque</a>
                <div class="navbar-links">
                    <a href="Catalogo.aspx">Catálogo</a>
                    <a href="MisLibros.aspx" class="activo">Mis libros</a>
                    <a href="Necesito.aspx">Libros que necesito</a>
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
                <h1><asp:Label ID="lblTituloForm" runat="server" Text="Agregar libro disponible"></asp:Label></h1>
                <p class="subtitulo">Publica los libros escolares que tienes en casa para intercambiar.</p>

                <asp:Label ID="lblMensaje" runat="server" Visible="false"></asp:Label>
                <asp:HiddenField ID="hfLibroId" runat="server" />

                <div class="grid-form">
                    <div class="campo">
                        <label for="txtTitulo">Título del libro</label>
                        <asp:TextBox ID="txtTitulo" runat="server" CssClass="control" MaxLength="150" placeholder="Ej: Matemática 4"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvTitulo" runat="server" ControlToValidate="txtTitulo"
                            ValidationGroup="Libro" ErrorMessage="El título es obligatorio." CssClass="validador" Display="Dynamic" />
                    </div>

                    <div class="campo">
                        <label for="txtMateria">Materia</label>
                        <asp:TextBox ID="txtMateria" runat="server" CssClass="control" MaxLength="100" placeholder="Ej: Matemáticas"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvMateria" runat="server" ControlToValidate="txtMateria"
                            ValidationGroup="Libro" ErrorMessage="La materia es obligatoria." CssClass="validador" Display="Dynamic" />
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
                            ValidationGroup="Libro" ErrorMessage="Seleccione el grado." CssClass="validador" Display="Dynamic" />
                    </div>

                    <div class="campo">
                        <label for="txtEditorial">Editorial</label>
                        <asp:TextBox ID="txtEditorial" runat="server" CssClass="control" MaxLength="100" placeholder="Ej: Santillana"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvEditorial" runat="server" ControlToValidate="txtEditorial"
                            ValidationGroup="Libro" ErrorMessage="La editorial es obligatoria." CssClass="validador" Display="Dynamic" />
                    </div>

                    <div class="campo">
                        <label for="ddlEstado">Estado físico</label>
                        <asp:DropDownList ID="ddlEstado" runat="server" CssClass="control">
                            <asp:ListItem Value="">-- Seleccione --</asp:ListItem>
                            <asp:ListItem Value="Nuevo">Nuevo</asp:ListItem>
                            <asp:ListItem Value="Bueno">Bueno</asp:ListItem>
                            <asp:ListItem Value="Usado">Usado</asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvEstado" runat="server" ControlToValidate="ddlEstado" InitialValue=""
                            ValidationGroup="Libro" ErrorMessage="Seleccione el estado físico." CssClass="validador" Display="Dynamic" />
                    </div>
                </div>

                <div class="acciones-form">
                    <asp:Button ID="btnGuardar" runat="server" Text="Guardar libro" CssClass="btn btn-primario"
                        ValidationGroup="Libro" OnClick="btnGuardar_Click" />
                    <asp:Button ID="btnCancelar" runat="server" Text="Cancelar edición" CssClass="btn btn-secundario"
                        Visible="false" CausesValidation="false" OnClick="btnCancelar_Click" />
                </div>
            </div>

            <div class="tarjeta">
                <h2>Mis libros registrados</h2>
                <div class="tabla-responsive">
                    <asp:GridView ID="gvMisLibros" runat="server" AutoGenerateColumns="False" CssClass="tabla"
                        EmptyDataText="Todavía no has agregado libros disponibles." OnRowCommand="gvMisLibros_RowCommand">
                        <Columns>
                            <asp:BoundField DataField="Titulo" HeaderText="Título" />
                            <asp:BoundField DataField="Materia" HeaderText="Materia" />
                            <asp:BoundField DataField="Grado" HeaderText="Grado" />
                            <asp:BoundField DataField="Editorial" HeaderText="Editorial" />
                            <asp:BoundField DataField="EstadoFisico" HeaderText="Estado físico" />
                            <asp:TemplateField HeaderText="Disponibilidad">
                                <ItemTemplate>
                                    <span class='<%# Convert.ToBoolean(Eval("Disponible")) ? "badge badge-disponible" : "badge badge-intercambiado" %>'>
                                        <%# Convert.ToBoolean(Eval("Disponible")) ? "Disponible" : "Intercambiado" %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Acciones">
                                <ItemTemplate>
                                    <asp:Button ID="btnEditar" runat="server" Text="Editar"
                                        CommandName="EditarLibro" CommandArgument='<%# Eval("Id") %>'
                                        Visible='<%# Convert.ToBoolean(Eval("Disponible")) %>'
                                        CausesValidation="false" CssClass="btn btn-secundario btn-chico" />
                                    <asp:Button ID="btnEliminar" runat="server" Text="Eliminar"
                                        CommandName="EliminarLibro" CommandArgument='<%# Eval("Id") %>'
                                        Visible='<%# Convert.ToBoolean(Eval("Disponible")) %>'
                                        CausesValidation="false" CssClass="btn btn-peligro btn-chico"
                                        OnClientClick="return confirm('¿Seguro que deseas eliminar este libro?');" />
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

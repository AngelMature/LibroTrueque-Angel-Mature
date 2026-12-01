<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Catalogo.aspx.cs" Inherits="Catalogo" %>
<!DOCTYPE html>
<html lang="es">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>LibroTrueque - Catálogo</title>
    <link href="Estilos.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="navbar">
            <div class="navbar-contenedor">
                <a href="Catalogo.aspx" class="navbar-marca">LibroTrueque</a>
                <div class="navbar-links">
                    <a href="Catalogo.aspx" class="activo">Catálogo</a>
                    <a href="MisLibros.aspx">Mis libros</a>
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
                <h1>Catálogo de libros disponibles</h1>
                <p class="subtitulo">Explora los libros publicados por otros padres y propón un intercambio.</p>

                <asp:Label ID="lblMensaje" runat="server" Visible="false"></asp:Label>

                <div class="filtros">
                    <div class="campo">
                        <label for="txtBuscarTitulo">Buscar por título</label>
                        <asp:TextBox ID="txtBuscarTitulo" runat="server" CssClass="control" placeholder="Ej: Matemática"></asp:TextBox>
                    </div>

                    <div class="campo">
                        <label for="ddlBuscarGrado">Filtrar por grado</label>
                        <asp:DropDownList ID="ddlBuscarGrado" runat="server" CssClass="control">
                            <asp:ListItem Value="">Todos los grados</asp:ListItem>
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
                    </div>

                    <div class="acciones-form">
                        <asp:Button ID="btnBuscar" runat="server" Text="Buscar" CssClass="btn btn-primario"
                            CausesValidation="false" OnClick="btnBuscar_Click" />
                        <asp:Button ID="btnLimpiar" runat="server" Text="Limpiar" CssClass="btn btn-secundario"
                            CausesValidation="false" OnClick="btnLimpiar_Click" />
                    </div>
                </div>

                <div class="tabla-responsive">
                    <asp:GridView ID="gvCatalogo" runat="server" AutoGenerateColumns="False" CssClass="tabla"
                        EmptyDataText="No se encontraron libros disponibles con esos criterios." OnRowCommand="gvCatalogo_RowCommand">
                        <Columns>
                            <asp:BoundField DataField="Titulo" HeaderText="Título" />
                            <asp:BoundField DataField="Materia" HeaderText="Materia" />
                            <asp:BoundField DataField="Grado" HeaderText="Grado" />
                            <asp:BoundField DataField="Editorial" HeaderText="Editorial" />
                            <asp:BoundField DataField="EstadoFisico" HeaderText="Estado" />
                            <asp:BoundField DataField="Dueno" HeaderText="Publicado por" />
                            <asp:TemplateField HeaderText="Acción">
                                <ItemTemplate>
                                    <asp:Button ID="btnProponer" runat="server" Text="Proponer intercambio"
                                        CommandName="SeleccionarLibro" CommandArgument='<%# Eval("Id") %>'
                                        CausesValidation="false" CssClass="btn btn-ambar btn-chico" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>

            <asp:Panel ID="pnlProponer" runat="server" CssClass="tarjeta caja-propuesta" Visible="false">
                <h2>Proponer intercambio</h2>
                <p class="subtitulo">
                    Libro solicitado: <strong><asp:Label ID="lblLibroSolicitado" runat="server"></asp:Label></strong>
                </p>
                <asp:HiddenField ID="hfLibroSolicitadoId" runat="server" />

                <asp:Label ID="lblSinLibros" runat="server" Visible="false" CssClass="mensaje msg-error">
                    No tienes libros disponibles para ofrecer. Agrega uno primero en <a href="MisLibros.aspx">Mis libros</a>.
                </asp:Label>

                <asp:Panel ID="pnlFormularioPropuesta" runat="server">
                    <div class="campo">
                        <label for="ddlMiLibro">Elige cuál de tus libros ofreces a cambio</label>
                        <asp:DropDownList ID="ddlMiLibro" runat="server" CssClass="control"></asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvMiLibro" runat="server" ControlToValidate="ddlMiLibro"
                            InitialValue="" ValidationGroup="Propuesta"
                            ErrorMessage="Debes seleccionar uno de tus libros." CssClass="validador" Display="Dynamic" />
                    </div>

                    <div class="acciones-form">
                        <asp:Button ID="btnEnviarPropuesta" runat="server" Text="Enviar propuesta"
                            CssClass="btn btn-exito" ValidationGroup="Propuesta" OnClick="btnEnviarPropuesta_Click" />
                        <asp:Button ID="btnCancelarPropuesta" runat="server" Text="Cancelar"
                            CssClass="btn btn-secundario" CausesValidation="false" OnClick="btnCancelarPropuesta_Click" />
                    </div>
                </asp:Panel>
            </asp:Panel>
        </div>
    </form>
</body>
</html>

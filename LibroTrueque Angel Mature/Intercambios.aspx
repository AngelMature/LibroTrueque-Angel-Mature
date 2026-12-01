<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Intercambios.aspx.cs" Inherits="Intercambios" %>
<!DOCTYPE html>
<html lang="es">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>LibroTrueque - Mis intercambios</title>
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
                    <a href="Necesito.aspx">Libros que necesito</a>
                    <a href="Intercambios.aspx" class="activo">Mis intercambios</a>
                </div>
                <div class="navbar-usuario">
                    <asp:Label ID="lblUsuario" runat="server"></asp:Label>
                    <asp:Button ID="btnSalir" runat="server" Text="Cerrar sesión" CssClass="btn-salir"
                        CausesValidation="false" OnClick="btnSalir_Click" />
                </div>
            </div>
        </div>

        <div class="contenedor">
            <asp:Label ID="lblMensaje" runat="server" Visible="false"></asp:Label>

            <div class="tarjeta">
                <h1>Propuestas que recibí</h1>
                <p class="subtitulo">Otros padres quieren intercambiar por uno de tus libros. Al aceptar, verán el teléfono del otro.</p>

                <div class="tabla-responsive">
                    <asp:GridView ID="gvRecibidos" runat="server" AutoGenerateColumns="False" CssClass="tabla"
                        EmptyDataText="No has recibido propuestas de intercambio todavía." OnRowCommand="gvRecibidos_RowCommand">
                        <Columns>
                            <asp:BoundField DataField="LibroSolicitado" HeaderText="Mi libro" />
                            <asp:BoundField DataField="LibroOfrecido" HeaderText="Me ofrecen" />
                            <asp:BoundField DataField="Solicitante" HeaderText="Solicitante" />
                            <asp:BoundField DataField="Fecha" HeaderText="Fecha" DataFormatString="{0:dd/MM/yyyy HH:mm}" />
                            <asp:TemplateField HeaderText="Estado">
                                <ItemTemplate>
                                    <span class='<%# ObtenerClaseBadge(Eval("Estado").ToString()) %>'>
                                        <%# Server.HtmlEncode(Eval("Estado").ToString()) %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Teléfono de contacto">
                                <ItemTemplate>
                                    <%# Eval("Estado").ToString() == "Aceptado"
                                        ? Server.HtmlEncode(Eval("TelefonoSolicitante").ToString())
                                        : "<span style='color:#6b7280;'>Se muestra al aceptar</span>" %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Acciones">
                                <ItemTemplate>
                                    <asp:Button ID="btnAceptar" runat="server" Text="Aceptar"
                                        CommandName="Aceptar" CommandArgument='<%# Eval("Id") %>'
                                        Visible='<%# Eval("Estado").ToString() == "Pendiente" %>'
                                        CausesValidation="false" CssClass="btn btn-exito btn-chico"
                                        OnClientClick="return confirm('¿Aceptar este intercambio? Ambos libros pasarán a estado intercambiado.');" />
                                    <asp:Button ID="btnRechazar" runat="server" Text="Rechazar"
                                        CommandName="Rechazar" CommandArgument='<%# Eval("Id") %>'
                                        Visible='<%# Eval("Estado").ToString() == "Pendiente" %>'
                                        CausesValidation="false" CssClass="btn btn-peligro btn-chico"
                                        OnClientClick="return confirm('¿Seguro que deseas rechazar esta propuesta?');" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>

            <div class="tarjeta">
                <h2>Propuestas que envié</h2>
                <p class="subtitulo">Seguimiento de los intercambios que propusiste en el catálogo.</p>

                <div class="tabla-responsive">
                    <asp:GridView ID="gvEnviados" runat="server" AutoGenerateColumns="False" CssClass="tabla"
                        EmptyDataText="No has enviado ninguna propuesta de intercambio.">
                        <Columns>
                            <asp:BoundField DataField="LibroSolicitado" HeaderText="Libro solicitado" />
                            <asp:BoundField DataField="Dueno" HeaderText="Dueño" />
                            <asp:BoundField DataField="LibroOfrecido" HeaderText="Libro que ofrecí" />
                            <asp:BoundField DataField="Fecha" HeaderText="Fecha" DataFormatString="{0:dd/MM/yyyy HH:mm}" />
                            <asp:TemplateField HeaderText="Estado">
                                <ItemTemplate>
                                    <span class='<%# ObtenerClaseBadge(Eval("Estado").ToString()) %>'>
                                        <%# Server.HtmlEncode(Eval("Estado").ToString()) %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Teléfono del dueño">
                                <ItemTemplate>
                                    <%# Eval("Estado").ToString() == "Aceptado"
                                        ? Server.HtmlEncode(Eval("TelefonoDueno").ToString())
                                        : "<span style='color:#6b7280;'>Visible si acepta</span>" %>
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

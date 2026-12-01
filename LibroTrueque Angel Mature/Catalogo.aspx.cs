using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Catalogo : System.Web.UI.Page
{
    private int UsuarioId
    {
        get { return Convert.ToInt32(Session["UsuarioId"]); }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UsuarioId"] == null)
        {
            Response.Redirect("Default.aspx");
            return;
        }

        if (!IsPostBack)
        {
            lblUsuario.Text = "Hola, " + Server.HtmlEncode(Session["UsuarioNombre"].ToString());
            CargarCatalogo();
        }
    }

    private void CargarCatalogo()
    {
        string titulo = txtBuscarTitulo.Text.Trim();
        string grado = ddlBuscarGrado.SelectedValue;

        DataTable dt = BD.Consultar(
            "SELECT L.Id, L.Titulo, L.Materia, L.Grado, L.Editorial, L.EstadoFisico, U.Nombre AS Dueno " +
            "FROM Libros L " +
            "INNER JOIN Usuarios U ON L.UsuarioId = U.Id " +
            "WHERE L.Disponible = 1 AND L.UsuarioId <> @UsuarioId " +
            "AND (@Titulo = '' OR L.Titulo LIKE '%' + @Titulo + '%') " +
            "AND (@Grado = '' OR L.Grado = @Grado) " +
            "ORDER BY L.Id DESC",
            new SqlParameter("@UsuarioId", UsuarioId),
            new SqlParameter("@Titulo", titulo),
            new SqlParameter("@Grado", grado)
        );

        gvCatalogo.DataSource = dt;
        gvCatalogo.DataBind();
    }

    protected void btnBuscar_Click(object sender, EventArgs e)
    {
        lblMensaje.Visible = false;
        CargarCatalogo();
    }

    protected void btnLimpiar_Click(object sender, EventArgs e)
    {
        txtBuscarTitulo.Text = string.Empty;
        ddlBuscarGrado.SelectedIndex = 0;
        lblMensaje.Visible = false;
        CargarCatalogo();
    }

    protected void gvCatalogo_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "SeleccionarLibro")
        {
            int libroId = Convert.ToInt32(e.CommandArgument);

            DataTable dtLibro = BD.Consultar(
                "SELECT L.Id, L.Titulo, L.Grado, U.Nombre AS Dueno " +
                "FROM Libros L INNER JOIN Usuarios U ON L.UsuarioId = U.Id " +
                "WHERE L.Id = @Id AND L.Disponible = 1 AND L.UsuarioId <> @UsuarioId",
                new SqlParameter("@Id", libroId),
                new SqlParameter("@UsuarioId", UsuarioId)
            );

            if (dtLibro.Rows.Count == 0)
            {
                MostrarMensaje("Este libro ya no está disponible.", false);
                CargarCatalogo();
                return;
            }

            DataRow libro = dtLibro.Rows[0];
            hfLibroSolicitadoId.Value = libro["Id"].ToString();
            lblLibroSolicitado.Text = Server.HtmlEncode(
                libro["Titulo"].ToString() + " (" + libro["Grado"].ToString() + ") — de " + libro["Dueno"].ToString()
            );

            CargarMisLibrosDisponibles();
            pnlProponer.Visible = true;
            lblMensaje.Visible = false;
        }
    }

    private void CargarMisLibrosDisponibles()
    {
        DataTable dt = BD.Consultar(
            "SELECT Id, Titulo + ' (' + Grado + ' - ' + EstadoFisico + ')' AS Descripcion " +
            "FROM Libros WHERE UsuarioId = @UsuarioId AND Disponible = 1 ORDER BY Titulo",
            new SqlParameter("@UsuarioId", UsuarioId)
        );

        ddlMiLibro.Items.Clear();
        ddlMiLibro.Items.Add(new ListItem("-- Seleccione un libro suyo --", ""));

        foreach (DataRow row in dt.Rows)
        {
            ddlMiLibro.Items.Add(new ListItem(row["Descripcion"].ToString(), row["Id"].ToString()));
        }

        bool tieneLibros = dt.Rows.Count > 0;
        lblSinLibros.Visible = !tieneLibros;
        pnlFormularioPropuesta.Visible = tieneLibros;
    }

    protected void btnEnviarPropuesta_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid || string.IsNullOrEmpty(hfLibroSolicitadoId.Value)) return;

        int libroSolicitadoId = Convert.ToInt32(hfLibroSolicitadoId.Value);
        int libroOfrecidoId = Convert.ToInt32(ddlMiLibro.SelectedValue);

        int disponibles = Convert.ToInt32(BD.Valor(
            "SELECT COUNT(*) FROM Libros WHERE (Id = @Solicitado AND UsuarioId <> @UsuarioId AND Disponible = 1) " +
            "OR (Id = @Ofrecido AND UsuarioId = @UsuarioId AND Disponible = 1)",
            new SqlParameter("@Solicitado", libroSolicitadoId),
            new SqlParameter("@Ofrecido", libroOfrecidoId),
            new SqlParameter("@UsuarioId", UsuarioId)
        ));

        if (disponibles < 2)
        {
            MostrarMensaje("Uno de los libros ya no está disponible para intercambio.", false);
            pnlProponer.Visible = false;
            CargarCatalogo();
            return;
        }

        int duplicado = Convert.ToInt32(BD.Valor(
            "SELECT COUNT(*) FROM Intercambios " +
            "WHERE LibroSolicitadoId = @Solicitado AND LibroOfrecidoId = @Ofrecido " +
            "AND SolicitanteId = @Solicitante AND Estado = 'Pendiente'",
            new SqlParameter("@Solicitado", libroSolicitadoId),
            new SqlParameter("@Ofrecido", libroOfrecidoId),
            new SqlParameter("@Solicitante", UsuarioId)
        ));

        if (duplicado > 0)
        {
            MostrarMensaje("Ya enviaste esa misma propuesta y sigue pendiente.", false);
            return;
        }

        BD.Ejecutar(
            "INSERT INTO Intercambios (LibroSolicitadoId, LibroOfrecidoId, SolicitanteId, Estado, Fecha) " +
            "VALUES (@Solicitado, @Ofrecido, @Solicitante, 'Pendiente', GETDATE())",
            new SqlParameter("@Solicitado", libroSolicitadoId),
            new SqlParameter("@Ofrecido", libroOfrecidoId),
            new SqlParameter("@Solicitante", UsuarioId)
        );

        pnlProponer.Visible = false;
        hfLibroSolicitadoId.Value = string.Empty;
        MostrarMensaje("Propuesta de intercambio enviada. Puedes ver su estado en 'Mis intercambios'.", true);
    }

    protected void btnCancelarPropuesta_Click(object sender, EventArgs e)
    {
        pnlProponer.Visible = false;
        hfLibroSolicitadoId.Value = string.Empty;
    }

    protected void btnSalir_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        Response.Redirect("Default.aspx");
    }

    private void MostrarMensaje(string texto, bool exito)
    {
        lblMensaje.Text = Server.HtmlEncode(texto);
        lblMensaje.CssClass = exito ? "mensaje msg-ok" : "mensaje msg-error";
        lblMensaje.Visible = true;
    }
}

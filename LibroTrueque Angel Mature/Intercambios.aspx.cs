using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Intercambios : System.Web.UI.Page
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
            CargarIntercambios();
        }
    }

    private void CargarIntercambios()
    {
        DataTable dtRecibidos = BD.Consultar(
            "SELECT I.Id, " +
            "LS.Titulo + ' (' + LS.Grado + ')' AS LibroSolicitado, " +
            "LO.Titulo + ' (' + LO.Grado + ' - ' + LO.EstadoFisico + ')' AS LibroOfrecido, " +
            "U.Nombre AS Solicitante, U.Telefono AS TelefonoSolicitante, " +
            "I.Estado, I.Fecha " +
            "FROM Intercambios I " +
            "INNER JOIN Libros LS ON I.LibroSolicitadoId = LS.Id " +
            "INNER JOIN Libros LO ON I.LibroOfrecidoId = LO.Id " +
            "INNER JOIN Usuarios U ON I.SolicitanteId = U.Id " +
            "WHERE LS.UsuarioId = @UsuarioId " +
            "ORDER BY I.Fecha DESC",
            new SqlParameter("@UsuarioId", UsuarioId)
        );
        gvRecibidos.DataSource = dtRecibidos;
        gvRecibidos.DataBind();

        DataTable dtEnviados = BD.Consultar(
            "SELECT I.Id, " +
            "LS.Titulo + ' (' + LS.Grado + ')' AS LibroSolicitado, " +
            "U.Nombre AS Dueno, U.Telefono AS TelefonoDueno, " +
            "LO.Titulo + ' (' + LO.Grado + ')' AS LibroOfrecido, " +
            "I.Estado, I.Fecha " +
            "FROM Intercambios I " +
            "INNER JOIN Libros LS ON I.LibroSolicitadoId = LS.Id " +
            "INNER JOIN Libros LO ON I.LibroOfrecidoId = LO.Id " +
            "INNER JOIN Usuarios U ON LS.UsuarioId = U.Id " +
            "WHERE I.SolicitanteId = @UsuarioId " +
            "ORDER BY I.Fecha DESC",
            new SqlParameter("@UsuarioId", UsuarioId)
        );
        gvEnviados.DataSource = dtEnviados;
        gvEnviados.DataBind();
    }

    protected void gvRecibidos_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        int intercambioId = Convert.ToInt32(e.CommandArgument);

        DataTable dt = BD.Consultar(
            "SELECT I.Id, I.LibroSolicitadoId, I.LibroOfrecidoId, I.Estado, " +
            "LS.Disponible AS SolicitadoDisponible, LO.Disponible AS OfrecidoDisponible " +
            "FROM Intercambios I " +
            "INNER JOIN Libros LS ON I.LibroSolicitadoId = LS.Id " +
            "INNER JOIN Libros LO ON I.LibroOfrecidoId = LO.Id " +
            "WHERE I.Id = @Id AND LS.UsuarioId = @UsuarioId",
            new SqlParameter("@Id", intercambioId),
            new SqlParameter("@UsuarioId", UsuarioId)
        );

        if (dt.Rows.Count == 0)
        {
            MostrarMensaje("No se encontró la propuesta.", false);
            return;
        }

        DataRow fila = dt.Rows[0];
        if (fila["Estado"].ToString() != "Pendiente")
        {
            MostrarMensaje("Esta propuesta ya fue respondida.", false);
            CargarIntercambios();
            return;
        }

        if (e.CommandName == "Aceptar")
        {
            bool solicitadoDisponible = Convert.ToBoolean(fila["SolicitadoDisponible"]);
            bool ofrecidoDisponible = Convert.ToBoolean(fila["OfrecidoDisponible"]);

            if (!solicitadoDisponible || !ofrecidoDisponible)
            {
                BD.Ejecutar(
                    "UPDATE Intercambios SET Estado = 'Rechazado' WHERE Id = @Id",
                    new SqlParameter("@Id", intercambioId)
                );
                MostrarMensaje("Uno de los libros ya fue intercambiado anteriormente.", false);
                CargarIntercambios();
                return;
            }

            int libroSolicitadoId = Convert.ToInt32(fila["LibroSolicitadoId"]);
            int libroOfrecidoId = Convert.ToInt32(fila["LibroOfrecidoId"]);

            BD.Ejecutar(
                "UPDATE Intercambios SET Estado = 'Aceptado' WHERE Id = @Id",
                new SqlParameter("@Id", intercambioId)
            );

            BD.Ejecutar(
                "UPDATE Libros SET Disponible = 0 WHERE Id IN (@Libro1, @Libro2)",
                new SqlParameter("@Libro1", libroSolicitadoId),
                new SqlParameter("@Libro2", libroOfrecidoId)
            );

            BD.Ejecutar(
                "UPDATE Intercambios SET Estado = 'Rechazado' " +
                "WHERE Id <> @Id AND Estado = 'Pendiente' " +
                "AND (LibroSolicitadoId IN (@Libro1, @Libro2) OR LibroOfrecidoId IN (@Libro1, @Libro2))",
                new SqlParameter("@Id", intercambioId),
                new SqlParameter("@Libro1", libroSolicitadoId),
                new SqlParameter("@Libro2", libroOfrecidoId)
            );

            MostrarMensaje("¡Intercambio aceptado! Ya puedes ver el teléfono del otro padre para coordinar.", true);
        }
        else if (e.CommandName == "Rechazar")
        {
            BD.Ejecutar(
                "UPDATE Intercambios SET Estado = 'Rechazado' WHERE Id = @Id",
                new SqlParameter("@Id", intercambioId)
            );
            MostrarMensaje("Propuesta rechazada.", true);
        }

        CargarIntercambios();
    }

    protected string ObtenerClaseBadge(string estado)
    {
        switch (estado)
        {
            case "Aceptado":
                return "badge badge-aceptado";
            case "Rechazado":
                return "badge badge-rechazado";
            default:
                return "badge badge-pendiente";
        }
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

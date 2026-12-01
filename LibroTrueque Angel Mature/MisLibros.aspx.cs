using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class MisLibros : System.Web.UI.Page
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
            CargarLibros();
        }
    }

    private void CargarLibros()
    {
        DataTable dt = BD.Consultar(
            "SELECT Id, Titulo, Materia, Grado, Editorial, EstadoFisico, Disponible " +
            "FROM Libros WHERE UsuarioId = @UsuarioId ORDER BY Id DESC",
            new SqlParameter("@UsuarioId", UsuarioId)
        );
        gvMisLibros.DataSource = dt;
        gvMisLibros.DataBind();
    }

    protected void btnGuardar_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        string titulo = txtTitulo.Text.Trim();
        string materia = txtMateria.Text.Trim();
        string grado = ddlGrado.SelectedValue;
        string editorial = txtEditorial.Text.Trim();
        string estado = ddlEstado.SelectedValue;

        if (string.IsNullOrEmpty(hfLibroId.Value))
        {
            BD.Ejecutar(
                "INSERT INTO Libros (UsuarioId, Titulo, Materia, Grado, Editorial, EstadoFisico, Disponible) " +
                "VALUES (@UsuarioId, @Titulo, @Materia, @Grado, @Editorial, @EstadoFisico, 1)",
                new SqlParameter("@UsuarioId", UsuarioId),
                new SqlParameter("@Titulo", titulo),
                new SqlParameter("@Materia", materia),
                new SqlParameter("@Grado", grado),
                new SqlParameter("@Editorial", editorial),
                new SqlParameter("@EstadoFisico", estado)
            );
            MostrarMensaje("Libro agregado correctamente.", true);
        }
        else
        {
            int libroId = Convert.ToInt32(hfLibroId.Value);
            int filas = BD.Ejecutar(
                "UPDATE Libros SET Titulo = @Titulo, Materia = @Materia, Grado = @Grado, " +
                "Editorial = @Editorial, EstadoFisico = @EstadoFisico " +
                "WHERE Id = @Id AND UsuarioId = @UsuarioId AND Disponible = 1",
                new SqlParameter("@Titulo", titulo),
                new SqlParameter("@Materia", materia),
                new SqlParameter("@Grado", grado),
                new SqlParameter("@Editorial", editorial),
                new SqlParameter("@EstadoFisico", estado),
                new SqlParameter("@Id", libroId),
                new SqlParameter("@UsuarioId", UsuarioId)
            );

            if (filas > 0)
                MostrarMensaje("Libro actualizado correctamente.", true);
            else
                MostrarMensaje("No se pudo actualizar el libro.", false);
        }

        LimpiarFormulario();
        CargarLibros();
    }

    protected void gvMisLibros_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        int libroId = Convert.ToInt32(e.CommandArgument);

        if (e.CommandName == "EditarLibro")
        {
            DataTable dt = BD.Consultar(
                "SELECT Id, Titulo, Materia, Grado, Editorial, EstadoFisico " +
                "FROM Libros WHERE Id = @Id AND UsuarioId = @UsuarioId AND Disponible = 1",
                new SqlParameter("@Id", libroId),
                new SqlParameter("@UsuarioId", UsuarioId)
            );

            if (dt.Rows.Count == 1)
            {
                DataRow fila = dt.Rows[0];
                hfLibroId.Value = fila["Id"].ToString();
                txtTitulo.Text = fila["Titulo"].ToString();
                txtMateria.Text = fila["Materia"].ToString();
                ddlGrado.SelectedValue = fila["Grado"].ToString();
                txtEditorial.Text = fila["Editorial"].ToString();
                ddlEstado.SelectedValue = fila["EstadoFisico"].ToString();

                lblTituloForm.Text = "Editar libro";
                btnGuardar.Text = "Actualizar libro";
                btnCancelar.Visible = true;
                lblMensaje.Visible = false;
            }
        }
        else if (e.CommandName == "EliminarLibro")
        {
            int aceptados = Convert.ToInt32(BD.Valor(
                "SELECT COUNT(*) FROM Intercambios " +
                "WHERE (LibroSolicitadoId = @Id OR LibroOfrecidoId = @Id) AND Estado = 'Aceptado'",
                new SqlParameter("@Id", libroId)
            ));

            if (aceptados > 0)
            {
                MostrarMensaje("No puedes eliminar un libro que ya fue intercambiado.", false);
                return;
            }

            BD.Ejecutar(
                "DELETE FROM Intercambios WHERE (LibroSolicitadoId = @Id OR LibroOfrecidoId = @Id) AND Estado <> 'Aceptado'",
                new SqlParameter("@Id", libroId)
            );

            int eliminados = BD.Ejecutar(
                "DELETE FROM Libros WHERE Id = @Id AND UsuarioId = @UsuarioId AND Disponible = 1",
                new SqlParameter("@Id", libroId),
                new SqlParameter("@UsuarioId", UsuarioId)
            );

            if (eliminados > 0)
            {
                if (hfLibroId.Value == libroId.ToString())
                {
                    LimpiarFormulario();
                }
                MostrarMensaje("Libro eliminado correctamente.", true);
            }
            else
            {
                MostrarMensaje("No se pudo eliminar el libro.", false);
            }

            CargarLibros();
        }
    }

    protected void btnCancelar_Click(object sender, EventArgs e)
    {
        LimpiarFormulario();
        lblMensaje.Visible = false;
    }

    protected void btnSalir_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        Response.Redirect("Default.aspx");
    }

    private void LimpiarFormulario()
    {
        hfLibroId.Value = string.Empty;
        txtTitulo.Text = string.Empty;
        txtMateria.Text = string.Empty;
        ddlGrado.SelectedIndex = 0;
        txtEditorial.Text = string.Empty;
        ddlEstado.SelectedIndex = 0;
        lblTituloForm.Text = "Agregar libro disponible";
        btnGuardar.Text = "Guardar libro";
        btnCancelar.Visible = false;
    }

    private void MostrarMensaje(string texto, bool exito)
    {
        lblMensaje.Text = Server.HtmlEncode(texto);
        lblMensaje.CssClass = exito ? "mensaje msg-ok" : "mensaje msg-error";
        lblMensaje.Visible = true;
    }
}

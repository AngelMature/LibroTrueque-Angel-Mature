using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Necesito : System.Web.UI.Page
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
            CargarNecesitados();
        }
    }

    private void CargarNecesitados()
    {
        DataTable dt = BD.Consultar(
            "SELECT Id, Titulo, Materia, Grado FROM LibrosNecesitados WHERE UsuarioId = @UsuarioId ORDER BY Id DESC",
            new SqlParameter("@UsuarioId", UsuarioId)
        );
        gvNecesito.DataSource = dt;
        gvNecesito.DataBind();
    }

    protected void btnAgregar_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        BD.Ejecutar(
            "INSERT INTO LibrosNecesitados (UsuarioId, Titulo, Materia, Grado) VALUES (@UsuarioId, @Titulo, @Materia, @Grado)",
            new SqlParameter("@UsuarioId", UsuarioId),
            new SqlParameter("@Titulo", txtTitulo.Text.Trim()),
            new SqlParameter("@Materia", txtMateria.Text.Trim()),
            new SqlParameter("@Grado", ddlGrado.SelectedValue)
        );

        txtTitulo.Text = string.Empty;
        txtMateria.Text = string.Empty;
        ddlGrado.SelectedIndex = 0;

        MostrarMensaje("Libro agregado a tu lista de buscados.", true);
        CargarNecesitados();
    }

    protected void gvNecesito_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "EliminarNecesito")
        {
            int id = Convert.ToInt32(e.CommandArgument);
            int filas = BD.Ejecutar(
                "DELETE FROM LibrosNecesitados WHERE Id = @Id AND UsuarioId = @UsuarioId",
                new SqlParameter("@Id", id),
                new SqlParameter("@UsuarioId", UsuarioId)
            );

            if (filas > 0)
                MostrarMensaje("Libro eliminado de tu lista.", true);
            else
                MostrarMensaje("No se pudo eliminar el registro.", false);

            CargarNecesitados();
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

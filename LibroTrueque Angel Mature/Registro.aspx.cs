using System;
using System.Data.SqlClient;

public partial class Registro : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UsuarioId"] != null)
        {
            Response.Redirect("Catalogo.aspx");
        }
    }

    protected void btnRegistrar_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        string nombre = txtNombre.Text.Trim();
        string correo = txtCorreo.Text.Trim().ToLower();
        string telefono = txtTelefono.Text.Trim();
        string contrasena = txtContrasena.Text;

        int existe = Convert.ToInt32(BD.Valor(
            "SELECT COUNT(*) FROM Usuarios WHERE Correo = @Correo",
            new SqlParameter("@Correo", correo)
        ));

        if (existe > 0)
        {
            MostrarMensaje("Ya existe una cuenta registrada con ese correo.");
            return;
        }

        BD.Ejecutar(
            "INSERT INTO Usuarios (Nombre, Correo, Telefono, Contrasena) VALUES (@Nombre, @Correo, @Telefono, @Contrasena)",
            new SqlParameter("@Nombre", nombre),
            new SqlParameter("@Correo", correo),
            new SqlParameter("@Telefono", telefono),
            new SqlParameter("@Contrasena", BD.Hash(contrasena))
        );

        Response.Redirect("Default.aspx?registrado=1");
    }

    private void MostrarMensaje(string texto)
    {
        lblMensaje.Text = Server.HtmlEncode(texto);
        lblMensaje.CssClass = "mensaje msg-error";
        lblMensaje.Visible = true;
    }
}

using System;
using System.Data;
using System.Data.SqlClient;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UsuarioId"] != null)
        {
            Response.Redirect("Catalogo.aspx");
            return;
        }

        if (!IsPostBack && Request.QueryString["registrado"] == "1")
        {
            MostrarMensaje("Cuenta creada correctamente. Ahora puedes iniciar sesión.", true);
        }
    }

    protected void btnIngresar_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        string correo = txtCorreo.Text.Trim().ToLower();
        string hash = BD.Hash(txtContrasena.Text);

        DataTable dt = BD.Consultar(
            "SELECT Id, Nombre FROM Usuarios WHERE Correo = @Correo AND Contrasena = @Contrasena",
            new SqlParameter("@Correo", correo),
            new SqlParameter("@Contrasena", hash)
        );

        if (dt.Rows.Count == 1)
        {
            Session["UsuarioId"] = Convert.ToInt32(dt.Rows[0]["Id"]);
            Session["UsuarioNombre"] = dt.Rows[0]["Nombre"].ToString();
            Response.Redirect("Catalogo.aspx");
        }
        else
        {
            MostrarMensaje("Correo o contraseña incorrectos.", false);
        }
    }

    private void MostrarMensaje(string texto, bool exito)
    {
        lblMensaje.Text = Server.HtmlEncode(texto);
        lblMensaje.CssClass = exito ? "mensaje msg-ok" : "mensaje msg-error";
        lblMensaje.Visible = true;
    }
}

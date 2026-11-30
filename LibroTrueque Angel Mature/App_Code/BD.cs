using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;

public class BD
{
    private static string Cadena()
    {
        return ConfigurationManager.ConnectionStrings["LibroTrueque"].ConnectionString;
    }

   
    public static DataTable Consultar(string sql, params SqlParameter[] parametros)
    {
        DataTable tabla = new DataTable();
        using (SqlConnection con = new SqlConnection(Cadena()))
        {
            SqlDataAdapter da = new SqlDataAdapter(sql, con);
            da.SelectCommand.Parameters.AddRange(parametros);
            da.Fill(tabla);
        }
        return tabla;
    }

 
    public static int Ejecutar(string sql, params SqlParameter[] parametros)
    {
        using (SqlConnection con = new SqlConnection(Cadena()))
        {
            SqlCommand cmd = new SqlCommand(sql, con);
            cmd.Parameters.AddRange(parametros);
            con.Open();
            return cmd.ExecuteNonQuery();
        }
    }

  
    public static object Valor(string sql, params SqlParameter[] parametros)
    {
        using (SqlConnection con = new SqlConnection(Cadena()))
        {
            SqlCommand cmd = new SqlCommand(sql, con);
            cmd.Parameters.AddRange(parametros);
            con.Open();
            return cmd.ExecuteScalar();
        }
    }

 
    public static string Hash(string texto)
    {
        using (SHA256 sha = SHA256.Create())
        {
            byte[] bytes = sha.ComputeHash(Encoding.UTF8.GetBytes(texto));
            StringBuilder sb = new StringBuilder();
            foreach (byte b in bytes)
            {
                sb.Append(b.ToString("x2"));
            }
            return sb.ToString();
        }
    }
}
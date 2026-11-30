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

    // Para los SELECT que devuelven varias filas
    public static DataTable Consultar(string sql, params SqlParameter[] parametros)
    {
        DataTable tabla = new DataTable();
        using (SqlConnection con = new SqlConnection(Cadena()))
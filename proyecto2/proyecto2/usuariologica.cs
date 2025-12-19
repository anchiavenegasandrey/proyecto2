using proyecto2;
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web;

public class UsuarioLogica
{
    public static DataTable Listar()
    {
        SqlDataAdapter da = new SqlDataAdapter("sp_ListarUsuarios", Conexion.cn);
        da.SelectCommand.CommandType = CommandType.StoredProcedure;
        DataTable dt = new DataTable();
        da.Fill(dt);
        return dt;
    }

    public static void Insertar(string usuario, string clave)
    {
        SqlCommand cmd = new SqlCommand("sp_InsertarUsuario", Conexion.cn);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Usuario", usuario);
        cmd.Parameters.AddWithValue("@Clave", clave);

        Conexion.cn.Open();
        cmd.ExecuteNonQuery();
        Conexion.cn.Close();
    }

    public static void Eliminar(int id)
    {
        SqlCommand cmd = new SqlCommand("sp_EliminarUsuario", Conexion.cn);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Id", id);

        Conexion.cn.Open();
        cmd.ExecuteNonQuery();
        Conexion.cn.Close();
    }

    public static void Modificar(int id, string usuario, string clave)
    {
        SqlCommand cmd = new SqlCommand("sp_ModificarUsuario", Conexion.cn);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Id", id);
        cmd.Parameters.AddWithValue("@Usuario", usuario);
        cmd.Parameters.AddWithValue("@Clave", clave);

        Conexion.cn.Open();
        cmd.ExecuteNonQuery();
        Conexion.cn.Close();
    }
}

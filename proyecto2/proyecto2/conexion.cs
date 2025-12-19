using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace proyecto2
{
public class Conexion
    {
        public static SqlConnection cn =
            new SqlConnection(ConfigurationManager.ConnectionStrings["cn"].ConnectionString);
    }

}
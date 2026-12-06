using System.Configuration;
using System.Data;
using System.Data.SqlClient;

/// <summary>
/// Central ADO.NET helper for the whole site.
/// Every call uses parameterised SqlCommand objects, which protects
/// the application against SQL injection.
/// </summary>
public static class DataHelper
{
    public static string ConnectionString
    {
        get { return ConfigurationManager.ConnectionStrings["IslandEscapeDb"].ConnectionString; }
    }

    /// <summary>Shorthand for building a SqlParameter.</summary>
    public static SqlParameter P(string name, object value)
    {
        return new SqlParameter(name, value ?? System.DBNull.Value);
    }

    /// <summary>Runs a SELECT and returns the rows as a DataTable.</summary>
    public static DataTable GetTable(string sql, params SqlParameter[] parameters)
    {
        using (SqlConnection cn = new SqlConnection(ConnectionString))
        using (SqlCommand cmd = new SqlCommand(sql, cn))
        {
            if (parameters != null) cmd.Parameters.AddRange(parameters);
            using (SqlDataAdapter da = new SqlDataAdapter(cmd))
            {
                DataTable table = new DataTable();
                da.Fill(table);
                return table;
            }
        }
    }

    /// <summary>Runs an INSERT / UPDATE / DELETE and returns the affected row count.</summary>
    public static int Execute(string sql, params SqlParameter[] parameters)
    {
        using (SqlConnection cn = new SqlConnection(ConnectionString))
        using (SqlCommand cmd = new SqlCommand(sql, cn))
        {
            if (parameters != null) cmd.Parameters.AddRange(parameters);
            cn.Open();
            return cmd.ExecuteNonQuery();
        }
    }

    /// <summary>Runs a query that returns a single value (COUNT, SUM, SCOPE_IDENTITY...).</summary>
    public static object Scalar(string sql, params SqlParameter[] parameters)
    {
        using (SqlConnection cn = new SqlConnection(ConnectionString))
        using (SqlCommand cmd = new SqlCommand(sql, cn))
        {
            if (parameters != null) cmd.Parameters.AddRange(parameters);
            cn.Open();
            return cmd.ExecuteScalar();
        }
    }
}

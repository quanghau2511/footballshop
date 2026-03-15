using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace FootballShop
{
    /// <summary>
    /// Class DataAccess - Các hàm thao tác với database sử dụng ADO.NET thuần
    /// </summary>
    public class DataAccess
    {
        private static readonly string ConnectionString = ConfigurationManager.ConnectionStrings["FootballShopDB"].ConnectionString;

        #region Constructor
        public DataAccess()
        {
        }
        #endregion

        #region Connection Methods
        /// <summary>
        /// Tạo SqlConnection từ connection string
        /// </summary>
        /// <returns>SqlConnection</returns>
        private SqlConnection GetConnection()
        {
            return new SqlConnection(ConnectionString);
        }

        /// <summary>
        /// Mở kết nối
        /// </summary>
        /// <param name="conn">SqlConnection</param>
        private void OpenConnection(SqlConnection conn)
        {
            if (conn.State == ConnectionState.Closed)
            {
                conn.Open();
            }
        }

        /// <summary>
        /// Đóng kết nối
        /// </summary>
        /// <param name="conn">SqlConnection</param>
        private void CloseConnection(SqlConnection conn)
        {
            if (conn.State == ConnectionState.Open)
            {
                conn.Close();
            }
        }
        #endregion

        #region ExecuteNonQuery
        /// <summary>
        /// Thực thi câu lệnh SQL không trả về dữ liệu (INSERT, UPDATE, DELETE)
        /// </summary>
        /// <param name="sql">Câu lệnh SQL</param>
        /// <returns>Số dòng bị ảnh hưởng</returns>
        public int ExecuteNonQuery(string sql)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    OpenConnection(conn);
                    return cmd.ExecuteNonQuery();
                }
            }
        }

        /// <summary>
        /// Thực thi câu lệnh SQL không trả về dữ liệu với tham số
        /// </summary>
        /// <param name="sql">Câu lệnh SQL</param>
        /// <param name="parameters">SqlParameter[]</param>
        /// <returns>Số dòng bị ảnh hưởng</returns>
        public int ExecuteNonQuery(string sql, SqlParameter[] parameters)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    if (parameters != null)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }
                    OpenConnection(conn);
                    return cmd.ExecuteNonQuery();
                }
            }
        }

        /// <summary>
        /// Thực thi stored procedure không trả về dữ liệu
        /// </summary>
        /// <param name="procName">Tên stored procedure</param>
        /// <param name="parameters">SqlParameter[]</param>
        /// <returns>Số dòng bị ảnh hưởng</returns>
        public int ExecuteProcedure(string procName, SqlParameter[] parameters = null)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(procName, conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    if (parameters != null)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }
                    OpenConnection(conn);
                    return cmd.ExecuteNonQuery();
                }
            }
        }
        #endregion

        #region ExecuteScalar
        /// <summary>
        /// Thực thi câu lệnh SQL và trả về giá trị đầu tiên
        /// </summary>
        /// <param name="sql">Câu lệnh SQL</param>
        /// <returns>Giá trị đầu tiên</returns>
        public object ExecuteScalar(string sql)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    OpenConnection(conn);
                    return cmd.ExecuteScalar();
                }
            }
        }

        /// <summary>
        /// Thực thi câu lệnh SQL với tham số và trả về giá trị đầu tiên
        /// </summary>
        /// <param name="sql">Câu lệnh SQL</param>
        /// <param name="parameters">SqlParameter[]</param>
        /// <returns>Giá trị đầu tiên</returns>
        public object ExecuteScalar(string sql, SqlParameter[] parameters)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    if (parameters != null)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }
                    OpenConnection(conn);
                    return cmd.ExecuteScalar();
                }
            }
        }

        /// <summary>
        /// Thực thi stored procedure và trả về giá trị đầu tiên
        /// </summary>
        /// <param name="procName">Tên stored procedure</param>
        /// <param name="parameters">SqlParameter[]</param>
        /// <returns>Giá trị đầu tiên</returns>
        public object ExecuteProcedureScalar(string procName, SqlParameter[] parameters = null)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(procName, conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    if (parameters != null)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }
                    OpenConnection(conn);
                    return cmd.ExecuteScalar();
                }
            }
        }
        #endregion

        #region GetDataTable
        /// <summary>
        /// Lấy DataTable từ câu lệnh SQL
        /// </summary>
        /// <param name="sql">Câu lệnh SQL</param>
        /// <returns>DataTable</returns>
        public DataTable GetDataTable(string sql)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        adapter.Fill(dt);
                        return dt;
                    }
                }
            }
        }

        /// <summary>
        /// Lấy DataTable từ câu lệnh SQL với tham số
        /// </summary>
        /// <param name="sql">Câu lệnh SQL</param>
        /// <param name="parameters">SqlParameter[]</param>
        /// <returns>DataTable</returns>
        public DataTable GetDataTable(string sql, SqlParameter[] parameters)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    if (parameters != null)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }
                    using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        adapter.Fill(dt);
                        return dt;
                    }
                }
            }
        }

        /// <summary>
        /// Lấy DataTable từ stored procedure
        /// </summary>
        /// <param name="procName">Tên stored procedure</param>
        /// <param name="parameters">SqlParameter[]</param>
        /// <returns>DataTable</returns>
        public DataTable GetDataTableFromProcedure(string procName, SqlParameter[] parameters = null)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(procName, conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    if (parameters != null)
                    {
                        cmd.Parameters.AddRange(parameters);
                    }
                    using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        adapter.Fill(dt);
                        return dt;
                    }
                }
            }
        }
        #endregion

        #region GetDataReader
        /// <summary>
        /// Lấy SqlDataReader từ câu lệnh SQL
        /// </summary>
        /// <param name="sql">Câu lệnh SQL</param>
        /// <returns>SqlDataReader</returns>
        public SqlDataReader GetDataReader(string sql)
        {
            SqlConnection conn = GetConnection();
            SqlCommand cmd = new SqlCommand(sql, conn);
            OpenConnection(conn);
            return cmd.ExecuteReader(CommandBehavior.CloseConnection);
        }

        /// <summary>
        /// Lấy SqlDataReader từ câu lệnh SQL với tham số
        /// </summary>
        /// <param name="sql">Câu lệnh SQL</param>
        /// <param name="parameters">SqlParameter[]</param>
        /// <returns>SqlDataReader</returns>
        public SqlDataReader GetDataReader(string sql, SqlParameter[] parameters)
        {
            SqlConnection conn = GetConnection();
            SqlCommand cmd = new SqlCommand(sql, conn);
            if (parameters != null)
            {
                cmd.Parameters.AddRange(parameters);
            }
            OpenConnection(conn);
            return cmd.ExecuteReader(CommandBehavior.CloseConnection);
        }
        #endregion

        #region GetDataSet
        /// <summary>
        /// Lấy DataSet từ câu lệnh SQL (để lấy nhiều bảng)
        /// </summary>
        /// <param name="sql">Câu lệnh SQL</param>
        /// <returns>DataSet</returns>
        public DataSet GetDataSet(string sql)
        {
            using (SqlConnection conn = GetConnection())
            {
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    {
                        DataSet ds = new DataSet();
                        adapter.Fill(ds);
                        return ds;
                    }
                }
            }
        }
        #endregion

        #region Parameter Helper Methods
        /// <summary>
        /// Tạo SqlParameter cho kiểu dữ liệu string
        /// </summary>
        /// <param name="name">Tên parameter</param>
        /// <param name="value">Giá trị</param>
        /// <returns>SqlParameter</returns>
        public SqlParameter CreateParameter(string name, string value)
        {
            return new SqlParameter(name, value ?? (object)DBNull.Value);
        }

        /// <summary>
        /// Tạo SqlParameter cho kiểu dữ liệu int
        /// </summary>
        /// <param name="name">Tên parameter</param>
        /// <param name="value">Giá trị</param>
        /// <returns>SqlParameter</returns>
        public SqlParameter CreateParameter(string name, int value)
        {
            return new SqlParameter(name, value);
        }

        /// <summary>
        /// Tạo SqlParameter cho kiểu dữ liệu decimal
        /// </summary>
        /// <param name="name">Tên parameter</param>
        /// <param name="value">Giá trị</param>
        /// <returns>SqlParameter</returns>
        public SqlParameter CreateParameter(string name, decimal value)
        {
            return new SqlParameter(name, value);
        }

        /// <summary>
        /// Tạo SqlParameter cho kiểu dữ liệu DateTime
        /// </summary>
        /// <param name="name">Tên parameter</param>
        /// <param name="value">Giá trị</param>
        /// <returns>SqlParameter</returns>
        public SqlParameter CreateParameter(string name, DateTime value)
        {
            return new SqlParameter(name, value);
        }

        /// <summary>
        /// Tạo SqlParameter cho kiểu dữ liệu bool
        /// </summary>
        /// <param name="name">Tên parameter</param>
        /// <param name="value">Giá trị</param>
        /// <returns>SqlParameter</returns>
        public SqlParameter CreateParameter(string name, bool value)
        {
            return new SqlParameter(name, value);
        }
        #endregion

        #region Utility Methods
        /// <summary>
        /// Kiểm tra kết nối database
        /// </summary>
        /// <returns>true nếu kết nối thành công</returns>
        public bool TestConnection()
        {
            try
            {
                using (SqlConnection conn = GetConnection())
                {
                    OpenConnection(conn);
                    return conn.State == ConnectionState.Open;
                }
            }
            catch
            {
                return false;
            }
        }

        /// <summary>
        /// Thoát khỏi chuỗi SQL để tránh SQL Injection
        /// </summary>
        /// <param name="input">Chuỗi đầu vào</param>
        /// <returns>Chuỗi đã được thoát</returns>
        public string EscapeSql(string input)
        {
            if (string.IsNullOrEmpty(input))
                return string.Empty;
            return input.Replace("'", "''");
        }
        #endregion
    }
}

package susheguanli;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.io.PrintWriter;

@WebServlet("/DeleteStudentServlet")
public class DeleteStudentServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/testdb?useSSL=false&serverTimezone=UTC";
    private static final String DB_USER = "root"; 
    private static final String DB_PASSWORD = "123456"; 

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String stuId = request.getParameter("stuId");
        if (stuId == null || stuId.trim().isEmpty()) {
            out.println("删除失败: 学号不能为空");
            return;
        }

        Connection conn = null;
        PreparedStatement pstmt = null;
        
        try {
            System.out.println("准备连接数据库: " + DB_URL);
            
            // 加载驱动
            Class.forName("com.mysql.jdbc.Driver");
            
            // 建立连接
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
            System.out.println("数据库连接成功！");
            
            // 打印SQL语句和参数
            String sql = "DELETE FROM student WHERE stu_id = ?";
            System.out.println("执行SQL: " + sql);
            System.out.println("参数值: " + stuId);
            
            // 执行删除
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, stuId);
            
            int rows = pstmt.executeUpdate();
            if (rows > 0) {
                out.println("删除成功: 学生信息已删除");
                System.out.println("成功删除 " + rows + " 条记录");
            } else {
                out.println("删除失败: 未找到该学号的学生信息");
                System.out.println("未找到匹配的学生记录，学号: " + stuId);
            }

        } catch (ClassNotFoundException e) {
            out.println("删除失败: 数据库驱动加载错误");
            System.err.println("驱动加载失败: " + e.getMessage());
            e.printStackTrace();
        } catch (SQLException e) {
            out.println("删除失败: 数据库操作错误");
            System.err.println("SQL异常: " + e.getMessage());
            System.err.println("SQL状态码: " + e.getSQLState());
            System.err.println("错误代码: " + e.getErrorCode());
            e.printStackTrace();
        } finally {
            // 确保资源关闭
            try {
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
                System.out.println("数据库连接已关闭");
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
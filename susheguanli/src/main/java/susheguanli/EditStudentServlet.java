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

@WebServlet("/EditStudentServlet")
public class EditStudentServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 获取表单提交的数据
        String stuId = request.getParameter("stuId");
        String stuName = request.getParameter("stuName");
        String gender = request.getParameter("gender");
        String grade = request.getParameter("grade");
        String college = request.getParameter("college");
        String major = request.getParameter("major");
        String dormitory = request.getParameter("dormitory");
        String phone = request.getParameter("phone");
        String status = request.getParameter("status");

        // 数据库连接信息
        String url = "jdbc:mysql://localhost:3306/testdb";
        String username = "root";
        String password = "123456";
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            // 加载数据库驱动
            Class.forName("com.mysql.jdbc.Driver");
            // 建立数据库连接
            conn = DriverManager.getConnection(url, username, password);
            // 执行更新操作的 SQL 语句
            String sql = "UPDATE student SET stu_name = ?, gender = ?, grade = ?, college = ?, major = ?, dormitory = ?, phone = ?, status = ? WHERE stu_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, stuName);
            pstmt.setString(2, gender);
            pstmt.setString(3, grade);
            pstmt.setString(4, college);
            pstmt.setString(5, major);
            pstmt.setString(6, dormitory);
            pstmt.setString(7, phone);
            pstmt.setString(8, status);
            pstmt.setString(9, stuId);

            int affectedRows = pstmt.executeUpdate();
            if (affectedRows > 0) {
                // 更新成功，重定向回学生信息列表页面
                response.sendRedirect("studentInfo.jsp");
            } else {
                // 更新失败，返回错误提示
                response.getWriter().write("更新学生信息失败，请重试！");
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            response.getWriter().write("数据库操作错误：" + e.getMessage());
        } finally {
            // 关闭数据库资源
            try {
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
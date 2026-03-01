package susheguanli;


import susheguanli.Student;
import susheguanli.DBUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/studentList")
public class StudentListServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Student> studentList = new ArrayList<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT stu_id, stu_name, gender, grade, college, major, dormitory, phone, status FROM student";
            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();

            while (rs.next()) {
                Student stu = new Student();
                stu.setStuId(rs.getString("stu_id"));
                stu.setStuName(rs.getString("stu_name"));
                stu.setGender(rs.getString("gender"));
                stu.setGrade(rs.getString("grade"));
                stu.setCollege(rs.getString("college"));
                stu.setMajor(rs.getString("major"));
                stu.setDormitory(rs.getString("dormitory"));
                stu.setPhone(rs.getString("phone"));
                stu.setStatus(rs.getString("status"));
                studentList.add(stu);
            }

            // 数据存入请求域，转发到 JSP
            request.setAttribute("studentList", studentList);
            request.getRequestDispatcher("studentInfo.jsp").forward(request, response);

        } catch (SQLException e) {
            e.printStackTrace();
            // 可跳转错误页，这里简单打印
            response.getWriter().println("数据库查询异常：" + e.getMessage());
        } finally {
            DBUtil.close(conn);
            // 若用了其他资源（如 Statement、ResultSet），也需关闭
            if (pstmt != null) { try { pstmt.close(); } catch (SQLException e) { e.printStackTrace(); } }
            if (rs != null) { try { rs.close(); } catch (SQLException e) { e.printStackTrace(); } }
        }
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
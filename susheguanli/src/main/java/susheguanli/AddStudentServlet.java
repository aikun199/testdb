package susheguanli;
//添加
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddStudentServlet")
public class AddStudentServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/testdb?useSSL=false&serverTimezone=UTC";
    private static final String DB_USER = "root"; 
    private static final String DB_PASSWORD = "123456"; 

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        System.out.println("收到添加学生请求");

        try {
            // 直接从请求参数获取数据
            String stuId = request.getParameter("stuId");
            String stuName = request.getParameter("stuName");
            String gender = request.getParameter("gender");
            String grade = request.getParameter("grade");
            String college = request.getParameter("college");
            String major = request.getParameter("major");
            String dormitory = request.getParameter("dormitory");
            String phone = request.getParameter("phone");
            String status = request.getParameter("status");

            // 验证必要参数
            if (stuId == null || stuName == null) {
                out.println("添加失败: 学号和姓名不能为空");
                return;
            }

            // JDBC插入逻辑
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
                 PreparedStatement pstmt = conn.prepareStatement(
                     "INSERT INTO student (stu_id, stu_name, gender, grade, college, major, dormitory, phone, status) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)"
                 )) {
                
                pstmt.setString(1, stuId);
                pstmt.setString(2, stuName);
                pstmt.setString(3, gender);
                pstmt.setString(4, grade);
                pstmt.setString(5, college);
                pstmt.setString(6, major);
                pstmt.setString(7, dormitory);
                pstmt.setString(8, phone);
                pstmt.setString(9, status);

                int rows = pstmt.executeUpdate();
                if (rows > 0) {
                    System.out.println("成功插入学生记录，学号: " + stuId);
                    out.println("学生信息添加成功！");
                    response.sendRedirect("studentInfo.jsp");
                } else {
                    System.out.println("插入失败，未影响任何记录");
                    out.println("添加失败，请检查数据是否完整或学号已存在！");
                }
            } catch (SQLException e) {
                System.err.println("SQL异常: " + e.getMessage());
                e.printStackTrace();
                // 检查是否是唯一约束冲突（学号重复）
                if (e.getMessage().contains("Duplicate entry")) {
                    out.println("添加失败: 学号已存在！");
                } else {
                    out.println("数据库错误：" + e.getMessage());
                }
            }
        } catch (Exception e) {
            System.err.println("未知异常: " + e.getMessage());
            e.printStackTrace();
            out.println("未知错误：" + e.getMessage());
        }
    }
}
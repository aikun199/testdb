package susheguanli;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

@WebServlet("/UpdateEmployeeServlet")
public class UpdateEmployeeServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        // 获取表单数据
        String empId = request.getParameter("empId");
        String empName = request.getParameter("empName");
        String gender = request.getParameter("gender");
        int age = Integer.parseInt(request.getParameter("age"));
        String managedBuilding = request.getParameter("managedBuilding");

        // 执行数据库更新操作
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            String sql = "UPDATE employee SET " +
                         "emp_name = ?, " +
                         "gender = ?, " +
                         "age = ?, " +
                         "managed_building = ? " +
                         "WHERE emp_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, empName);
            pstmt.setString(2, gender);
            pstmt.setInt(3, age);
            pstmt.setString(4, managedBuilding);
            pstmt.setString(5, empId);

            int affectedRows = pstmt.executeUpdate();
            if (affectedRows > 0) {
                // 更新成功，重定向回职工列表页
                response.sendRedirect(request.getContextPath() + "/employeeInfo.jsp");
            } else {
                // 更新失败
                request.setAttribute("errorMsg", "更新失败，请重试");
                request.getRequestDispatcher("editEmployee.jsp?empId=" + empId).forward(request, response);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMsg", "数据库错误：" + e.getMessage());
            request.getRequestDispatcher("editEmployee.jsp?empId=" + empId).forward(request, response);
        } finally {
            // 关闭资源
            if (pstmt != null) try { pstmt.close(); } catch (SQLException e) { }
            if (conn != null) try { conn.close(); } catch (SQLException e) { }
        }
    }
}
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

@WebServlet("/DeleteEmployeeServlet")
public class DeleteEmployeeServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        
        // 获取要删除的职工号
        String empId = request.getParameter("empId");
        
        // 执行数据库删除操作
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection(); // DBUtil 需实现数据库连接
            String sql = "DELETE FROM employee WHERE emp_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, empId);
            
            int affectedRows = pstmt.executeUpdate();
            if (affectedRows > 0) {
                // 删除成功，重定向回职工列表页
                response.sendRedirect(request.getContextPath() + "/employeeInfo.jsp");
            } else {
                // 删除失败（如数据不存在）
                request.setAttribute("errorMsg", "删除失败，该职工信息可能已被删除");
                request.getRequestDispatcher("employeeInfo.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMsg", "数据库错误：" + e.getMessage());
            request.getRequestDispatcher("employeeInfo.jsp").forward(request, response);
        } finally {
            // 关闭资源
            if (pstmt != null) try { pstmt.close(); } catch (SQLException e) { }
            if (conn != null) try { conn.close(); } catch (SQLException e) { }
        }
    }
}
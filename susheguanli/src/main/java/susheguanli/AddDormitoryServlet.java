package susheguanli;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddDormitoryServlet")
public class AddDormitoryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 获取参数
        String buildingName = request.getParameter("building_name");
        String buildingNoStr = request.getParameter("building_no");
        String roomNo = request.getParameter("room_no");
        String floorStr = request.getParameter("floor");
        String type = request.getParameter("type");
        String capacityStr = request.getParameter("capacity");
        String occupiedStr = request.getParameter("occupied");
        String status = request.getParameter("status");

        // 基础校验
        if (buildingName == null || buildingNoStr == null) {
            response.sendRedirect("success.jsp?msg=参数错误");
            return;
        }

        // 转换数字参数
        int buildingNo, floor, capacity, occupied;
        try {
            buildingNo = Integer.parseInt(buildingNoStr);
            floor = Integer.parseInt(floorStr);
            capacity = Integer.parseInt(capacityStr);
            occupied = Integer.parseInt(occupiedStr);
        } catch (NumberFormatException e) {
            response.sendRedirect("success.jsp?msg=数字格式错误");
            return;
        }

        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            conn = DBUtil.getConnection();
            if (conn == null) {
                response.sendRedirect("success.jsp?msg=数据库连接失败");
                return;
            }

            // SQL语句（移除id字段，数据库自动生成）
            String sql = "INSERT INTO dormitory (" +
                         "building_name, building_no, room_no, floor, " +
                         "type, capacity, occupied, status, create_time" +
                         ") VALUES (?, ?, ?, ?, ?, ?, ?, ?, NOW())";

            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, buildingName);
            pstmt.setInt(2, buildingNo);
            pstmt.setString(3, roomNo);
            pstmt.setInt(4, floor);
            pstmt.setString(5, type);
            pstmt.setInt(6, capacity);
            pstmt.setInt(7, occupied);
            pstmt.setString(8, status);

            pstmt.executeUpdate();
            response.sendRedirect("success.jsp?msg=新增成功");

        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("success.jsp?msg=数据库错误：" + e.getMessage());
        } finally {
            try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.sendRedirect("success.jsp?msg=不支持GET请求");
    }
}
package susheguanli;  

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateDormitoryServlet")  
public class UpdateDormitoryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        System.out.println("UpdateDormitoryServlet 已收到请求！");
        
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 获取表单参数（新增type、capacity等字段）
        String id = request.getParameter("id");
        String buildingName = request.getParameter("building_name");
        String buildingNoStr = request.getParameter("building_no");
        String roomNo = request.getParameter("room_no");
        String floorStr = request.getParameter("floor");  // 新增：楼层
        String type = request.getParameter("type");       // 新增：类型
        String capacityStr = request.getParameter("capacity");  // 新增：容量
        String occupiedStr = request.getParameter("occupied");  // 已入住人数
        String status = request.getParameter("status");   // 状态
        String remark = request.getParameter("remark");   // 备注
        String pages = request.getParameter("pages");

        // 简单校验参数（确保必填字段不为空）
        if (id == null || buildingName == null || buildingNoStr == null || 
            floorStr == null || type == null || capacityStr == null || occupiedStr == null || status == null) {
            response.sendRedirect("success.jsp?module=dormitory&pages=" + pages + "&msg=参数不完整");
            return;
        }

        // 转换数字参数（处理可能的格式错误）
        int buildingNo, floor, capacity, occupied;
        try {
            buildingNo = Integer.parseInt(buildingNoStr);
            floor = Integer.parseInt(floorStr);
            capacity = Integer.parseInt(capacityStr);
            occupied = Integer.parseInt(occupiedStr);
        } catch (NumberFormatException e) {
            response.sendRedirect("success.jsp?module=dormitory&pages=" + pages + "&msg=数字格式错误");
            return;
        }

        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            conn = DBUtil.getConnection();
            if (conn == null) {
                response.sendRedirect("success.jsp?module=dormitory&pages=" + pages + "&msg=数据库连接失败");
                return;
            }

            // SQL语句：新增type、capacity等字段的更新逻辑
            String sql = "UPDATE dormitory SET " +
                         "building_name=?, " +
                         "building_no=?, " +
                         "room_no=?, " +
                         "floor=?, " +          // 新增字段
                         "type=?, " +           // 新增字段
                         "capacity=?, " +       // 新增字段
                         "occupied=?, " +
                         "status=?, " +
                         "remark=? " +
                         "WHERE id=?";

            pstmt = conn.prepareStatement(sql);
            // 设置参数（顺序与SQL语句中的?对应）
            pstmt.setString(1, buildingName);   // 1. 宿舍楼名称
            pstmt.setInt(2, buildingNo);        // 2. 楼栋号
            pstmt.setString(3, roomNo);         // 3. 房间号
            pstmt.setInt(4, floor);             // 4. 楼层（新增）
            pstmt.setString(5, type);           // 5. 类型（新增）
            pstmt.setInt(6, capacity);          // 6. 容量（新增）
            pstmt.setInt(7, occupied);          // 7. 已入住人数
            pstmt.setString(8, status);         // 8. 状态
            pstmt.setString(9, remark);         // 9. 备注（允许为null）
            pstmt.setString(10, id);            // 10. 主键ID

            int rows = pstmt.executeUpdate();
            String msg = rows > 0 ? "修改成功" : "修改失败：未找到记录";
            response.sendRedirect("success.jsp?module=dormitory&pages=" + pages + "&msg=" + msg);

        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("success.jsp?module=dormitory&pages=" + pages + "&msg=数据库错误：" + e.getMessage());
        } finally {
            try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.sendRedirect("success.jsp?module=dormitory&msg=不支持GET请求");
    }
}
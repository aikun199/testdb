<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*,susheguanli.DBUtil" %>
<%
    // 设置编码
    request.setCharacterEncoding("UTF-8");
    
    // 获取表单数据
    String id = request.getParameter("id");
    String status = request.getParameter("status");
    String remark = request.getParameter("remark");
    
    // 验证参数
    if (id == null || id.isEmpty() || status == null || status.isEmpty()) {
        out.println("<script>alert('参数错误！'); history.back();</script>");
        return;
    }
    
    Connection conn = null;
    PreparedStatement pstmt = null;
    
    try {
        conn = DBUtil.getConnection();
        
        // 根据状态决定是否更新完成时间
        String sql;
        if ("已完成".equals(status)) {
            // 如果是已完成状态，同时更新完成时间
            sql = "UPDATE repair SET status = ?, remark = ?, complete_time = NOW() WHERE id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, status);
            pstmt.setString(2, remark);
            pstmt.setString(3, id);
        } else {
            // 其他状态只更新状态和备注
            sql = "UPDATE repair SET status = ?, remark = ?, complete_time = NULL WHERE id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, status);
            pstmt.setString(2, remark);
            pstmt.setString(3, id);
        }
        
        // 执行更新
        int rows = pstmt.executeUpdate();
        if (rows > 0) {
            out.println("<script>alert('处理成功！'); window.location.href='WarrantyDetail.jsp?id=" + id + "';</script>");
        } else {
            out.println("<script>alert('处理失败！'); history.back();</script>");
        }
    } catch (SQLException e) {
        e.printStackTrace();
        out.println("<script>alert('数据库错误：" + e.getMessage() + "'); history.back();</script>");
    } finally {
        try {
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
%>
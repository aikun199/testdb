<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*,susheguanli.DBUtil" %>
<%
    // 设置编码，防止中文乱码
    request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");

    // 获取表单提交的报修数据
    String repairNo = request.getParameter("repairNo");       // 报修单号
    String buildingNoStr = request.getParameter("buildingNo"); // 宿舍楼栋号
    String roomNo = request.getParameter("roomNo");         // 房间号
    String reporter = request.getParameter("reporter");     // 报修人
    String content = request.getParameter("content");       // 报修内容

    // 验证必填字段
    if (repairNo == null || repairNo.trim().isEmpty() ||
        buildingNoStr == null || buildingNoStr.trim().isEmpty() ||
        roomNo == null || roomNo.trim().isEmpty() ||
        reporter == null || reporter.trim().isEmpty() ||
        content == null || content.trim().isEmpty()) {
        out.println("<script>alert('请填写所有必填字段！'); history.back();</script>");
        return;
    }

    int buildingNo;
    try {
        buildingNo = Integer.parseInt(buildingNoStr); // 转换楼栋号为整数
    } catch (NumberFormatException e) {
        out.println("<script>alert('楼栋号必须是数字！'); history.back();</script>");
        return;
    }

    // 连接数据库并保存数据
    Connection conn = null;
    PreparedStatement pstmt = null;
    try {
        conn = DBUtil.getConnection();
        // SQL插入语句（向repair表插入数据）
        String sql = "INSERT INTO repair " +
                     "(repair_no, building_no, room_no, reporter, content, status, create_time) " +
                     "VALUES (?, ?, ?, ?, ?, '待处理', NOW())";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, repairNo);       // 报修单号
        pstmt.setInt(2, buildingNo);       // 楼栋号
        pstmt.setString(3, roomNo);         // 房间号
        pstmt.setString(4, reporter);       // 报修人
        pstmt.setString(5, content);        // 报修内容

        // 执行插入
        pstmt.executeUpdate();
        // 提交成功后跳转到报修管理列表页
        out.println("<script>alert('报修提交成功！'); window.location.href='RepairManagement.jsp';</script>");
    } catch (SQLException e) {
        e.printStackTrace();
        // 数据库错误提示（如报修单号重复等）
        out.println("<script>alert('提交失败：" + e.getMessage() + "'); history.back();</script>");
    } finally {
        // 关闭数据库连接
        try {
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
%>
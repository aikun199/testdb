<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%
    // 核心：设置POST请求编码为UTF-8，解决提交中文乱码
    response.setCharacterEncoding("UTF-8");
    request.setCharacterEncoding("UTF-8");
    response.setContentType("text/html;charset=UTF-8");
    
    // 获取表单数据
    String repairId = request.getParameter("id");
    String repairNo = request.getParameter("repairNo");
    int buildingNo = Integer.parseInt(request.getParameter("buildingNo"));
    String roomNo = request.getParameter("roomNo");
    String content = request.getParameter("content");
    String reporter = request.getParameter("reporter");
    String status = request.getParameter("status");

    // 数据库配置（URL含UTF-8编码）
    String dbName = "testdb";
    String dbUser = "root";
    String dbPass = "123456";
    String dbPort = "3306";
    String url = String.format(
        "jdbc:mysql://localhost:%s/%s?useSSL=false&useUnicode=true&characterEncoding=UTF-8&characterSetResults=UTF-8",
        dbPort, dbName
    );

    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn = DriverManager.getConnection(url, dbUser, dbPass);
        String sql = "UPDATE repair SET repair_no=?, building_no=?, room_no=?, content=?, reporter=?, status=? WHERE id=?";
        PreparedStatement pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, repairNo);
        pstmt.setInt(2, buildingNo);
        pstmt.setString(3, roomNo);
        pstmt.setString(4, content);
        pstmt.setString(5, reporter);
        pstmt.setString(6, status);
        pstmt.setString(7, repairId);
        pstmt.executeUpdate();

        // 保存成功，返回列表
        out.println("<script>alert('修改报修单成功！');window.location.href='RepairManagement.jsp';</script>");
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
        out.println("<script>alert('修改失败：" + e.getMessage() + "');window.history.back();</script>");
    }
%>
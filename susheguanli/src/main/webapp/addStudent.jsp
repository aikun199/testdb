<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>

<%
response.setContentType("application/json");
response.setCharacterEncoding("UTF-8");

// 获取参数并验证
String stuId = request.getParameter("stuId");
String stuName = request.getParameter("stuName");
String gender = request.getParameter("gender");
String grade = request.getParameter("grade");
String college = request.getParameter("college");
String major = request.getParameter("major");
String dormitory = request.getParameter("dormitory");
String phone = request.getParameter("phone");
String status = request.getParameter("status");

// 参数验证
if (stuId == null || stuId.trim().isEmpty()) {
    out.println("{\"success\": false, \"message\": \"学号不能为空\"}");
    return;
}

// 数据库操作
Connection conn = null;
PreparedStatement pstmt = null;

try {
    Class.forName("com.mysql.jdbc.Driver");
    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/testdb", "root", "123456");
    
    String sql = "INSERT INTO student (stu_id, stu_name, gender, grade, college, major, dormitory, phone, status) " +
                 "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
    pstmt = conn.prepareStatement(sql);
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
        out.println("{\"success\": true, \"message\": \"添加成功\"}");
    } else {
        out.println("{\"success\": false, \"message\": \"添加失败\"}");
    }
} catch (Exception e) {
    out.println("{\"success\": false, \"message\": \"数据库错误：" + e.getMessage() + "\"}");
} finally {
    try {
        if (pstmt != null) pstmt.close();
        if (conn != null) conn.close();
    } catch (SQLException e) {
        e.printStackTrace();
    }
}
%>
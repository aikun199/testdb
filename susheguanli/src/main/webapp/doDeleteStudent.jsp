<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>删除结果</title>
    <style>
        body { font-family: Arial, sans-serif; text-align: center; margin-top: 50px; }
        .success { color: green; font-weight: bold; }
        .error { color: red; font-weight: bold; }
        a { color: #007bff; }
    </style>
</head>
<body>
<%
    String stuId = request.getParameter("stuId");
    if (stuId == null || stuId.trim().isEmpty()) {
%>
    <p class="error">错误：未提供学生ID</p>
    <a href="studentInfo.jsp">返回学生列表</a>
<%
        return;
    }
    
    Connection conn = null;
    PreparedStatement pstmt = null;
    try {
        Class.forName("com.mysql.jdbc.Driver");
        conn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/testdb",
            "root", "123456");
            
        // 执行删除操作
        String sql = "DELETE FROM student WHERE stu_id = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, stuId);
        int rows = pstmt.executeUpdate();
        
        if (rows > 0) {
%>
            <p class="success">✅ 学生信息已成功删除！</p>
            <a href="studentInfo.jsp">返回学生列表</a>
<%
        } else {
%>
            <p class="error">错误：未找到学号为 <%= stuId %> 的学生</p>
            <a href="studentInfo.jsp">返回学生列表</a>
<%
        }
    } catch (Exception e) {
        e.printStackTrace();
%>
    <p class="error">数据库错误：<%= e.getMessage() %></p>
    <a href="studentInfo.jsp">返回学生列表</a>
<%
    } finally {
        try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
        try { if (conn != null) conn.close(); } catch (Exception e) {}
    }
%>
</body>
</html>
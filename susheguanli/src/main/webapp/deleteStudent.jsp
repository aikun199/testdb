<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>删除学生信息</title>
    <style>
        body { font-family: Arial, sans-serif; }
        .container { width: 500px; margin: 50px auto; padding: 20px; border: 1px solid #ddd; border-radius: 5px; }
        .warning { color: red; font-weight: bold; }
        .btn { padding: 8px 15px; margin: 5px; cursor: pointer; border-radius: 4px; }
        .btn-confirm { background-color: #d9534f; color: white; border: none; }
        .btn-cancel { background-color: #f0f0f0; color: #333; border: 1px solid #ccc; }
    </style>
</head>
<body>
<div class="container">
    <h3 class="warning">⚠️ 确认删除</h3>
    <p>您确定要删除以下学生的信息吗？此操作不可撤销。</p>
    
    <%
        String stuId = request.getParameter("stuId");
        if (stuId == null || stuId.trim().isEmpty()) {
    %>
        <p class="warning">错误：未提供学生ID</p>
        <a href="studentInfo.jsp" class="btn btn-cancel">返回</a>
    <%
            return;
        }
        
        // 查询学生信息用于显示
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/testdb",
                "root", "123456");
                
            String sql = "SELECT * FROM student WHERE stu_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, stuId);
            rs = pstmt.executeQuery();
            
            if (rs.next()) {
    %>
        <table border="1" width="100%">
            <tr>
                <th>学号</th>
                <th>姓名</th>
                <th>性别</th>
                <th>学院</th>
            </tr>
            <tr>
                <td><%= rs.getString("stu_id") %></td>
                <td><%= rs.getString("stu_name") %></td>
                <td><%= rs.getString("gender") %></td>
                <td><%= rs.getString("college") %></td>
            </tr>
        </table>
        
        <form action="doDeleteStudent.jsp" method="post">
            <input type="hidden" name="stuId" value="<%= stuId %>">
            <div style="text-align: center; margin-top: 20px;">
                <button type="submit" class="btn btn-confirm">确认删除</button>
                <a href="studentInfo.jsp" class="btn btn-cancel">取消</a>
            </div>
        </form>
    <%
            } else {
    %>
        <p class="warning">错误：未找到学号为 <%= stuId %> 的学生</p>
        <a href="studentInfo.jsp" class="btn btn-cancel">返回</a>
    <%
            }
        } catch (Exception e) {
            e.printStackTrace();
    %>
        <p class="warning">数据库错误：<%= e.getMessage() %></p>
        <a href="studentInfo.jsp" class="btn btn-cancel">返回</a>
    <%
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    %>
</div>
</body>
</html>
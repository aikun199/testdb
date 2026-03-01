<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>注销</title>
</head>
<body>
    <% 
        // 简单实现：销毁 Session（如果有）
        session.invalidate(); 
        response.sendRedirect("login.jsp"); // 重定向到登录页（需补充登录逻辑）
    %>
</body>
</html>
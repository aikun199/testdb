<%@ page contentType="text/html;charset=UTF-8" language="java" import="java.sql.*,susheguanli.DBUtil,susheguanli.User" %>
<%
    request.setCharacterEncoding("UTF-8");
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    String confirmPassword = request.getParameter("confirmPassword");
    
    // 表单验证
    if (username == null || username.trim().isEmpty()) {
        response.sendRedirect("register.jsp?error=用户名不能为空");
        return;
    }
    
    if (password == null || password.trim().isEmpty()) {
        response.sendRedirect("register.jsp?error=密码不能为空");
        return;
    }
    
    if (!password.equals(confirmPassword)) {
        response.sendRedirect("register.jsp?error=两次输入的密码不一致");
        return;
    }
    
    // 检查用户名是否已存在
    boolean userExists = false;
    try (Connection conn = DBUtil.getConnection();
         PreparedStatement pstmt = conn.prepareStatement("SELECT * FROM user WHERE username = ?")) {
        
        pstmt.setString(1, username);
        try (ResultSet rs = pstmt.executeQuery()) {
            if (rs.next()) {
                userExists = true;
            }
        }
    } catch (SQLException e) {
        e.printStackTrace();
        response.sendRedirect("register.jsp?error=数据库错误，请稍后再试");
        return;
    }
    
    if (userExists) {
        response.sendRedirect("register.jsp?error=用户名已存在，请选择其他用户名");
        return;
    }
    
    // 插入新用户
    try (Connection conn = DBUtil.getConnection();
         PreparedStatement pstmt = conn.prepareStatement("INSERT INTO user (username, password) VALUES (?, ?)")) {
        
        pstmt.setString(1, username);
        pstmt.setString(2, password);
        pstmt.executeUpdate();
        
        // 注册成功，跳转到登录页面
        response.sendRedirect("login.jsp?msg=注册成功，请登录");
    } catch (SQLException e) {
        e.printStackTrace();
        response.sendRedirect("register.jsp?error=注册失败，请稍后再试");
    }
%>
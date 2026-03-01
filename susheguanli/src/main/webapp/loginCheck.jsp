<%@ page contentType="text/html;charset=UTF-8" language="java" 
    import="java.sql.*,susheguanli.DBUtil,java.net.URLEncoder" %>
<%
    request.setCharacterEncoding("UTF-8");
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    String role = null; // 存储用户角色（system：系统管理员；dorm：宿舍管理员）
    boolean loginSuccess = false;

    // 非空验证（防止空指针）
    if (username == null || username.trim().isEmpty() || 
        password == null || password.trim().isEmpty()) {
        response.sendRedirect("login.jsp?error=" + URLEncoder.encode("用户名或密码不能为空", "UTF-8"));
        return;
    }

    try (Connection conn = DBUtil.getConnection()) {
        if (conn == null) {
            response.sendRedirect("login.jsp?error=" + URLEncoder.encode("数据库连接失败", "UTF-8"));
            return;
        }

        // 查询用户信息（包含角色）
        String sql = "SELECT role FROM user WHERE username = ? AND password = ?";
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, username.trim());
            pstmt.setString(2, password.trim());

            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    role = rs.getString("role"); // 获取角色字段（必须与数据库字段一致）
                    loginSuccess = true;
                }
            }
        }
    } catch (SQLException e) {
        e.printStackTrace();
        response.sendRedirect("login.jsp?error=" + URLEncoder.encode("登录失败：系统异常", "UTF-8"));
        return;
    }

    // 登录成功：存储角色到session，用于后续权限判断
    if (loginSuccess) {
        session.setAttribute("username", username.trim());
        session.setAttribute("role", role); // 关键：存入角色（system/dorm）
        // 统一跳转首页，后续页面通过role判断权限
        response.sendRedirect("success.jsp");
    } else {
        // 登录失败：返回登录页提示
        response.sendRedirect("login.jsp?error=" + URLEncoder.encode("用户名或密码错误", "UTF-8"));
    }
%>
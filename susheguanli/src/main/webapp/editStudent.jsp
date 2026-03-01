<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>编辑学生信息</title>
    <style>
        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            border: 1px solid #000;
            padding: 8px;
            text-align: center;
        }

        th {
            background-color: #f2f2f2;
        }

        .form-group {
            margin-bottom: 15px;
        }

        .form-group label {
            display: inline-block;
            width: 80px;
            text-align: right;
            margin-right: 10px;
        }

        .form-group input,
        .form-group select {
            width: 200px;
            padding: 6px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        .btn {
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            background-color: #007bff;
            color: #fff;
            cursor: pointer;
        }
    </style>
</head>
<body>
<h2>大学生宿舍管理系统 - 编辑学生信息</h2>
<%
    // 获取要编辑的学生学号
    String stuId = request.getParameter("stuId");
    if (stuId == null || "".equals(stuId.trim())) {
%>
    <p>未获取到有效的学生学号，无法编辑！</p>
    <a href="studentInfo.jsp">返回学生信息列表</a>
<%
        return;
    }

    // 数据库连接信息
    String url = "jdbc:mysql://localhost:3306/testdb";
    String username = "root";
    String password = "123456";
    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    try {
        // 加载数据库驱动
        Class.forName("com.mysql.jdbc.Driver");
        // 建立数据库连接
        conn = DriverManager.getConnection(url, username, password);
        // 查询要编辑的学生信息
        String sql = "SELECT * FROM student WHERE stu_id = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, stuId);
        rs = pstmt.executeQuery();
        if (rs.next()) {
%>
<form action="EditStudentServlet" method="post">
    <!-- 隐藏学号字段，用于标识要更新的学生 -->
    <input type="hidden" name="stuId" value="<%= rs.getString("stu_id") %>">
    <div class="form-group">
        <label for="stuName">姓名：</label>
        <input type="text" id="stuName" name="stuName" value="<%= rs.getString("stu_name") %>" required>
    </div>
    <div class="form-group">
        <label for="gender">性别：</label>
        <select id="gender" name="gender" required>
            <option value="男" <%= "男".equals(rs.getString("gender")) ? "selected" : "" %>>男</option>
            <option value="女" <%= "女".equals(rs.getString("gender")) ? "selected" : "" %>>女</option>
        </select>
    </div>
    <div class="form-group">
        <label for="grade">年级：</label>
        <input type="text" id="grade" name="grade" value="<%= rs.getString("grade") %>" required>
    </div>
    <div class="form-group">
        <label for="college">学院：</label>
        <input type="text" id="college" name="college" value="<%= rs.getString("college") %>" required>
    </div>
    <div class="form-group">
        <label for="major">专业：</label>
        <input type="text" id="major" name="major" value="<%= rs.getString("major") %>" required>
    </div>
    <div class="form-group">
        <label for="dormitory">宿舍号：</label>
        <input type="text" id="dormitory" name="dormitory" value="<%= rs.getString("dormitory") %>" required>
    </div>
    <div class="form-group">
        <label for="phone">电话：</label>
        <input type="text" id="phone" name="phone" value="<%= rs.getString("phone") %>" required>
    </div>
    <div class="form-group">
        <label for="status">状态：</label>
        <input type="text" id="status" name="status" value="<%= rs.getString("status") %>" required>
    </div>
    <button type="submit" class="btn">提交修改</button>
    <a href="studentInfo.jsp" class="btn" style="background-color: #6c757d;">取消</a>
</form>
<%
        } else {
%>
    <p>未找到学号为 <%= stuId %> 的学生信息！</p>
    <a href="studentInfo.jsp">返回学生信息列表</a>
<%
        }
    } catch (ClassNotFoundException e) {
        e.printStackTrace();
%>
    <p>数据库驱动加载错误：<%= e.getMessage() %></p>
    <a href="studentInfo.jsp">返回学生信息列表</a>
<%
    } catch (SQLException e) {
        e.printStackTrace();
%>
    <p>数据库操作错误：<%= e.getMessage() %></p>
    <a href="studentInfo.jsp">返回学生信息列表</a>
<%
    } finally {
        // 关闭数据库资源
        try {
            if (rs != null) rs.close();
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
%>
</body>
</html>s
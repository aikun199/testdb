<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%
    // 1. 仅保留基础编码配置（无需额外转换）
    response.setCharacterEncoding("UTF-8");
    request.setCharacterEncoding("UTF-8");
    response.setContentType("text/html;charset=UTF-8");
    
    String repairId = request.getParameter("id");
    if (repairId == null || repairId.isEmpty()) {
        out.println("<script>alert('报修单ID不能为空！');window.location.href='RepairManagement.jsp';</script>");
        return;
    }

    // 数据库配置（保留UTF-8编码，移除多余的characterSetResults）
    String dbName = "testdb";
    String dbUser = "root";
    String dbPass = "123456";
    String dbPort = "3306";
    String url = String.format(
        "jdbc:mysql://localhost:%s/%s?useSSL=false&useUnicode=true&characterEncoding=UTF-8",
        dbPort, dbName
    );

    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    String repairNo = "";
    int buildingNo = 0;
    String roomNo = "";
    String content = "";
    String reporter = "";
    String status = "";

    try {
        Class.forName("com.mysql.jdbc.Driver");
        conn = DriverManager.getConnection(url, dbUser, dbPass);
        String sql = "SELECT * FROM repair WHERE id=?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, repairId);
        rs = pstmt.executeQuery();

        if (rs.next()) {
            // 核心修复：直接读取字段，移除多余的编码转换
            repairNo = rs.getString("repair_no");
            buildingNo = rs.getInt("building_no");
            roomNo = rs.getString("room_no");
            content = rs.getString("content"); // 不再强制转换
            reporter = rs.getString("reporter"); // 不再强制转换
            status = rs.getString("status");
        } else {
            out.println("<script>alert('未找到该报修单！');window.location.href='RepairManagement.jsp';</script>");
            return;
        }
    } catch (Exception e) {
        e.printStackTrace();
        out.println("<script>alert('加载数据失败：" + e.getMessage() + "');window.location.href='RepairManagement.jsp';</script>");
    } finally {
        try {
            if (rs != null) rs.close();
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>修改报修单 - 大学生宿舍管理系统</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Microsoft YaHei", sans-serif;
        }
        body {
            background: #f8f9fa;
        }
        .top-header {
            background: #2c3e50;
            color: #fff;
            padding: 12px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .top-header a {
            color: #fff;
            text-decoration: none;
        }
        .container {
            width: 80%;
            margin: 30px auto;
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .edit-title {
            font-size: 1.5rem;
            margin-bottom: 20px;
            border-bottom: 1px solid #ddd;
            padding-bottom: 10px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: inline-block;
            width: 120px;
            font-weight: 600;
            color: #2c3e50;
        }
        .form-control {
            padding: 8px 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            width: 300px;
            font-size: 1rem;
        }
        .btn-submit {
            padding: 8px 16px;
            background: #f39c12;
            color: #fff;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 1rem;
            margin-top: 10px;
        }
        .btn-submit:hover {
            background: #e67e22;
        }
        .btn-back {
            padding: 8px 16px;
            background: #3498db;
            color: #fff;
            text-decoration: none;
            border-radius: 4px;
            margin-left: 10px;
        }
        .btn-back:hover {
            background: #2980b9;
        }
    </style>
</head>
<body>
<div class="top-header">
    <h1>大学生宿舍管理系统</h1>
    <a href="RepairManagement.jsp">返回报修管理</a>
</div>

<div class="container">
    <div class="edit-title">修改报修单</div>
    <form action="UpdateRepair.jsp" method="post">
        <input type="hidden" name="id" value="<%= repairId %>">
        
        <div class="form-group">
            <label>报修单号：</label>
            <input type="text" name="repairNo" class="form-control" value="<%= repairNo %>" readonly>
        </div>
        <div class="form-group">
            <label>宿舍楼栋号：</label>
            <input type="number" name="buildingNo" class="form-control" value="<%= buildingNo %>" required>
        </div>
        <div class="form-group">
            <label>房间号：</label>
            <input type="text" name="roomNo" class="form-control" value="<%= roomNo %>" required>
        </div>
        <div class="form-group">
            <label>报修内容：</label>
            <input type="text" name="content" class="form-control" value="<%= content %>" required>
        </div>
        <div class="form-group">
            <label>报修人：</label>
            <input type="text" name="reporter" class="form-control" value="<%= reporter %>" required>
        </div>
        <div class="form-group">
            <label>报修状态：</label>
            <select name="status" class="form-control" required>
                <option value="待处理" <%= status.equals("待处理") ? "selected" : "" %>>待处理</option>
                <option value="处理中" <%= status.equals("处理中") ? "selected" : "" %>>处理中</option>
                <option value="已完成" <%= status.equals("已完成") ? "selected" : "" %>>已完成</option>
            </select>
        </div>
        <button type="submit" class="btn-submit">提交修改</button>
        <a href="RepairManagement.jsp" class="btn-back">取消</a>
    </form>
</div>
</body>
</html>
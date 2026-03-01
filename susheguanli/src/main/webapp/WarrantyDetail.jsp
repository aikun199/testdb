<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%
    response.setCharacterEncoding("UTF-8");
    request.setCharacterEncoding("UTF-8");
    // 获取报修单ID
    String repairId = request.getParameter("id");
    if (repairId == null || repairId.isEmpty()) {
        out.println("<script>alert('报修单ID不能为空！');window.location.href='RepairManagement.jsp';</script>");
        return;
    }

    // 数据库配置（和RepairManagement.jsp保持一致）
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
    String createTime = "";

    try {
        Class.forName("com.mysql.jdbc.Driver");
        conn = DriverManager.getConnection(url, dbUser, dbPass);
        // 根据ID查询报修详情
        String sql = "SELECT * FROM repair WHERE id=?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, repairId);
        rs = pstmt.executeQuery();

        if (rs.next()) {
            repairNo = rs.getString("repair_no");
            buildingNo = rs.getInt("building_no");
            roomNo = rs.getString("room_no");
            content = rs.getString("content");
            reporter = rs.getString("reporter");
            status = rs.getString("status");
            createTime = rs.getString("create_time");
        } else {
            out.println("<script>alert('未找到该报修单！');window.location.href='RepairManagement.jsp';</script>");
            return;
        }
    } catch (Exception e) {
        e.printStackTrace();
        out.println("<script>alert('查询详情失败：" + e.getMessage() + "');window.location.href='RepairManagement.jsp';</script>");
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
    <title>报修详情 - 大学生宿舍管理系统</title>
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
        .detail-title {
            font-size: 1.5rem;
            margin-bottom: 20px;
            border-bottom: 1px solid #ddd;
            padding-bottom: 10px;
        }
        .detail-item {
            margin-bottom: 15px;
            font-size: 1.1rem;
        }
        .detail-item label {
            display: inline-block;
            width: 120px;
            font-weight: 600;
            color: #2c3e50;
        }
        .btn-back {
            display: inline-block;
            padding: 8px 16px;
            background: #3498db;
            color: #fff;
            text-decoration: none;
            border-radius: 4px;
            margin-top: 20px;
        }
        .btn-back:hover {
            background: #2980b9;
        }
        .status-tag {
            display: inline-block;
            padding: 4px 8px;
            border-radius: 4px;
            color: #fff;
            font-size: 0.85rem;
        }
        .status-pending {
            background: #f39c12;
        }
        .status-processing {
            background: #3498db;
        }
        .status-completed {
            background: #27ae60;
        }
    </style>
</head>
<body>
<div class="top-header">
    <h1>大学生宿舍管理系统</h1>
    <a href="RepairManagement.jsp">返回报修管理</a>
</div>

<div class="container">
    <div class="detail-title">报修单详情</div>
    <div class="detail-item">
        <label>报修单号：</label>
        <%= repairNo %>
    </div>
    <div class="detail-item">
        <label>宿舍楼栋号：</label>
        <%= buildingNo %>
    </div>
    <div class="detail-item">
        <label>房间号：</label>
        <%= roomNo %>
    </div>
    <div class="detail-item">
        <label>报修内容：</label>
        <%= content %>
    </div>
    <div class="detail-item">
        <label>报修人：</label>
        <%= reporter %>
    </div>
    <div class="detail-item">
        <label>报修状态：</label>
        <span class="status-tag <%= 
            status.equals("待处理") ? "status-pending" : 
            status.equals("处理中") ? "status-processing" : 
            status.equals("已完成") ? "status-completed" : "" 
        %>">
            <%= status %>
        </span>
    </div>
    <div class="detail-item">
        <label>提交时间：</label>
        <%= createTime %>
    </div>
    <a href="RepairManagement.jsp" class="btn-back">返回列表</a>
</div>
</body>
</html>
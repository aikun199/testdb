<%@ page contentType="text/html;charset=UTF-8" language="java" 
    import="java.sql.*,susheguanli.DBUtil" %>
<!DOCTYPE html>
<html>
<head>
    <title>修改宿舍楼信息</title>
    <style>
        /* 复用success.jsp的样式 */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: "Microsoft YaHei", sans-serif;
            background-color: #f8f9fa;
        }
        .top-bar {
            background-color: #2c3e50;
            color: #fff;
            padding: 10px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .container {
            display: flex;
            min-height: calc(100vh - 50px);
        }
        .sidebar {
            width: 200px;
            background-color: #34495e;
            color: #fff;
        }
        .sidebar ul {
            list-style: none;
            padding: 0;
            margin: 0;
        }
        .sidebar li {
            padding: 15px 20px;
            cursor: pointer;
            transition: background 0.3s;
        }
        .sidebar li:hover {
            background-color: #2c3e50;
        }
        .sidebar a {
            color: #fff;
            text-decoration: none;
            display: block;
        }
        .main {
            flex: 1;
            padding: 20px;
            background-color: #fff;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        .form-group input, .form-group select, .form-group textarea {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        .btn-group {
            margin-top: 20px;
        }
        .btn-save, .btn-cancel {
            background-color: #007bff;
            color: #fff;
            padding: 8px 16px;
            border: none;
            cursor: pointer;
            border-radius: 4px;
            text-decoration: none;
            display: inline-block;
            margin-right: 10px;
        }
        .btn-cancel {
            background-color: #6c757d;
        }
        .error-message {
            color: red;
            margin: 10px 0;
        }
    </style>
</head>
<body>
    <!-- 顶部导航栏 -->
    <div class="top-bar">
        <h2>大学生宿舍管理系统</h2>
        <div class="user-info">
            <span>当前用户：<%= session.getAttribute("username") %></span>
            <a href="logout.jsp">注销</a>
        </div>
    </div>

    <!-- 容器 -->
    <div class="container">
        <!-- 左侧导航 -->
        <div class="sidebar">
            <ul>
                <li><a href="success.jsp">宿舍楼信息管理</a></li>
                <li><a href="studentInfo.jsp">学生信息管理</a></li>
                <li><a href="employeeInfo.jsp">职工信息管理</a></li>
            </ul>
        </div>

        <!-- 主内容区 -->
        <div class="main">
            <h3>修改宿舍楼信息</h3>
            
            <%
                String dormId = request.getParameter("id");
                String currentPage = request.getParameter("pages");
                if (dormId == null || dormId.isEmpty()) {
            %>
            <div class="error-message">错误：未指定要修改的宿舍楼ID</div>
            <a href="success.jsp?module=dormitory&pages=<%= currentPage %>" class="btn-cancel">返回列表</a>
            <%
                return;
                }
            %>

            <!-- 关键：表单路径使用绝对路径 -->
            <form action="${pageContext.request.contextPath}/UpdateDormitoryServlet" method="post">
                <input type="hidden" name="id" value="<%= dormId %>">
                <input type="hidden" name="pages" value="<%= currentPage %>">
                
                <%
                    Connection conn = null;
                    PreparedStatement pstmt = null;
                    ResultSet rs = null;
                    
                    try {
                        conn = DBUtil.getConnection();
                        String sql = "SELECT * FROM dormitory WHERE id = ?";
                        pstmt = conn.prepareStatement(sql);
                        pstmt.setString(1, dormId);
                        rs = pstmt.executeQuery();
                        
                        if (rs.next()) {
                %>

                <!-- 仅保留数据库中存在的字段 -->
                <div class="form-group">
                    <label>宿舍楼名称：</label>
                    <input type="text" name="building_name" value="<%= rs.getString("building_name") %>" required>
                </div>

                <div class="form-group">
                    <label>宿舍楼栋号：</label>
                    <input type="number" name="building_no" value="<%= rs.getInt("building_no") %>" required>
                </div>

                <div class="form-group">
                    <label>房间号：</label>
                    <input type="text" name="room_no" value="<%= rs.getString("room_no") %>" required>
                </div>

                <!-- 以下字段根据数据库实际情况保留/删除 -->
                <%-- 若数据库有floor字段则保留 --%>
                <div class="form-group">
                    <label>楼层：</label>
                    <input type="number" name="floor" value="<%= rs.getInt("floor") %>" required>
                </div>

                <!-- 新增：类型字段（下拉选择） -->
                <div class="form-group">
                    <label>类型：</label>
                    <select name="type" required>
                        <option value="四人间" <%= "四人间".equals(rs.getString("type")) ? "selected" : "" %>>四人间</option>
                        <option value="六人间" <%= "六人间".equals(rs.getString("type")) ? "selected" : "" %>>六人间</option>
                        <option value="八人间" <%= "八人间".equals(rs.getString("type")) ? "selected" : "" %>>八人间</option>
                    </select>
                </div>

                <!-- 新增：容量字段 -->
                <div class="form-group">
                    <label>容量：</label>
                    <input type="number" name="capacity" value="<%= rs.getInt("capacity") %>" required>
                </div>

                <div class="form-group">
                    <label>已入住人数：</label>
                    <input type="number" name="occupied" value="<%= rs.getInt("occupied") %>" required>
                </div>

                <div class="form-group">
                    <label>状态：</label>
                    <select name="status" required>
                        <option value="可用" <%= "可用".equals(rs.getString("status")) ? "selected" : "" %>>可用</option>
                        <option value="已满" <%= "已满".equals(rs.getString("status")) ? "selected" : "" %>>已满</option>
                        <option value="维修中" <%= "维修中".equals(rs.getString("status")) ? "selected" : "" %>>维修中</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>备注：</label>
                    <textarea name="remark" rows="3"><%= rs.getString("remark") %></textarea>
                </div>

                <!-- 新增：创建时间（只读，不允许修改） -->
                <div class="form-group">
                    <label>创建时间：</label>
                    <input type="text" value="<%= rs.getTimestamp("create_time") %>" readonly>
                </div>

                <div class="btn-group">
                    <button type="submit" class="btn-save">保存修改</button>
                    <a href="success.jsp?module=dormitory&pages=<%= currentPage %>" class="btn-cancel">取消</a>
                </div>

                <%
                        } else {
                %>
                <div class="error-message">错误：未找到该宿舍楼信息</div>
                <a href="success.jsp?module=dormitory&pages=<%= currentPage %>" class="btn-cancel">返回列表</a>
                <%
                        }
                    } catch (SQLException e) {
                        e.printStackTrace();
                        out.println("<div class='error-message'>数据库错误：" + e.getMessage() + "</div>");
                    } finally {
                        try { if (rs != null) rs.close(); } catch (SQLException e) {}
                        try { if (pstmt != null) pstmt.close(); } catch (SQLException e) {}
                        try { if (conn != null) conn.close(); } catch (SQLException e) {}
                    }
                %>
            </form>
        </div>
    </div>
</body>
</html>
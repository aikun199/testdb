<%@ page contentType="text/html;charset=UTF-8" language="java" 
    import="java.sql.*,susheguanli.DBUtil" %>
<!DOCTYPE html>
<html>
<head>
    <title>大学生宿舍管理系统</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: "Microsoft YaHei", sans-serif;
            background-color: #f5f5f5;
        }
        /* 顶部导航栏 */
        .top-bar {
            background-color: #2c3e50;
            color: #fff;
            padding: 10px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .top-bar h2 {
            margin: 0;
        }
        .user-info {
            display: flex;
            align-items: center;
        }
        .user-info span {
            margin-right: 20px;
        }
        .user-info a {
            color: #fff;
            text-decoration: none;
        }
        /* 容器布局 */
        .container {
            display: flex;
            min-height: calc(100vh - 50px);
        }
        /* 左侧导航 */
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
        /* 主内容区 */
        .main {
            flex: 1;
            padding: 20px;
            background-color: #fff;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        /* 表格样式 */
        .data-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        .data-table th, .data-table td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
        }
        .data-table th {
            background-color: #f8f9fa;
        }
        /* 分页样式 */
        .pagination {
            margin-top: 20px;
            text-align: right;
        }
        .pagination a {
            margin: 0 5px;
            padding: 6px 12px;
            border: 1px solid #ddd;
            text-decoration: none;
            color: #333;
            border-radius: 4px;
        }
        .pagination a:hover {
            background-color: #f8f9fa;
        }
        .pagination .active {
            background-color: #007bff;
            color: #fff;
            border: 1px solid #007bff;
        }
        /* 导入按钮 */
        .import-btn {
            background-color: #007bff;
            color: #fff;
            padding: 8px 16px;
            border: none;
            cursor: pointer;
            border-radius: 4px;
            text-decoration: none;
            display: inline-block;
        }
        .import-btn:hover {
            background-color: #0056b3;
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
                <li><a href="index.jsp">学生信息管理</a></li>
                <li><a href="index.jsp">职工信息管理</a></li>
            </ul>
        </div>

        <!-- 主内容区 -->
        <div class="main">
            <% 
                // 获取模块参数，默认显示宿舍楼管理
                String module = request.getParameter("module");
                if (module == null) module = "dormitory";
            %>

            <% if ("dormitory".equals(module)) { %>
                <!-- 宿舍楼信息管理 -->
                <a href="#" class="import-btn">导入</a>
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>宿舍楼名称</th>
                            <th>宿舍楼栋号</th>
                            <th>房间号</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                            // 分页参数
                            int pageSize = 20; // 每页显示条数
                            int pages = 1;     // 默认第 1 页
                            String pageParam = request.getParameter("pages");
                            if (pageParam != null) {
                                pages = Integer.parseInt(pageParam);
                            }
                            int start = (pages - 1) * pageSize;

                            Connection conn = null;
                            PreparedStatement pstmt = null;
                            ResultSet rs = null;
                            ResultSet countRs = null;

                            try {
                                conn = DBUtil.getConnection();

                                // 查询总记录数
                                String countSql = "SELECT COUNT(*) FROM dormitory";
                                pstmt = conn.prepareStatement(countSql);
                                countRs = pstmt.executeQuery();
                                countRs.next();
                                int total = countRs.getInt(1);

                                // 查询当前页数据
                                String sql = "SELECT building_name, building_no, room_no FROM dormitory LIMIT ?, ?";
                                pstmt = conn.prepareStatement(sql);
                                pstmt.setInt(1, start);
                                pstmt.setInt(2, pageSize);
                                rs = pstmt.executeQuery();

                                while (rs.next()) {
                        %>
                        <tr>
                            <td><%= rs.getString("building_name") %></td>
                            <td><%= rs.getInt("building_no") %></td>
                            <td><%= rs.getString("room_no") %></td>
                        </tr>
                        <% 
                                }
                        %>
                    </tbody>
                </table>

                <!-- 分页 -->
                <div class="pagination">
                    <% 
                        int totalPages = (int) Math.ceil((double) total / pageSize);
                        for (int i = 1; i <= totalPages; i++) {
                    %>
                    <a href="index.jsp?module=dormitory&page=<%= i %>" 
                       <%= (i == pages) ? "class='active'" : "" %>>
                        <%= i %>
                    </a>
                    <% } %>
                </div>

                <% 
                            } catch (SQLException e) {
                                e.printStackTrace();
                            } finally {
                                DBUtil.close(conn);
                                if (pstmt != null) pstmt.close();
                                if (rs != null) rs.close();
                                if (countRs != null) countRs.close();
                            }
                        %>
            <% } else if ("student".equals(module)) { %>
                <!-- 学生信息管理（可扩展） -->
                <h3>学生信息管理</h3>
                <p>学生信息功能待完善...</p>
            <% } else if ("staff".equals(module)) { %>
                <!-- 职工信息管理（可扩展） -->
                <h3>职工信息管理</h3>
                <p>职工信息功能待完善...</p>
            <% } %>
        </div>
    </div>
</body>
</html>
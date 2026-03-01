<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%
    // 强制设置编码，避免乱码
    response.setCharacterEncoding("UTF-8");
    request.setCharacterEncoding("UTF-8");
%>
<!DOCTYPE html>
<html>
<head>
    <title>大学生宿舍管理系统 - 保修管理</title>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <style>
        /* 全局样式重置 */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Microsoft YaHei", sans-serif;
        }
        body {
            background: #f8f9fa;
            color: #34495e;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }
        /* 顶部头部样式 */
        .top-header {
            background: #2c3e50;
            color: #fff;
            padding: 12px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            height: 60px;
        }
        .top-header h1 {
            font-size: 1.4rem;
            font-weight: normal;
        }
        .top-header .user-info {
            display: flex;
            align-items: center;
        }
        .top-header .user-info span {
            margin-right: 15px;
        }
        .top-header .user-info a {
            color: #fff;
            text-decoration: none;
        }
        /* 主体容器：左侧导航+右侧内容 */
        .container {
            display: flex;
            flex: 1;
        }
        /* 左侧导航栏样式（核心修改：匹配职工信息页面） */
        .sidebar {
            width: 180px;
            background: #2c3e50; /* 深灰背景，和职工页面一致 */
            color: #fff;
            min-height: calc(100vh - 60px);
        }
        .sidebar ul {
            list-style: none;
            padding: 0;
            margin: 0;
        }
        .sidebar li {
            padding: 15px 20px;
            cursor: pointer;
            transition: all 0.3s;
            border-left: 4px solid transparent; /* 选中条默认透明 */
        }
        .sidebar li a {
            color: #ecf0f1; /* 浅白字体 */
            text-decoration: none;
            display: block;
            font-size: 0.95rem;
        }
        /* 导航项hover效果 */
        .sidebar li:hover {
            background: #34495e;
            border-left: 4px solid #3498db;
        }
        /* 选中项样式（报修管理高亮） */
        .sidebar li.active {
            background: #34495e;
            border-left: 4px solid #3498db; /* 蓝色高亮条，和职工页面一致 */
        }
        /* 右侧主内容区样式 */
        .main {
            flex: 1;
            padding: 20px;
            background: #fff;
            box-shadow: 0 0 10px rgba(0,0,0,0.05);
            margin: 10px;
            border-radius: 4px;
        }
        .main h2 {
            margin-bottom: 20px;
            font-size: 1.2rem;
            border-left: 4px solid #2c3e50;
            padding-left: 10px;
            color: #2c3e50;
        }
        /* 按钮组样式 */
        .btn-group {
            display: flex;
            gap: 10px;
            margin-bottom: 15px;
        }
        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            color: #fff;
            text-decoration: none;
            display: inline-block;
            font-size: 0.9rem;
        }
        .btn-primary {
            background: #1abc9c;
        }
        .btn-primary:hover {
            background: #16a085;
        }
        .btn-success {
            background: #2ecc71;
        }
        .btn-success:hover {
            background: #27ae60;
        }
        .btn-detail {
            background: #3498db;
        }
        .btn-detail:hover {
            background: #2980b9;
        }
        .btn-edit {
            background: #f39c12;
        }
        .btn-edit:hover {
            background: #e67e22;
        }
        /* 搜索框样式 */
        .search-form {
            display: flex;
            gap: 10px;
            margin-bottom: 15px;
        }
        .search-form input {
            flex: 1;
            padding: 8px 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 0.9rem;
        }
        /* 表格样式 */
        .data-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        .data-table th,
        .data-table td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
            font-size: 0.9rem;
        }
        .data-table th {
            background: #f8f9fa;
            font-weight: 600;
            color: #2c3e50;
        }
        .data-table tbody tr:hover {
            background: #f9f9f9;
        }
        /* 状态标签样式 */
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
        .status-canceled {
            background: #e74c3c;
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
            color: #34495e;
            border-radius: 4px;
            font-size: 0.9rem;
        }
        .pagination a:hover {
            background: #f8f9fa;
        }
        .pagination .active {
            background: #2c3e50;
            color: #fff;
            border: 1px solid #2c3e50;
        }
        /* 操作按钮组 */
        .action-buttons {
            display: flex;
            gap: 8px;
        }
    </style>
</head>
<body>
<div class="top-header">
    <h1>大学生宿舍管理系统</h1>
    <div class="user-info">
        <span>当前用户：<%= session.getAttribute("username") == null ? "null" : session.getAttribute("username") %></span>
        <a href="logout.jsp">注销</a>
    </div>
</div>

<div class="container">
    <!-- 左侧导航栏：修改active类匹配选中态 -->
    <div class="sidebar">
        <ul>
            <li><a href="success.jsp">宿舍楼信息管理</a></li>
            <li><a href="studentInfo.jsp">学生信息管理</a></li>
            <li><a href="employeeInfo.jsp">职工信息管理</a></li>
            <li class="active"><a href="RepairManagement.jsp">报修管理</a></li>
        </ul>
    </div>

    <div class="main">
        <h2>报修管理</h2>

        <div class="btn-group">
            <button class="btn btn-primary" onclick="window.location.href='AddWarranty.jsp'">新增报修</button>
            <button class="btn btn-success" onclick="searchWarranty()">查询</button>
        </div>

        <form class="search-form" id="searchForm">
            <input type="text" id="searchInput" placeholder="请输入宿舍号/报修内容/状态查询">
        </form>

        <table class="data-table">
            <thead>
            <tr>
                <th>序号</th>
                <th>报修单号</th>
                <th>宿舍楼栋号</th>
                <th>房间号</th>
                <th>报修内容</th>
                <th>报修人</th>
                <th>状态</th>
                <th>提交时间</th>
                <th>操作</th>
            </tr>
            </thead>
            <tbody id="warrantyTableBody">
            <%
                // ========== 请根据你的实际MySQL配置修改以下4行 ==========
                String dbName = "testdb"; // 你的数据库名（比如dormDB）
                String dbUser = "root";   // 你的MySQL用户名
                String dbPass = "123456"; // 你的MySQL密码（空密码写""）
                String dbPort = "3306";   // MySQL端口（默认3306）
                // ==============================================================

                // 适配5.0.8驱动的URL（去掉serverTimezone，保留字符编码）
                String url = String.format(
                    "jdbc:mysql://localhost:%s/%s?useSSL=false&useUnicode=true&characterEncoding=UTF-8",
                    dbPort, dbName
                );

                Connection conn = null;
                Statement stmt = null;
                ResultSet rs = null;
                int serialNumber = 1;
                String errorMsg = "";

                try {
                    // 关键：5.0.8驱动的类名（无cj）
                    Class.forName("com.mysql.jdbc.Driver");
                    // 建立连接
                    conn = DriverManager.getConnection(url, dbUser, dbPass);
                    
                    if (conn == null) {
                        errorMsg = "数据库连接对象为空！";
                    } else {
                        // 查询repair表数据
                        stmt = conn.createStatement();
                        String sql = "SELECT * FROM repair ORDER BY create_time DESC";
                        rs = stmt.executeQuery(sql);

                        // 遍历数据
                        boolean hasData = false;
                        while (rs.next()) {
                            hasData = true;
                            String repairNo = rs.getString("repair_no");
                            int buildingNo = rs.getInt("building_no");
                            String roomNo = rs.getString("room_no");
                            String content = rs.getString("content");
                            String reporter = rs.getString("reporter");
                            String status = rs.getString("status");
                            String createTime = rs.getString("create_time");
                    %>
            <tr>
                <td><%= serialNumber++ %></td>
                <td><%= repairNo %></td>
                <td><%= buildingNo %></td>
                <td><%= roomNo %></td>
                <td><%= content %></td>
                <td><%= reporter %></td>
                <td>
                    <span class="status-tag <%= 
                        status.equals("待处理") ? "status-pending" : 
                        status.equals("处理中") ? "status-processing" : 
                        status.equals("已完成") ? "status-completed" : "status-canceled" 
                    %>">
                        <%= status %>
                    </span>
                </td>
                <td><%= createTime %></td>
                <td class="action-buttons">
                    <a href="WarrantyDetail.jsp?id=<%= rs.getString("id") %>" class="btn btn-detail">查看详情</a>
                    <a href="EditWarranty.jsp?id=<%= rs.getString("id") %>" class="btn btn-edit">修改</a>
                </td>
            </tr>
                    <%
                        }
                        // 无数据时提示
                        if (!hasData) {
                            out.println("<tr><td colspan='9' style='text-align:center;'>暂无报修数据</td></tr>");
                        }
                    }
                } catch (ClassNotFoundException e) {
                    // 驱动加载失败（重点提示驱动包导入）
                    errorMsg = "JDBC驱动加载失败：" + e.getMessage() + "（请确认mysql-connector-java-5.0.8-bin.jar已放到WEB-INF/lib目录）";
                    e.printStackTrace();
                } catch (SQLException e) {
                    // 数据库连接/查询错误
                    errorMsg = "数据库操作错误：" + e.getMessage() + "（错误码：" + e.getErrorCode() + "）";
                    e.printStackTrace();
                } catch (Exception e) {
                    // 其他错误
                    errorMsg = "未知错误：" + e.getMessage();
                    e.printStackTrace();
                } finally {
                    // 关闭资源
                    try {
                        if (rs != null) rs.close();
                        if (stmt != null) stmt.close();
                        if (conn != null) conn.close();
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                }

                // 输出错误信息
                if (!errorMsg.isEmpty()) {
                    out.println("<tr><td colspan='9' style='text-align:center;color:red;'>" + errorMsg + "</td></tr>");
                }
            %>
            </tbody>
        </table>

        <div class="pagination">
            <a href="#" class="active">1</a>
            <a href="#">2</a>
            <a href="#">3</a>
        </div>
    </div>
</div>

<script>
    function checkAll(checkbox) {
        const checkItems = document.querySelectorAll('.checkItem');
        checkItems.forEach(item => {
            item.checked = checkbox.checked;
        });
    }

    function searchWarranty() {
        const searchInput = document.getElementById('searchInput').value.trim();
        const rows = document.querySelectorAll('#warrantyTableBody tr');
        
        rows.forEach(row => {
            const roomNo = row.cells[3]?.textContent || "";
            const content = row.cells[4]?.textContent || "";
            const status = row.cells[6]?.textContent || "";
            
            if (roomNo.includes(searchInput) || content.includes(searchInput) || status.includes(searchInput)) {
                row.style.display = '';
            } else {
                row.style.display = 'none';
            }
        });
    }

    function viewDetail(repairNo) {
        window.location.href = `WarrantyDetail.jsp?repairNo=${repairNo}`;
    }

    function updateStatus(repairNo) {
        const newStatus = prompt('请选择新状态（待处理/处理中/已完成）', '处理中');
        if (newStatus) {
            alert(`报修单号 ${repairNo} 状态已更新为：${newStatus}`);
            window.location.reload();
        }
    }
</script>
</body>
</html>
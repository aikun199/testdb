<%@ page contentType="text/html;charset=UTF-8" language="java" 
    import="java.sql.*,susheguanli.DBUtil" %>
<!DOCTYPE html>
<html>
<head>
    <title>大学生宿舍管理系统</title>
    <style>
       /* 样式保持不变，新增查询表单样式 */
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
        /* 新增：查询表单样式 */
        .search-form {
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .search-input {
            padding: 8px 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            width: 300px;
        }
        .search-btn {
            background-color: #28a745;
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 4px;
            cursor: pointer;
        }
        .search-btn:hover {
            background-color: #218838;
        }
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
        .data-table th:nth-child(5),
        .data-table th:nth-child(6),
        .data-table th:nth-child(7) {
            width: 120px;
        }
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
        .btn-group {
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .btn-delete, .btn-edit {
            background-color: #007bff;
            color: #fff;
            padding: 8px 16px;
            border: none;
            cursor: pointer;
            border-radius: 4px;
            text-decoration: none;
            display: inline-block;
        }
        .btn-delete:hover, .btn-edit:hover {
            background-color: #0056b3;
        }
        .checkbox {
            display: inline-block;
            width: 18px;
            height: 18px;
            border: 2px solid #007bff;
            border-radius: 2px;
            cursor: pointer;
            vertical-align: middle;
            margin-right: 8px;
        }
        .checkbox.checked {
            background-color: #007bff;
            background-image: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" fill="white" viewBox="0 0 20 20"><path d="M16.707 2.293a1 1 0 0 1 1.414 1.414l-8 8a1 1 0 0 1-1.414 0l-4-4a1 1 0 0 1 1.414-1.414L8 9.586l7.293-7.293z"/></svg>');
            background-repeat: no-repeat;
            background-position: center;
            background-size: 12px;
        }
        .dorm-detail {
            margin-top: 20px;
            padding: 20px;
            border: 1px solid #ddd;
            border-radius: 4px;
            background-color: #f9f9fa;
        }
        .dorm-detail h3 {
            margin-bottom: 15px;
            padding-bottom: 10px;
            border-bottom: 1px solid #eee;
        }
        .detail-row {
            display: flex;
            margin-bottom: 15px;
        }
        .detail-label {
            width: 150px;
            font-weight: bold;
        }
        .detail-value {
            flex: 1;
        }
        .back-btn {
            background-color: #6c757d;
            color: #fff;
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            margin-bottom: 20px;
        }
        .back-btn:hover {
            background-color: #5a6268;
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
                <li><a href="RepairManagement.jsp">报修管理</a></li> 
            </ul>
        </div>

        <!-- 主内容区 -->
        <div class="main">
            <% 
                // 获取用户角色，控制权限
                String role = (String) session.getAttribute("role");
                boolean isSystemAdmin = "system".equals(role);
                boolean isDormAdmin = "dorm".equals(role);
                
                // 分页参数
                int pageSize = 20;
                int pages = 1;
                String pageParam = request.getParameter("pages");
                if (pageParam != null) {
                    try {
                        pages = Integer.parseInt(pageParam);
                        pages = Math.max(pages, 1);
                    } catch (NumberFormatException e) {
                        pages = 1;
                    }
                }
                
                // 模块参数
                String module = request.getParameter("module");
                if (module == null) module = "dormitory";
                
                // 详情查看参数
                String dormId = request.getParameter("id");
                boolean isViewMode = dormId != null && !dormId.isEmpty();
                
                // 查询参数
                String keyword = request.getParameter("keyword");
                String encodedKeyword = (keyword != null) ? java.net.URLEncoder.encode(keyword, "UTF-8") : "";
            %>

            <!-- 存储当前页码、查询关键词和用户角色的隐藏字段 -->
            <input type="hidden" id="currentPage" value="<%= pages %>">
            <input type="hidden" id="currentKeyword" value="<%= keyword != null ? keyword : "" %>">
            <input type="hidden" id="isSystemAdmin" value="<%= isSystemAdmin %>">
            
            <% if ("dormitory".equals(module)) { %>
                <% if (isViewMode) { %>
                    <!-- 详情查看模式（返回列表时携带查询参数） -->
                    <a href="success.jsp?module=dormitory&pages=<%= pages %>&<%= (keyword != null && !keyword.isEmpty()) ? "keyword=" + encodedKeyword : "" %>" class="back-btn">返回列表</a>
                    
                    <div class="dorm-detail">
                        <h3>宿舍楼详情</h3>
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
                        <div class="detail-row">
                            <div class="detail-label">ID：</div>
                            <div class="detail-value"><%= rs.getString("id") %></div>
                        </div>
                        <div class="detail-row">
                            <div class="detail-label">宿舍楼名称：</div>
                            <div class="detail-value"><%= rs.getString("building_name") %></div>
                        </div>
                        <div class="detail-row">
                            <div class="detail-label">宿舍楼栋号：</div>
                            <div class="detail-value"><%= rs.getInt("building_no") %></div>
                        </div>
                        <div class="detail-row">
                            <div class="detail-label">房间号：</div>
                            <div class="detail-value"><%= rs.getString("room_no") %></div>
                        </div>
                        <div class="detail-row">
                            <div class="detail-label">楼层：</div>
                            <div class="detail-value"><%= rs.getInt("floor") %></div>
                        </div>
                        <div class="detail-row">
                            <div class="detail-label">类型：</div>
                            <div class="detail-value"><%= rs.getString("type") %></div>
                        </div>
                        <div class="detail-row">
                            <div class="detail-label">容量：</div>
                            <div class="detail-value"><%= rs.getInt("capacity") %> 人</div>
                        </div>
                        <div class="detail-row">
                            <div class="detail-label">已入住人数：</div>
                            <div class="detail-value"><%= rs.getInt("occupied") %> 人</div>
                        </div>
                        <div class="detail-row">
                            <div class="detail-label">状态：</div>
                            <div class="detail-value"><%= rs.getString("status") %></div>
                        </div>
                        <div class="detail-row">
                            <div class="detail-label">备注：</div>
                            <div class="detail-value"><%= rs.getString("remark") == null ? "" : rs.getString("remark") %></div>
                        </div>
                        <div class="detail-row">
                            <div class="detail-label">创建时间：</div>
                            <div class="detail-value">
                                <% 
                                    Timestamp createTime = rs.getTimestamp("create_time");
                                    out.print(createTime != null ? createTime.toString() : "");
                                %>
                            </div>
                        </div>
                        
                        <!-- 仅系统管理员可见修改和删除按钮 -->
                        <% if (isSystemAdmin) { %>
                        <div class="btn-group">
                            <button class="btn-edit" onclick="window.location.href='EditDormitory.jsp?id=<%= rs.getString("id") %>&pages=<%= pages %>&<%= (keyword != null && !keyword.isEmpty()) ? "keyword=" + encodedKeyword : "" %>'">修改</button>
                            <button class="btn-delete" onclick="deleteSingleBuilding('<%= rs.getString("id") %>')">删除</button>
                        </div>
                        <% } %>
                        <%
                                } else {
                        %>
                        <p style="color: red;">未找到该宿舍楼信息</p>
                        <%
                                }
                            } catch (SQLException e) {
                                e.printStackTrace();
                                out.println("<p style=\"color: red;\">数据库查询错误：" + e.getMessage() + "</p>");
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
                    </div>
                <% } else { %>
                    <!-- 列表模式 -->
                    <!-- 仅系统管理员可见增删改按钮 -->
                    <% if (isSystemAdmin) { %>
                    <div class="btn-group">
                        <button class="btn-delete" onclick="deleteBuilding()">删除选中</button>
                        <button class="btn-edit" onclick="editBuilding()">修改选中</button>
                        <button class="btn-edit" style="background-color: #28a745;" onclick="window.location.href='AddDormitory.jsp?pages=<%= pages %>&<%= (keyword != null && !keyword.isEmpty()) ? "keyword=" + encodedKeyword : "" %>'">新增宿舍楼</button>
                    </div>
                    <% } %>
                    
                    <!-- 查询表单 - 所有用户可见 -->
                    <form class="search-form" action="success.jsp" method="get">
                        <input type="hidden" name="module" value="dormitory">
                        <input type="hidden" name="pages" value="1">
                        <input type="text" name="keyword" class="search-input" 
                               placeholder="请输入宿舍楼名称/栋号/房间号查询" 
                               value="<%= keyword != null ? keyword : "" %>">
                        <button type="submit" class="search-btn">查询</button>
                    </form>
                    
                    <table class="data-table">
                        <thead>
                            <tr>
                                <!-- 系统管理员显示复选框，宿舍管理员显示序号 -->
                                <% if (isSystemAdmin) { %>
                                <th>
                                    <div class="checkbox" id="checkAll" onclick="toggleCheckAll()"></div>全选
                                </th>
                                <% } else { %>
                                <th>序号</th>
                                <% } %>
                                <th>宿舍楼名称</th>
                                <th>宿舍楼栋号</th>
                                <th>房间号</th>
                                <th>宿舍类型</th>
                                <th>容量（人）</th>
                                <th>创建时间</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% 
                                int start = (pages - 1) * pageSize;
                                int total = 0;
                                int serialNumber = start + 1; // 宿舍管理员显示的序号
                                
                                Connection conn = null;
                                PreparedStatement pstmt = null;
                                ResultSet rs = null;
                                ResultSet countRs = null;
                                
                                try {
                                    conn = DBUtil.getConnection();
                                    if (conn == null) {
                                        out.println("<tr><td colspan='7'>数据库连接失败，请检查配置</td></tr>");
                                    } else {
                                        // 查询总记录数（带条件）
                                        String countSql = "SELECT COUNT(*) FROM dormitory";
                                        String querySql = "SELECT id, building_name, building_no, room_no, type, capacity, create_time FROM dormitory";
                                        
                                        if (keyword != null && !keyword.isEmpty()) {
                                            countSql += " WHERE building_name LIKE ? OR room_no LIKE ? OR CAST(building_no AS CHAR) LIKE ?";
                                            querySql += " WHERE building_name LIKE ? OR room_no LIKE ? OR CAST(building_no AS CHAR) LIKE ?";
                                        }
                                        querySql += " LIMIT ?, ?";

                                        // 执行查询
                                        pstmt = conn.prepareStatement(countSql);
                                        if (keyword != null && !keyword.isEmpty()) {
                                            String likeParam = "%" + keyword + "%";
                                            pstmt.setString(1, likeParam);
                                            pstmt.setString(2, likeParam);
                                            pstmt.setString(3, likeParam);
                                        }
                                        countRs = pstmt.executeQuery();
                                        if (countRs.next()) {
                                            total = countRs.getInt(1);
                                        }

                                        pstmt = conn.prepareStatement(querySql);
                                        int paramIndex = 1;
                                        if (keyword != null && !keyword.isEmpty()) {
                                            String likeParam = "%" + keyword + "%";
                                            pstmt.setString(paramIndex++, likeParam);
                                            pstmt.setString(paramIndex++, likeParam);
                                            pstmt.setString(paramIndex++, likeParam);
                                        }
                                        pstmt.setInt(paramIndex++, start);
                                        pstmt.setInt(paramIndex++, pageSize);
                                        rs = pstmt.executeQuery();

                                        while (rs.next()) {
                            %>
                            <tr onclick="viewDormitory('<%= rs.getString("id") %>', '<%= pages %>')" style="cursor: pointer;">
                                <!-- 系统管理员显示复选框，宿舍管理员显示序号 -->
                                <% if (isSystemAdmin) { %>
                                <td>
                                    <div class="checkbox checkItem" data-id="<%= rs.getString("id") %>" onclick="toggleCheckOne(this, event)"></div>
                                </td>
                                <% } else { %>
                                <td><%= serialNumber %></td>
                                <% } %>
                                <td><%= rs.getString("building_name") %></td>
                                <td><%= rs.getInt("building_no") %></td>
                                <td><%= rs.getString("room_no") %></td>
                                <td><%= rs.getString("type") %></td>
                                <td><%= rs.getInt("capacity") %></td>
                                <td>
                                    <% 
                                        Timestamp createTime = rs.getTimestamp("create_time");
                                        out.print(createTime != null ? createTime.toString().split(" ")[0] : "");
                                    %>
                                </td>
                            </tr>
                            <% 
                                            serialNumber++;
                                        }

                                        // 无查询结果时提示
                                        if (total == 0) {
                                            out.println("<tr><td colspan='7'>未找到匹配的宿舍楼信息</td></tr>");
                                        }
                                    }
                                } catch (SQLException e) {
                                    e.printStackTrace();
                                    out.println("<tr><td colspan='7'>数据库查询错误：" + e.getMessage() + "</td></tr>");
                                } finally {
                                    try {
                                        if (countRs != null) countRs.close();
                                        if (rs != null) rs.close();
                                        if (pstmt != null) pstmt.close();
                                        if (conn != null) conn.close();
                                    } catch (SQLException e) {
                                        e.printStackTrace();
                                    }
                                }
                            %>
                        </tbody>
                    </table>

                    <!-- 分页导航 -->
                    <div class="pagination">
                        <% 
                            int totalPages = (total == 0) ? 1 : (int) Math.ceil((double) total / pageSize);
                            for (int i = 1; i <= totalPages; i++) {
                                String pageUrl = "success.jsp?module=dormitory&pages=" + i;
                                if (keyword != null && !keyword.isEmpty()) {
                                    pageUrl += "&keyword=" + encodedKeyword;
                                }
                        %>
                        <a href="<%= pageUrl %>" <%= (i == pages) ? "class='active'" : "" %>>
                            <%= i %>
                        </a>
                        <% } %>
                    </div>
                <% } %>
            <% } else if ("student".equals(module)) { %>
                <h3>学生信息管理</h3>
                <p>学生信息功能待完善...</p>
            <% } else if ("staff".equals(module)) { %>
                <h3>职工信息管理</h3>
                <p>职工信息功能待完善...</p>
            <% } %>
        </div>
    </div>

    <script>
    // 从隐藏字段获取用户角色
    const isSystemAdmin = document.getElementById('isSystemAdmin').value === 'true';

    // 全选/反选逻辑 - 仅系统管理员可用
    function toggleCheckAll() {
        if (!isSystemAdmin) {
            alert("权限不足：仅系统管理员可执行批量操作");
            return;
        }
        const checkAllBox = document.getElementById('checkAll');
        const isChecked = checkAllBox.classList.contains('checked');
        const checkboxes = document.querySelectorAll('.checkItem');
        
        checkboxes.forEach(box => {
            if (isChecked) {
                box.classList.remove('checked');
            } else {
                box.classList.add('checked');
            }
        });
        checkAllBox.classList.toggle('checked');
    }

    // 单行选择逻辑 - 仅系统管理员可用
    function toggleCheckOne(box, event) {
        if (!isSystemAdmin) {
            alert("权限不足：仅系统管理员可执行此操作");
            event.stopPropagation();
            return;
        }
        event.stopPropagation();
        box.classList.toggle('checked');
        
        const allCheckboxes = document.querySelectorAll('.checkItem');
        const checkedCount = document.querySelectorAll('.checkItem.checked').length;
        const checkAllBox = document.getElementById('checkAll');
        
        if (checkedCount === allCheckboxes.length) {
            checkAllBox.classList.add('checked');
        } else {
            checkAllBox.classList.remove('checked');
        }
    }

    // 批量删除功能 - 仅系统管理员可用
    function deleteBuilding() {
        if (!isSystemAdmin) {
            alert("权限不足：仅系统管理员可执行删除操作");
            return;
        }
        const checkedBoxes = document.querySelectorAll('.checkItem.checked');
        if (checkedBoxes.length === 0) {
            alert('请选择要删除的记录！');
            return;
        }

        if (confirm('确认删除选中的宿舍楼信息吗？删除后不可恢复！')) {
            const ids = Array.from(checkedBoxes).map(box => box.getAttribute('data-id'));
            const servletPath = "${pageContext.request.contextPath}/DeleteDormitoryServlet";
            const keyword = document.getElementById('currentKeyword').value;
            
            fetch(servletPath, {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'ids=' + encodeURIComponent(ids.join(','))
            })
            .then(res => {
                if (!res.ok) {
                    throw new Error('服务器响应错误: ' + res.status);
                }
                return res.text();
            })
            .then(data => {
                alert(data);
                if (data.includes('成功')) {
                    // 刷新时保留查询参数
                    const currentPage = document.getElementById('currentPage').value;
                    let url = 'success.jsp?module=dormitory&pages=' + currentPage;
                    if (keyword && keyword.trim() !== '') {
                        url += '&keyword=' + encodeURIComponent(keyword);
                    }
                    window.location.href = url;
                }
            })
            .catch(err => {
                console.error('删除请求失败:', err);
                alert('删除失败：无法连接到服务器 - ' + err.message);
            });
        }
    }

    // 单条删除功能 - 仅系统管理员可用
    function deleteSingleBuilding(id) {
        if (!isSystemAdmin) {
            alert("权限不足：仅系统管理员可执行删除操作");
            return;
        }
        if (confirm('确认删除该宿舍楼信息吗？删除后不可恢复！')) {
            const servletPath = "${pageContext.request.contextPath}/DeleteDormitoryServlet";
            const currentPage = document.getElementById('currentPage').value;
            const keyword = document.getElementById('currentKeyword').value;
            
            fetch(servletPath, {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'ids=' + encodeURIComponent(id)
            })
            .then(res => {
                if (!res.ok) {
                    throw new Error('服务器响应错误: ' + res.status);
                }
                return res.text();
            })
            .then(data => {
                alert(data);
                if (data.includes('成功')) {
                    // 返回列表时携带查询参数
                    let url = 'success.jsp?module=dormitory&pages=' + currentPage;
                    if (keyword && keyword.trim() !== '') {
                        url += '&keyword=' + encodeURIComponent(keyword);
                    }
                    window.location.href = url;
                }
            })
            .catch(err => {
                console.error('删除请求失败:', err);
                alert('删除失败：无法连接到服务器 - ' + err.message);
            });
        }
    }

    // 查看详情 - 所有管理员可用
    function viewDormitory(id, currentPage) {
        const keyword = document.getElementById('currentKeyword').value;
        let url = 'success.jsp?module=dormitory&id=' + id + '&pages=' + currentPage;
        if (keyword && keyword.trim() !== '') {
            url += '&keyword=' + encodeURIComponent(keyword);
        }
        window.location.href = url;
    }
    
    // 修改功能 - 仅系统管理员可用
    function editBuilding() {
        if (!isSystemAdmin) {
            alert("权限不足：仅系统管理员可执行修改操作");
            return;
        }
        const checkedBoxes = document.querySelectorAll('.checkItem.checked');
        if (checkedBoxes.length === 0) {
            alert('请选择要修改的记录！');
            return;
        }
        if (checkedBoxes.length > 1) {
            alert('暂不支持批量修改，请选择一条记录！');
            return;
        }
        const id = checkedBoxes[0].getAttribute('data-id');
        const currentPage = document.getElementById('currentPage').value;
        const keyword = document.getElementById('currentKeyword').value;
        
        let url = 'EditDormitory.jsp?id=' + id + '&pages=' + currentPage;
        if (keyword && keyword.trim() !== '') {
            url += '&keyword=' + encodeURIComponent(keyword);
        }
        window.location.href = url;
    }
    </script>
</body>
</html>
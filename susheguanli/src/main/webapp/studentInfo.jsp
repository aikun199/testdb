<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <title>学生信息管理</title>
    <style>
        /* 全局样式重置 */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: "Microsoft YaHei", sans-serif;
            background-color: #fff; 
        }
        /* 顶部导航栏 - 匹配目标截图样式 */
        .top-nav {
            background-color: #2c3e50; 
            color: #fff;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 20px;
        }
        .top-nav h1 {
            font-size: 20px;
            margin: 0; 
        }
        .user-info {
            display: flex;
            align-items: center;
        }
        .user-info span {
            margin-right: 15px;
        }
        .user-info a {
            color: #fff;
            text-decoration: none;
        }
        /* 主容器布局 */
        .container {
            display: flex;
            min-height: calc(100vh - 50px);
        }
        /* 左侧导航栏 - 匹配目标截图样式 */
        .sidebar {
            width: 200px;
            background-color: #34495e; 
            color: #fff; 
        }
        .sidebar ul {
            list-style: none;
        }
        .sidebar li {
            padding: 15px 20px;
            cursor: pointer;
            transition: background-color 0.3s;
            border-bottom: 1px solid #2c3e50; 
        }
        .sidebar li:hover {
            background-color: #2c3e50;
        }
        .sidebar li.active {
            background-color: #007bff;
            color: #fff;
        }
        .sidebar a {
            color: #fff;
            text-decoration: none;
            display: block; 
        }
        /* 右侧主内容 */
        .main-content {
            flex: 1;
            padding: 20px;
            background-color: #fff;
        }
        /* 操作按钮组 */
        .btn-group {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
        }
        .btn {
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-right: 10px;
            transition: all 0.3s;
        }
        .btn-import {
            background-color: #17a2b8;
            color: #fff;
        }
        .btn-leave {
            background-color: #dc3545;
            color: #fff;
        }
        .btn:hover {
            opacity: 0.9;
        }
        /* 搜索区域 */
        .search-group {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
        }
        .search-group label {
            margin-right: 10px;
            font-weight: 500;
        }
        .search-group input {
            padding: 6px;
            border: 1px solid #ced4da;
            border-radius: 4px;
            margin-right: 15px;
            width: 200px;
        }
        .search-btn {
            background-color: #ffc107;
            color: #212529;
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            transition: all 0.3s;
        }
        .search-btn:hover {
            opacity: 0.9;
        }
        /* 表格样式 */
        .data-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }
        .data-table th,
        .data-table td {
            border: 1px solid #ced4da;
            padding: 10px;
            text-align: center;
        }
        .data-table th {
            background-color: #f8f9fa;
            font-weight: 500;
        }
        .data-table tr:hover {
            background-color: #f8f9fa;
        }
        /* 操作图标样式 */
        .action-icons {
            display: flex;
            justify-content: center;
            gap: 5px;
        }
        .action-icons a {
            display: inline-block;
            padding: 10px 20px;
            border-radius: 4px;
            text-decoration: none;
            transition: opacity 0.3s;
        }
        .action-icons a:hover {
            opacity: 0.8;
        }
        .icon-edit {
            background-color: #ffc107;
            color: #000;
        }
        .icon-delete {
            background-color: #dc3545;
            color: #000;
        }
        /* 分页样式 */
        .pagination {
            display: flex;
            align-items: center;
            justify-content: flex-end;
        }
        .pagination select {
            padding: 5px;
            margin-right: 10px;
            border: 1px solid #ced4da;
            border-radius: 4px;
        }
        .pagination-info {
            margin-right: 20px;
        }
        .pagination-btn {
            padding: 5px 10px;
            border: 1px solid #ced4da;
            border-radius: 4px;
            background-color: #fff;
            cursor: pointer;
            margin-right: 5px;
            transition: all 0.3s;
        }
        .pagination-btn:hover {
            background-color: #f8f9fa;
        }
        /* 模态框相关样式 */
        .modal {
            position: fixed;
            z-index: 1;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background-color: rgb(0,0,0);
            background-color: rgba(0,0,0,0.4);
            display: none;
        }
        .modal-content {
            background-color: #fefefe;
            margin: 15% auto;
            padding: 20px;
            border: 1px solid #888;
            width: 50%;
        }
        .close {
            color: #aaa;
            float: right;
            font-size: 28px;
            font-weight: bold;
        }
        .close:hover,
        .close:focus {
            color: black;
            text-decoration: none;
            cursor: pointer;
        }
    </style>
</head>
<body>
    <!-- 顶部导航栏 -->
    <div class="top-nav">
        <h1>大学生宿舍管理系统</h1>
        <div class="user-info">
            <span>当前用户：<%= session.getAttribute("username") %></span>
            <a href="logout.jsp">注销</a>
        </div>
    </div>

    <!-- 主容器 -->
    <div class="container">
        <!-- 左侧导航栏 -->
        <div class="sidebar">
            <ul>
                <li><a href="success.jsp">宿舍楼信息管理</a></li>
                <li class="active"><a href="#">学生信息管理</a></li> 
                <li><a href="employeeInfo.jsp">职工信息管理</a></li>
                <li><a href="RepairManagement.jsp">报修管理</a></li> <!-- 新增报修导航 -->
                
            </ul>
        </div>

        <!-- 右侧主内容 -->
        <div class="main-content">
            <!-- 操作按钮组 -->
            <div class="btn-group">
                <button class="btn btn-import" onclick="addModal()"><a href="studentList.jsp">添加</a></button>
            </div>

        

            <!-- 搜索区域（按钮绑定sosuo()函数） -->
            <div class="search-group">
                <label for="stuIdSearch">学号</label>
                <input type="text" id="stuIdSearch" placeholder="输入学号搜索" 
                       value="<%= request.getParameter("stuIdSearch") != null ? request.getParameter("stuIdSearch") : "" %>">
                <label for="gradeSearch">姓名</label>
                <input type="text" id="gradeSearch" placeholder="输入姓名搜索"
                       value="<%= request.getParameter("nameSearch") != null ? request.getParameter("nameSearch") : "" %>">
                <!-- 按钮点击触发sosuo()函数 -->
                <button class="search-btn" onclick="sosuo()">搜索</button>
            </div>

            <!-- 数据表格 -->
            <table class="data-table">
                <thead>
                    <tr>
                        <th><input type="checkbox" id="checkAll"></th>
                        <th>学号</th>
                        <th>姓名</th>
                        <th>性别</th>
                        <th>年级</th>
                        <th>学院</th>
                        <th>专业</th>
                        <th>宿舍号</th>
                        <th>电话</th>
                        <th>状态</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody id="tableBody">
                    <%
                        // 数据库连接信息，需替换为实际的数据库、用户名、密码
                        String url = "jdbc:mysql://localhost:3306/testdb"; 
                        String username = "root"; 
                        String password = "123456"; 
                        Connection conn = null;
                        PreparedStatement pstmt = null;
                        ResultSet rs = null;

                        // 分页参数
                        int pageSize = 10;
                        int currentPage = 1;
                        if (request.getParameter("page") != null) {
                            currentPage = Integer.parseInt(request.getParameter("page"));
                        }

                        // 获取查询参数（与搜索功能对应）
                        String stuIdSearch = request.getParameter("stuIdSearch");
                        String nameSearch = request.getParameter("nameSearch");

                        // 总记录数和总页数
                        int totalCount = 0;
                        int totalPages = 0;

                        try {
                            // 加载驱动
                            Class.forName("com.mysql.jdbc.Driver");
                            // 建立连接
                            conn = DriverManager.getConnection(url, username, password);

                            // 构建查询条件
                            StringBuilder sqlBuilder = new StringBuilder("SELECT * FROM student");
                            StringBuilder countBuilder = new StringBuilder("SELECT COUNT(*) FROM student");
                            List<String> params = new ArrayList<>();
                            
                            // 添加查询条件（学号和姓名模糊匹配）
                            if ((stuIdSearch != null && !stuIdSearch.trim().isEmpty()) || 
                                (nameSearch != null && !nameSearch.trim().isEmpty())) {
                                sqlBuilder.append(" WHERE");
                                countBuilder.append(" WHERE");
                                boolean hasCondition = false;
                                
                                // 学号查询条件
                                if (stuIdSearch != null && !stuIdSearch.trim().isEmpty()) {
                                    sqlBuilder.append(" stu_id LIKE ?");
                                    countBuilder.append(" stu_id LIKE ?");
                                    params.add("%" + stuIdSearch.trim() + "%");
                                    hasCondition = true;
                                }
                                
                                // 姓名查询条件
                                if (nameSearch != null && !nameSearch.trim().isEmpty()) {
                                    if (hasCondition) {
                                        sqlBuilder.append(" AND");
                                        countBuilder.append(" AND");
                                    }
                                    sqlBuilder.append(" stu_name LIKE ?");
                                    countBuilder.append(" stu_name LIKE ?");
                                    params.add("%" + nameSearch.trim() + "%");
                                }
                            }
                            
                            // 添加分页
                            sqlBuilder.append(" LIMIT ?, ?");

                            // 查询总记录数
                            pstmt = conn.prepareStatement(countBuilder.toString());
                            for (int i = 0; i < params.size(); i++) {
                                pstmt.setString(i + 1, params.get(i));
                            }
                            rs = pstmt.executeQuery();
                            rs.next();
                            totalCount = rs.getInt(1);
                            totalPages = (int) Math.ceil((double) totalCount / pageSize);

                            // 查询分页数据
                            pstmt = conn.prepareStatement(sqlBuilder.toString());
                            // 设置查询参数
                            for (int i = 0; i < params.size(); i++) {
                                pstmt.setString(i + 1, params.get(i));
                            }
                            // 设置分页参数
                            pstmt.setInt(params.size() + 1, (currentPage - 1) * pageSize);
                            pstmt.setInt(params.size() + 2, pageSize);
                            rs = pstmt.executeQuery();

                            // 输出数据
                            while (rs.next()) {
                    %>
                    <tr>
                        <td><input type="checkbox" class="checkItem"></td>
                        <td><%= rs.getString("stu_id") %></td>
                        <td><%= rs.getString("stu_name") %></td>
                        <td><%= rs.getString("gender") %></td>
                        <td><%= rs.getString("grade") %></td>
                        <td><%= rs.getString("college") %></td>
                        <td><%= rs.getString("major") %></td>
                        <td><%= rs.getString("dormitory") %></td>
                        <td><%= rs.getString("phone") %></td>
                        <td><%= rs.getString("status") %></td>
                        <td>
                            <div class="action-icons">
                                <!-- 编辑跳转，传递 stu_id -->
                                <a href="editStudent.jsp?stuId=<%= rs.getString("stu_id") %>" 
                                   class="icon-edit" title="编辑">编辑</a>
                                <!-- 删除跳转，带确认提示 -->
                                <a href="deleteStudent.jsp?stuId=<%= rs.getString("stu_id") %>" 
                                   class="icon-delete" 
                                   onclick="return confirm('确认删除该学生信息吗？')" title="删除">删除</a>
                            </div>
                        </td>
                    </tr>
                    <%
                            }
                            
                            // 无数据时显示提示
                            if (totalCount == 0) {
                    %>
                    <tr>
                        <td colspan="11" style="text-align:center">未找到匹配的学生信息</td>
                    </tr>
                    <%
                            }
                        } catch (ClassNotFoundException e) {
                            out.println("<tr><td colspan='11'>数据库驱动加载错误：" + e.getMessage() + "</td></tr>");
                        } catch (SQLException e) {
                            out.println("<tr><td colspan='11'>数据库操作错误：" + e.getMessage() + "</td></tr>");
                        } finally {
                            // 关闭资源
                            try {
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

            <!-- 分页区域 -->
            <div class="pagination">
                <div class="pagination-info">
                    显示第 <%= (currentPage - 1) * pageSize + 1 %> 到第 
                    <%= Math.min(currentPage * pageSize, totalCount) %> 条记录，总共 <%= totalCount %> 条记录
                </div>
                <select onchange="changePageSize(this)">
                    <option value="10" <%= pageSize == 10 ? "selected" : "" %>>10</option>
                    <option value="20" <%= pageSize == 20 ? "selected" : "" %>>20</option>
                    <option value="50" <%= pageSize == 50 ? "selected" : "" %>>50</option>
                </select>
                <button class="pagination-btn" 
                        onclick="pageChange(1)" 
                        <%= currentPage == 1 ? "disabled" : "" %>>首页</button>
                <button class="pagination-btn" 
                        onclick="pageChange(<%= currentPage - 1 %>)" 
                        <%= currentPage == 1 ? "disabled" : "" %>>上一页</button>
                <button class="pagination-btn" 
                        onclick="pageChange(<%= currentPage + 1 %>)" 
                        <%= currentPage >= totalPages ? "disabled" : "" %>>下一页</button>
                <button class="pagination-btn" 
                        onclick="pageChange(<%= totalPages %>)" 
                        <%= currentPage >= totalPages ? "disabled" : "" %>>末页</button>
            </div>
        </div>
    </div>

    <script>
        // 打开添加模态框
        function addModal() {
            document.getElementById('addModal').style.display = 'block';
        }

        // 关闭添加模态框
        function closeAddModal() {
            document.getElementById('addModal').style.display = 'none';
        }

        // 提交添加表单
        function submitAddForm(event) {
            event.preventDefault();
            
            // 创建表单数据对象
            const formData = new FormData();
            formData.append('stuId', document.getElementById('stuId').value);
            formData.append('stuName', document.getElementById('stuName').value);
            formData.append('gender', document.getElementById('gender').value);
            formData.append('grade', document.getElementById('grade').value);
            formData.append('college', document.getElementById('college').value);
            formData.append('major', document.getElementById('major').value);
            formData.append('dormitory', document.getElementById('dormitory').value);
            formData.append('phone', document.getElementById('phone').value);
            formData.append('status', document.getElementById('status').value);
            
            // 发送表单数据
            fetch('AddStudentServlet', {
                method: 'POST',
                body: formData
            })
            .then(response => response.text())
            .then(data => {
                alert(data);
                if (data.includes('成功')) {
                    closeAddModal();
                    location.reload();
                }
            })
            .catch(error => {
                console.error('添加失败:', error);
                alert('添加失败: ' + error.message);
            });
            
            return false;
        }

        // 搜索功能实现（核心：绑定到sosuo()函数）
        function sosuo() {
            const stuId = document.getElementById('stuIdSearch').value.trim();
            const name = document.getElementById('gradeSearch').value.trim();
            
            // 构建URL参数，包含学号和姓名查询条件
            let url = 'studentList.jsp?page=1';
            if (stuId) url += '&stuIdSearch=' + encodeURIComponent(stuId);
            if (name) url += '&nameSearch=' + encodeURIComponent(name);
            
            // 执行搜索跳转
            window.location.href = url;
        }

        // 分页功能（保留查询条件）
        function pageChange(pageNum) {
            const stuId = document.getElementById('stuIdSearch').value.trim();
            const name = document.getElementById('gradeSearch').value.trim();
            
            let url = 'studentList.jsp?page=' + pageNum;
            if (stuId) url += '&stuIdSearch=' + encodeURIComponent(stuId);
            if (name) url += '&nameSearch=' + encodeURIComponent(name);
            
            window.location.href = url;
        }

        // 改变每页条数
        function changePageSize(select) {
            alert('已选择每页显示 ' + select.value + ' 条');
        }

        // 删除功能
        function deleteStudent(stuId) {
            if (confirm("确认删除该学生信息吗？删除后不可恢复！")) {
                fetch('DeleteStudentServlet?stuId=' + encodeURIComponent(stuId))
                    .then(response => response.text())
                    .then(data => {
                        alert(data);
                        if (data.includes('成功')) {
                            window.location.reload();
                        }
                    })
                    .catch(error => {
                        console.error('删除失败:', error);
                        alert('删除失败: ' + error.message);
                    });
            }
        }
    </script>
</body>
</html>
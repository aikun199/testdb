<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="susheguanli.Employee" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <title>职工信息管理</title>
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
        /* 顶部导航栏 - 匹配学生管理页面样式 */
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
        /* 左侧导航栏 - 匹配学生管理页面样式 */
        .sidebar {
            width: 200px;
            background-color: #34495e;
            color: #fff;
            position: fixed; /* 固定左侧导航栏 */
            height: 100%;
            overflow-y: auto;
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
        /* 右侧主内容 - 调整为靠右布局 */
        .main-content {
            margin-left: 200px; /* 为左侧导航栏留出空间 */
            padding: 20px;
            background-color: #fff;
            min-height: 100vh;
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
        .btn-add {
            background-color: #28a745;
            color: #fff;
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
        /* 操作按钮样式 */
        .action-btn {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 4px;
            text-decoration: none;
            transition: opacity 0.3s;
            margin: 0 2px;
        }
        .action-btn:hover {
            opacity: 0.8;
        }
        .btn-edit {
            background-color: #ffc107;
            color: #000;
        }
        .btn-delete {
            background-color: #dc3545;
            color: #000;
        }
        /* 分页样式 */
        .pagination {
            display: flex;
            align-items: center;
            justify-content: flex-end;
            margin-top: 15px;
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
        .pagination-btn.active {
            background-color: #007bff;
            color: #fff;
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
                <li><a href="studentInfo.jsp">学生信息管理</a></li>
                <li class="active"><a href="employeeInfo.jsp">职工信息管理</a></li>
                <li><a href="RepairManagement.jsp">报修管理</a></li> <!-- 新增报修导航 -->
            </ul>
        </div>

        <!-- 右侧主内容 -->
        <div class="main-content">
            <div class="btn-group">
                <button class="btn btn-add" onclick="window.location.href='addEmployee.jsp'">添加</button>
            </div>
            
            <div class="search-group">
    <label for="empId">职工号：</label>
    <!-- 职工号输入框：id和name统一为empId，与后端接收参数一致 -->
    <input type="text" id="empId" name="empId" 
           placeholder="输入职工号搜索" 
           value="${param.empId}"> <!-- 回显上次搜索的职工号 -->
    
    <label for="empName">姓名：</label>
    <!-- 姓名输入框：id和name统一为empName，与后端接收参数一致 -->
    <input type="text" id="empName" name="empName" 
           placeholder="输入姓名搜索" 
           value="${param.empName}"> 
    
    <button class="search-btn" onclick="searchEmployees()">搜索</button>
</div>
            
            <table class="data-table">
                <thead>
                    <tr>
                        <th>职工号</th>
                        <th>姓名</th>
                        <th>性别</th>
                        <th>年龄</th>
                        <th>管理楼栋</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        List<Employee> employeeList = (List<Employee>) request.getAttribute("employeeList");
                        if (employeeList != null && !employeeList.isEmpty()) {
                            for (Employee employee : employeeList) {
                    %>
                    <tr>
                        <td><%= employee.getEmpId() %></td>
                        <td><%= employee.getEmpName() %></td>
                        <td><%= employee.getGender() %></td>
                        <td><%= employee.getAge() %></td>
                        <td><%= employee.getManagedBuilding() %></td>
                        <td>
                            <a href="editEmployee.jsp?empId=<%= employee.getEmpId() %>" class="action-btn btn-edit" title="编辑">编辑</a>
                            <a href="deleteEmployee.jsp?empId=<%= employee.getEmpId() %>" class="action-btn btn-delete" title="删除" onclick="return confirm('确定删除该职工信息？')">删除</a>
                        </td>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="6" style="color: red;">暂无职工信息</td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
            
            <!-- 分页信息 -->
            <p>显示第 ${currentPage} 到第 ${(currentPage-1)*pageSize+employeeList.size()} 条记录，总共 ${totalCount} 条记录</p>
            
            <!-- 分页导航 -->
            <div class="pagination">
                <a href="employeeInfo?page=1&empName=${param.empName}&managedBuilding=${param.managedBuilding}" class="pagination-btn">首页</a>
                
                <a href="employeeInfo?page=${currentPage > 1 ? currentPage - 1 : 1}&empName=${param.empName}&managedBuilding=${param.managedBuilding}"
                   class="pagination-btn"
                   ${currentPage <= 1 ? 'disabled style="opacity: 0.5; cursor: not-allowed;"' : ''}>上一页</a>
                
                <c:forEach var="pageNum" begin="${currentPage - 2 < 1 ? 1 : currentPage - 2}" 
                           end="${currentPage + 2 > totalPage ? totalPage : currentPage + 2}">
                    <a href="employeeInfo?page=${pageNum}&empName=${param.empName}&managedBuilding=${param.managedBuilding}"
                       class="pagination-btn ${pageNum == currentPage ? 'active' : ''}">${pageNum}</a>
                </c:forEach>
                
                <a href="employeeInfo?page=${currentPage < totalPage ? currentPage + 1 : totalPage}&empName=${param.empName}&managedBuilding=${param.managedBuilding}"
                   class="pagination-btn"
                   ${currentPage >= totalPage ? 'disabled style="opacity: 0.5; cursor: not-allowed;"' : ''}>下一页</a>
                
                <a href="employeeInfo?page=${totalPage}&empName=${param.empName}&managedBuilding=${param.managedBuilding}" class="pagination-btn">尾页</a>
            </div>
        </div>
    </div>
<script>
function searchEmployees() {
    const empId = document.getElementById('empId').value.trim();
    const empName = document.getElementById('empName').value.trim();
    
    let url = 'employeeInfo?page=1';
    if (empId) url += '&empId=' + encodeURIComponent(empId);
    if (empName) url += '&empName=' + encodeURIComponent(empName);
    
    window.location.href = url;
}
</script>
</body>
</html>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>删除确认</title>
    <style>
        /* 保持与系统一致的样式风格 */
        body {
            font-family: "Microsoft YaHei", sans-serif;
            background-color: #f8f9fa;
            margin: 0;
            padding: 0;
        }
        .sidebar {
            width: 180px;
            float: left;
            background-color: #2f3b4c;
            color: #fff;
            min-height: 100vh;
        }
        .sidebar a {
            display: block;
            color: #fff;
            padding: 15px;
            text-decoration: none;
            border-bottom: 1px solid #404c5b;
        }
        .sidebar a:hover {
            background-color: #404c5b;
        }
        .content {
            margin-left: 180px;
            padding: 20px;
        }
        .confirm-box {
            background-color: #fff;
            padding: 20px;
            border: 1px solid #ddd;
            border-radius: 4px;
            width: 500px;
            margin: 50px auto;
        }
        .confirm-box h3 {
            margin-bottom: 20px;
            color: #dc3545;
        }
        .btn {
            padding: 6px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-right: 10px;
        }
        .btn-confirm {
            background-color: #dc3545;
            color: #fff;
        }
        .btn-cancel {
            background-color: #6c757d;
            color: #fff;
        }
    </style>
</head>
<body>
<div class="sidebar">
    <div style="padding: 20px; font-size: 18px; border-bottom: 1px solid #404c5b;">
        大学生宿舍管理系统
    </div>
    <a href="#">宿舍楼信息管理</a>
    <a href="#">学生信息管理</a>
    <a href="#" style="background-color: #404c5b;">职工信息管理</a>
</div>
<div class="content">
    <div class="confirm-box">
        <h3>确认删除</h3>
        <p>是否确定删除该职工信息？删除后无法恢复！</p>
        <form action="${pageContext.request.contextPath}/DeleteEmployeeServlet" method="post">
            <!-- 隐藏域传递职工号 -->
            <input type="hidden" name="empId" value="${param.empId}">
            <button type="submit" class="btn btn-confirm">确定删除</button>
            <button type="button" class="btn btn-cancel" onclick="history.back()">取消</button>
        </form>
    </div>
</div>
</body>
</html>
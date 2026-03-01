<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>新增职工信息</title>
    <style>
        /* 全局样式重置 + 基础配置 */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Microsoft YaHei", sans-serif;
        }
        /* 页面基础样式 */
        body {
            background-color: #f5f7fa;
            margin: 0;
            padding: 0;
            display: flex; /* 改用flex布局，避免浮动问题 */
        }
        /* 侧边栏美化 */
        .sidebar {
            width: 200px; /* 适度加宽，更美观 */
            background: linear-gradient(180deg, #2f3b4c, #3a485c); /* 渐变背景 */
            color: #fff;
            min-height: 100vh;
            box-shadow: 2px 0 10px rgba(0, 0, 0, 0.08); /* 右侧阴影，分层 */
            transition: all 0.3s ease;
        }
        /* 侧边栏标题 */
        .sidebar .title {
            padding: 20px;
            font-size: 18px;
            border-bottom: 1px solid #404c5b;
            background-color: rgba(255, 255, 255, 0.05); /* 轻微高亮 */
            font-weight: 600;
            letter-spacing: 1px;
        }
        /* 侧边栏链接样式 */
        .sidebar a {
            display: block;
            color: #e0e6ed;
            padding: 15px 20px;
            text-decoration: none;
            border-bottom: 1px solid #404c5b;
            transition: all 0.3s ease;
            font-size: 15px;
        }
        .sidebar a:hover {
            background-color: #404c5b;
            color: #fff;
            padding-left: 25px; /* hover时缩进，交互感 */
        }
        .sidebar a.active {
            background-color: #404c5b;
            color: #fff;
            border-left: 4px solid #409eff; /* 激活态左侧标识线 */
        }
        /* 内容区域 */
        .content {
            flex: 1; /* 自适应剩余宽度 */
            padding: 30px;
            display: flex;
            align-items: flex-start;
            justify-content: center; /* 表单居中 */
        }
        /* 表单容器美化 */
        .form-container {
            background-color: #fff;
            padding: 35px;
            border: none; /* 去掉原有边框 */
            border-radius: 12px; /* 大圆角 */
            width: 550px; /* 适度加宽 */
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.08); /* 分层阴影 */
            position: relative;
            overflow: hidden;
        }
        /* 表单容器顶部装饰条 */
        .form-container::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: linear-gradient(90deg, #409eff, #66b1ff);
        }
        /* 表单标题 */
        .form-container h3 {
            font-size: 20px;
            color: #2c3e50;
            margin-bottom: 25px;
            font-weight: 600;
            position: relative;
            padding-bottom: 12px;
        }
        .form-container h3::after {
            content: "";
            position: absolute;
            bottom: 0;
            left: 0;
            width: 60px;
            height: 3px;
            background: #409eff;
            border-radius: 3px;
        }
        /* 表单项布局 */
        .form-group {
            margin-bottom: 20px;
            display: flex;
            align-items: center;
        }
        /* 标签样式 */
        .form-group label {
            display: inline-block;
            width: 90px;
            text-align: right;
            margin-right: 15px;
            color: #4a5568;
            font-weight: 500;
            font-size: 15px;
        }
        /* 输入框/下拉框美化 */
        .form-control {
            width: 320px;
            padding: 9px 15px;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            font-size: 15px;
            outline: none;
            transition: all 0.3s ease;
            background-color: #fafbfc;
        }
        /* 聚焦效果 */
        .form-control:focus {
            border-color: #409eff;
            box-shadow: 0 0 0 3px rgba(64, 158, 255, 0.1);
            background-color: #fff;
            transform: translateY(-1px);
        }
        /* 下拉框自定义箭头 */
        select.form-control {
            appearance: none;
            background: url("data:image/svg+xml;charset=utf-8,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='%234a5568' viewBox='0 0 16 16'%3E%3Cpath d='M8 11l4-4H4l4 4z'/%3E%3C/svg%3E") no-repeat right 15px center;
            padding-right: 40px;
        }
        /* 错误提示样式优化 */
        .error-msg {
            color: #dc3545;
            margin: 0 0 20px 105px; /* 对齐输入框 */
            font-size: 14px;
            padding: 8px 12px;
            background-color: #fef2f2;
            border-radius: 6px;
            border-left: 3px solid #dc3545;
            display: inline-block;
        }
        /* 按钮样式美化 */
        .btn {
            padding: 10px 25px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            color: #fff;
            font-size: 15px;
            font-weight: 500;
            transition: all 0.3s ease;
            margin-left: 105px; /* 对齐输入框 */
            margin-right: 15px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
        }
        /* 提交按钮 */
        .btn.submit {
            background: linear-gradient(135deg, #409eff, #66b1ff);
        }
        .btn.submit:hover {
            background: linear-gradient(135deg, #3390e7, #409eff);
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(64, 158, 255, 0.15);
        }
        /* 返回按钮 */
        .btn.back {
            background: linear-gradient(135deg, #6c757d, #7d878f);
        }
        .btn.back:hover {
            background: linear-gradient(135deg, #5a6268, #6c757d);
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(108, 117, 125, 0.15);
        }
        /* 按钮点击按压效果 */
        .btn:active {
            transform: translateY(0);
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
        }
    </style>
</head>
<body>
<div class="sidebar">
    <div class="title">大学生宿舍管理系统</div>
    <a href="success.jsp">宿舍楼信息管理</a>
    <a href="studentInfo.jsp">学生信息管理</a>
    <a href="employeeInfo.jsp" class="active">职工信息管理</a>
</div>
<div class="content">
    <div class="form-container">
        <h3>新增职工信息</h3>
        
        <!-- 显示错误提示 -->
        <% 
            String errorMsg = (String) request.getAttribute("errorMsg");
            if (errorMsg != null && !errorMsg.isEmpty()) {
        %>
            <div class="error-msg"><%= errorMsg %></div>
        <% } %>
        
        <!-- 表单提交路径简化，避免EL表达式问题 -->
        <form action="AddEmployeeServlet" method="post">
            <div class="form-group">
                <label for="empId">职工号：</label>
                <input type="text" id="empId" name="empId" class="form-control" required
                       value="<%= request.getAttribute("empId") != null ? request.getAttribute("empId") : "" %>"
                       placeholder="请输入职工号">
            </div>
            <div class="form-group">
                <label for="empName">姓名：</label>
                <input type="text" id="empName" name="empName" class="form-control" required
                       value="<%= request.getAttribute("empName") != null ? request.getAttribute("empName") : "" %>"
                       placeholder="请输入姓名">
            </div>
            <div class="form-group">
                <label for="gender">性别：</label>
                <select id="gender" name="gender" class="form-control" required>
                    <option value="" disabled selected style="color:#999;">请选择性别</option>
                    <option value="男">男</option>
                    <option value="女">女</option>
                </select>
            </div>
            <div class="form-group">
                <label for="age">年龄：</label>
                <input type="number" id="age" name="age" class="form-control" required min="18" max="65"
                       value="<%= request.getAttribute("age") != null ? request.getAttribute("age") : "" %>"
                       placeholder="请输入年龄（18-65）">
            </div>
            <div class="form-group">
                <label for="managedBuilding">管理楼栋：</label>
                <input type="text" id="managedBuilding" name="managedBuilding" class="form-control" required
                       value="<%= request.getAttribute("managedBuilding") != null ? request.getAttribute("managedBuilding") : "" %>"
                       placeholder="如：1号楼">
            </div>
            <button type="submit" class="btn submit">提交</button>
            <button type="button" class="btn back" onclick="location.href='employeeInfo.jsp'">返回</button>
        </form>
    </div>
</div>
</body>
</html>
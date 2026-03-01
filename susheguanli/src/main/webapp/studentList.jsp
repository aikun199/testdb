<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>添加学生信息</title>
    <style>
        /* 全局样式重置 + 基础配置 */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Microsoft YaHei", sans-serif;
        }
        /* 页面背景：柔和渐变，提升层次感 */
        body {
            background: linear-gradient(120deg, #f8f9fa, #e9ecef);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        /* 容器美化：分层阴影+圆角+内边距优化 */
        .container {
            max-width: 600px;
            width: 100%;
            background-color: #fff;
            padding: 40px 35px;
            border-radius: 12px;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.08);
            position: relative;
            overflow: hidden;
        }
        /* 容器顶部装饰条：增加视觉亮点 */
        .container::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: linear-gradient(90deg, #17a2b8, #34c6d3);
        }
        /* 标题样式优化：居中+装饰线 */
        h2 {
            font-size: 22px;
            color: #2c3e50;
            text-align: center;
            margin-bottom: 30px;
            font-weight: 600;
            position: relative;
            padding-bottom: 15px;
        }
        h2::after {
            content: "";
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 70px;
            height: 3px;
            background: #17a2b8;
            border-radius: 3px;
        }
        /* 表单项布局优化 */
        .form-group {
            margin-bottom: 20px;
            display: flex;
            align-items: center;
        }
        /* 标签样式：固定宽度+字体优化 */
        label {
            display: inline-block;
            width: 100px;
            font-weight: 500;
            color: #4a5568;
            font-size: 15px;
        }
        /* 输入框/下拉框美化：交互+样式升级 */
        input, select {
            padding: 9px 15px;
            width: 320px;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            font-size: 15px;
            outline: none;
            transition: all 0.3s ease;
            background-color: #fafbfc;
        }
        /* 聚焦效果：边框变色+轻微上浮+外发光 */
        input:focus, select:focus {
            border-color: #17a2b8;
            box-shadow: 0 0 0 3px rgba(23, 162, 184, 0.1);
            background-color: #fff;
            transform: translateY(-1px);
        }
        /* 下拉框自定义箭头：去掉原生样式 */
        select {
            appearance: none;
            background: url("data:image/svg+xml;charset=utf-8,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='%234a5568' viewBox='0 0 16 16'%3E%3Cpath d='M8 11l4-4H4l4 4z'/%3E%3C/svg%3E") no-repeat right 15px center;
            padding-right: 40px;
        }
        /* 按钮容器：对齐优化 */
        .form-group:last-child {
            margin-top: 10px;
            justify-content: center;
            margin-left: -100px; /* 抵消标签宽度，让按钮居中 */
        }
        /* 提交按钮美化：渐变+交互 */
        .btn-submit {
            background: linear-gradient(135deg, #17a2b8, #1ab6cf);
            color: white;
            border: none;
            padding: 10px 25px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 15px;
            font-weight: 500;
            transition: all 0.3s ease;
            box-shadow: 0 4px 6px rgba(23, 162, 184, 0.1);
        }
        .btn-submit:hover {
            background: linear-gradient(135deg, #138496, #17a2b8);
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(23, 162, 184, 0.15);
        }
        /* 返回按钮美化：渐变+交互 */
        .btn-back {
            background: linear-gradient(135deg, #6c757d, #7d878f);
            color: white;
            border: none;
            padding: 10px 25px;
            border-radius: 8px;
            cursor: pointer;
            margin-left: 20px;
            text-decoration: none;
            font-size: 15px;
            font-weight: 500;
            transition: all 0.3s ease;
            box-shadow: 0 4px 6px rgba(108, 117, 125, 0.1);
            display: inline-block; /* 保证padding生效 */
        }
        .btn-back:hover {
            background: linear-gradient(135deg, #5a6268, #6c757d);
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(108, 117, 125, 0.15);
        }
        /* 按钮点击按压效果 */
        .btn-submit:active, .btn-back:active {
            transform: translateY(0);
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>添加学生信息</h2>
        <form id="addForm" action="AddStudentServlet" method="post">
            <div class="form-group">
                <label for="stuId">学号：</label>
                <input type="text" id="stuId" name="stuId" required placeholder="请输入学号">
            </div>
            <div class="form-group">
                <label for="stuName">姓名：</label>
                <input type="text" id="stuName" name="stuName" required placeholder="请输入姓名">
            </div>
            <div class="form-group">
                <label for="gender">性别：</label>
                <select id="gender" name="gender" required>
                    <option value="" disabled selected style="color:#999;">请选择性别</option>
                    <option value="男">男</option>
                    <option value="女">女</option>
                </select>
            </div>
            <div class="form-group">
                <label for="grade">年级：</label>
                <input type="text" id="grade" name="grade" required placeholder="如：2024级">
            </div>
            <div class="form-group">
                <label for="college">学院：</label>
                <input type="text" id="college" name="college" required placeholder="请输入学院名称">
            </div>
            <div class="form-group">
                <label for="major">专业：</label>
                <input type="text" id="major" name="major" required placeholder="请输入专业名称">
            </div>
            <div class="form-group">
                <label for="dormitory">宿舍号：</label>
                <input type="text" id="dormitory" name="dormitory" required placeholder="如：1号楼301">
            </div>
            <div class="form-group">
                <label for="phone">电话：</label>
                <input type="text" id="phone" name="phone" required placeholder="请输入联系电话">
            </div>
            <div class="form-group">
                <label for="status">状态：</label>
                <select id="status" name="status" required>
                    <option value="" disabled selected style="color:#999;">请选择状态</option>
                    <option value="在校">在校</option>
                    <option value="离校">离校</option>
                </select>
            </div>
            <div class="form-group">
                <button type="submit" class="btn-submit">确认添加</button>
                <a href="studentInfo.jsp" class="btn-back">返回列表</a>
            </div>
        </form>
    </div>
</body>
</html>
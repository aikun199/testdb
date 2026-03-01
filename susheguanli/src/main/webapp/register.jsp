<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page pageEncoding="UTF-8" %> <!-- 新增：强制页面编码为UTF-8 -->
<html>
<head>
    <title>用户注册</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Microsoft YaHei", sans-serif;
        }
        body {
            background-color: #f0f2f5;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
            background: url(images/90.png) no-repeat fixed;
            background-size: 100% 100%;
        }
        .register-container {
            background-color: white;
            padding: 30px 40px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 400px;
        }
        .register-title {
            text-align: center;
            color: #1a73e8;
            margin-bottom: 25px;
            font-size: 24px;
            font-weight: 600;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #5f6368;
            font-size: 14px;
        }
        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #dadce0;
            border-radius: 4px;
            font-size: 15px;
            transition: border-color 0.3s;
        }
        .form-control:focus {
            outline: none;
            border-color: #1a73e8;
            box-shadow: 0 0 0 2px rgba(26, 115, 232, 0.2);
        }
        .role-select {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #dadce0;
            border-radius: 4px;
            background-color: white;
            font-size: 15px;
            color: #333;
            transition: border-color 0.3s;
        }
        .role-select:focus {
            outline: none;
            border-color: #1a73e8;
        }
        .error-message {
            color: #d93025;
            padding: 10px 0;
            text-align: center;
            border-radius: 4px;
            background-color: #fef0f0;
            margin-bottom: 15px;
        }
        .success-message {
            color: #137333;
            padding: 10px 0;
            text-align: center;
            border-radius: 4px;
            background-color: #f0fff4;
            margin-bottom: 15px;
        }
        .register-btn {
            width: 100%;
            padding: 12px;
            background-color: #1a73e8;
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            font-weight: 500;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .register-btn:hover {
            background-color: #1765cc;
        }
        .login-link {
            text-align: center;
            margin-top: 20px;
            color: #5f6368;
            font-size: 14px;
        }
        .login-link a {
            color: #1a73e8;
            text-decoration: none;
        }
        .login-link a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="register-container">
        <h1 class="register-title">新用户注册</h1>
        
        <%-- 修复：统一编码处理错误信息，避免中文乱码 --%>
        <% 
            String error = request.getParameter("error");
            // 处理编码：如果参数有值，强制转UTF-8（解决后端传递的中文乱码）
            if (error != null && !error.isEmpty()) {
                error = new String(error.getBytes("ISO-8859-1"), "UTF-8");
            }
        %>
        <% if (error != null && !error.isEmpty()) { %>
            <div class="error-message"><%= error %></div>
        <% } %>
        
        <%-- 同理修复成功消息的编码 --%>
        <% 
            String msg = request.getParameter("msg");
            if (msg != null && !msg.isEmpty()) {
                msg = new String(msg.getBytes("ISO-8859-1"), "UTF-8");
            }
        %>
        <% if (msg != null && !msg.isEmpty()) { %>
            <div class="success-message"><%= msg %></div>
        <% } %>
        
        <form action="registerCheck.jsp" method="post">
            <%-- 新增：表单提交时强制UTF-8编码 --%>
            <input type="hidden" name="charset" value="UTF-8">
            
            <div class="form-group">
                <label for="username">用户名</label>
                <input type="text" id="username" name="username" class="form-control" required />
            </div>
            
            <div class="form-group">
                <label for="password">密码</label>
                <input type="password" id="password" name="password" class="form-control" required />
            </div>
            
            <div class="form-group">
                <label for="confirmPassword">确认密码</label>
                <input type="password" id="confirmPassword" name="confirmPassword" class="form-control" required />
            </div>
            
            <div class="form-group">
                <label for="role">管理员类型</label>
                <select id="role" name="role" class="role-select" required>
                    <option value="" disabled selected>请选择管理员类型</option>
                    <option value="system">系统管理员</option>
                    <option value="dorm">宿舍管理员</option>
                </select>
            </div>
            
            <input type="submit" value="注册" class="register-btn" />
        </form>
        
        <div class="login-link">
            已有账号？<a href="login.jsp">返回登录</a>
        </div>
    </div>
</body>
</html>
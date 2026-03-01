<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>用户登录</title>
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
            background: url(images/90.png) no-repeat fixed;
            background-size: 100% 100%;
        }
        .login-container {
            background-color: white;
            padding: 30px 40px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            width: 350px;
        }
        .login-title {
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
        }
        .login-btn {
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
        .login-btn:hover {
            background-color: #1765cc;
        }
        .footer-text {
            text-align: center;
            margin-top: 20px;
            color: #5f6368;
            font-size: 13px;
        }
    </style>
</head>
<body>
    <div class="login-container">
        <h1 class="login-title">大学生宿舍管理系统</h1>
        <form action="loginCheck.jsp" method="post">
            <div class="form-group">
                <label for="username">用户名</label>
                <input type="text" id="username" name="username" class="form-control" required />
            </div>
            
            <div class="form-group">
                <label for="password">密码</label>
                <input type="password" id="password" name="password" class="form-control" required />
            </div>
            <div class="form-group">
                <label for="role">管理员类型</label>
                <select id="role" name="role" class="role-select" required>
                    <option value="" disabled selected>请选择管理员类型</option>
                    <option value="system">系统管理员</option>
                    <option value="dorm">宿舍管理员</option>
                </select>
            </div>
            <input type="submit" value="登录" class="login-btn" />
            
        </form>
        <a href="register.jsp">你还没有账号,请先注册!</a>
    </div>
</body>
</html>
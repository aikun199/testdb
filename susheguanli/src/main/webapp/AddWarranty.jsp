<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>新增报修</title>
    <style>
        /* 基础样式（与主页面保持一致风格） */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Microsoft YaHei", sans-serif;
        }
        body {
            background: #f8f9fa;
            color: #34495e;
            padding: 20px;
        }
        .form-container {
            width: 600px;
            margin: 0 auto;
            background: #fff;
            padding: 20px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            border-radius: 4px;
        }
        .form-container h2 {
            margin-bottom: 20px;
            border-left: 4px solid #2c3e50;
            padding-left: 10px;
            font-size: 1.2rem;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: inline-block;
            width: 100px;
            text-align: right;
            margin-right: 10px;
        }
        .form-group input,
        .form-group textarea {
            width: 300px;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        .form-group textarea {
            height: 80px;
        }
        .btn-group {
            padding-left: 110px;
        }
        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            color: #fff;
            margin-right: 10px;
        }
        .btn-primary {
            background: #1abc9c;
        }
        .btn-primary:hover {
            background: #16a085;
        }
        .btn-cancel {
            background: #e74c3c;
        }
        .btn-cancel:hover {
            background: #c0392b;
        }
        .error-message {
            color: red;
            margin-left: 110px;
            margin-top: 5px;
        }
    </style>
</head>
<body>
    <div class="form-container">
        <h2>新增报修</h2>
        
        <form action="SaveRepair.jsp" method="post">
            <div class="form-group">
                <label for="repairNo">报修单号：</label>
                <input type="text" id="repairNo" name="repairNo" required>
            </div>
            
            <div class="form-group">
                <label for="buildingNo">宿舍楼栋号：</label>
                <input type="number" id="buildingNo" name="buildingNo" min="1" required>
            </div>
            
            <div class="form-group">
                <label for="roomNo">房间号：</label>
                <input type="text" id="roomNo" name="roomNo" required>
            </div>
            
            <div class="form-group">
                <label for="reporter">报修人：</label>
                <input type="text" id="reporter" name="reporter" required>
            </div>
            
            <div class="form-group">
                <label for="content">报修内容：</label>
                <textarea id="content" name="content" required></textarea>
            </div>
            
            <div class="btn-group">
                <button type="submit" class="btn btn-primary">提交</button>
                <button type="button" class="btn btn-cancel" onclick="window.history.back()">取消</button>
            </div>
        </form>
    </div>
</body>
</html>
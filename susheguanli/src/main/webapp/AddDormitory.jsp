<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>新增宿舍楼</title>
    <style>
        /* 全局样式重置 */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Microsoft YaHei", sans-serif;
        }
        /* 页面背景：添加轻微渐变，提升层次感 */
        body {
            background: linear-gradient(120deg, #f5f7fa, #e4e8f0);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
        }
        /* 核心：弹窗容器升级美化 */
        .form-container {
            width: 500px;
            background: #fff;
            padding: 40px 30px; /* 增加内边距，更宽松 */
            border-radius: 12px; /* 更大的圆角，更柔和 */
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.08); /* 分层阴影，更立体 */
            position: relative;
            overflow: hidden;
        }
        /* 弹窗顶部装饰条：增加视觉亮点 */
        .form-container::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(90deg, #27ae60, #3498db);
        }
        /* 表单标题样式升级 */
        .form-title {
            font-size: 1.6rem;
            color: #2c3e50;
            margin-bottom: 30px;
            font-weight: 600;
            text-align: center; /* 标题居中 */
            position: relative;
            padding-bottom: 15px;
        }
        /* 标题下方装饰线 */
        .form-title::after {
            content: "";
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 60px;
            height: 3px;
            background: #3498db;
            border-radius: 3px;
        }
        /* 表单行样式优化 */
        .form-group {
            margin-bottom: 22px;
            display: flex;
            align-items: center;
        }
        /* 标签样式优化 */
        .form-group label {
            width: 90px; /* 微调宽度，更适配 */
            text-align: right;
            padding-right: 18px;
            color: #4a5568; /* 更柔和的文字色 */
            font-size: 1rem;
            font-weight: 500;
        }
        /* 输入框/下拉框样式升级 */
        .form-control {
            flex: 1;
            padding: 10px 15px; /* 增加内边距，手感更好 */
            border: 1px solid #e2e8f0; /* 更浅的边框色 */
            border-radius: 8px; /* 更大的圆角 */
            font-size: 1rem;
            outline: none;
            transition: all 0.3s ease; /* 全属性过渡，更丝滑 */
            background-color: #fafbfc;
        }
        /* 输入框聚焦效果升级 */
        .form-control:focus {
            border-color: #3498db;
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1); /* 外发光效果更细腻 */
            background-color: #fff;
            transform: translateY(-1px); /* 轻微上浮，交互感更强 */
        }
        /* 下拉框单独优化 */
        .form-control select {
            appearance: none; /* 去掉默认下拉箭头 */
            background: url("data:image/svg+xml;charset=utf-8,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='%234a5568' viewBox='0 0 16 16'%3E%3Cpath d='M8 11l4-4H4l4 4z'/%3E%3C/svg%3E") no-repeat right 15px center;
            padding-right: 40px; /* 给自定义箭头留空间 */
        }
        /* 按钮容器优化 */
        .btn-group {
            display: flex;
            justify-content: center;
            gap: 20px; /* 增大按钮间距 */
            margin-top: 35px;
            padding-top: 20px;
            border-top: 1px solid #f0f2f5; /* 顶部分隔线，分层 */
        }
        /* 按钮样式升级 */
        .btn {
            padding: 11px 28px; /* 增大按钮尺寸，手感更好 */
            border: none;
            border-radius: 8px; /* 圆角和输入框统一 */
            cursor: pointer;
            font-size: 1rem;
            color: #fff;
            text-decoration: none;
            transition: all 0.3s ease;
            font-weight: 500;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05); /* 按钮轻微阴影 */
        }
        /* 保存按钮美化 */
        .btn-save {
            background: linear-gradient(135deg, #27ae60, #2ecc71); /* 渐变背景 */
        }
        .btn-save:hover {
            background: linear-gradient(135deg, #219653, #27ae60);
            transform: translateY(-2px); /* 上浮效果 */
            box-shadow: 0 6px 12px rgba(46, 204, 113, 0.15); /* hover阴影 */
        }
        /* 取消按钮美化 */
        .btn-cancel {
            background: linear-gradient(135deg, #7f8c8d, #95a5a6);
        }
        .btn-cancel:hover {
            background: linear-gradient(135deg, #6c7a7b, #7f8c8d);
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(149, 165, 166, 0.15);
        }
        /* 按钮点击按压效果 */
        .btn:active {
            transform: translateY(0);
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
        }
    </style>
</head>
<body>
    <!-- 弹窗容器包裹所有内容 -->
    <div class="form-container">
        <h2 class="form-title">新增宿舍楼信息</h2>
        
        <!-- 保留正确的Servlet提交地址 -->
        <form action="${pageContext.request.contextPath}/AddDormitoryServlet" method="post">
            <div class="form-group">
                <label>宿舍楼名称：</label>
                <input type="text" name="building_name" class="form-control" required placeholder="请输入宿舍楼名称">
            </div>
            <div class="form-group">
                <label>栋号：</label>
                <input type="number" name="building_no" class="form-control" required placeholder="如：1">
            </div>
            <div class="form-group">
                <label>房间号：</label>
                <input type="text" name="room_no" class="form-control" required placeholder="如：301">
            </div>
            <div class="form-group">
                <label>楼层：</label>
                <input type="number" name="floor" class="form-control" required placeholder="如：3">
            </div>
            <div class="form-group">
                <label>类型：</label>
                <select name="type" class="form-control" required>
                    <option value="" disabled selected style="color:#999;">请选择宿舍类型</option>
                    <option value="四人间">四人间</option>
                    <option value="六人间">六人间</option>
                </select>
            </div>
            <div class="form-group">
                <label>容量：</label>
                <input type="number" name="capacity" class="form-control" required placeholder="如：4">
            </div>
            <div class="form-group">
                <label>已入住：</label>
                <input type="number" name="occupied" value="0" class="form-control" required placeholder="如：0">
            </div>
            <div class="form-group">
                <label>状态：</label>
                <select name="status" class="form-control" required>
                    <option value="" disabled selected style="color:#999;">请选择宿舍状态</option>
                    <option value="可用">可用</option>
                    <option value="维修中">维修中</option>
                </select>
            </div>
            <!-- 按钮容器 -->
            <div class="btn-group">
                <button type="submit" class="btn btn-save">保存</button>
                <a href="success.jsp" class="btn btn-cancel">取消</a>
            </div>
        </form>
    </div>
</body>
</html>
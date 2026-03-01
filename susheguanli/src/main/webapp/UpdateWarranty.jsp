<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>修改结果</title>
    <style>
        body {
            font-family: "Microsoft YaHei", sans-serif;
            padding: 20px;
            background: #f8f9fa;
        }
        .result-container {
            max-width: 600px;
            margin: 50px auto;
            padding: 20px;
            background: #fff;
            border-radius: 4px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .btn {
            display: inline-block;
            padding: 8px 16px;
            background: #2c3e50;
            color: #fff;
            text-decoration: none;
            border-radius: 4px;
            margin-top: 20px;
        }
        .btn:hover {
            background: #34495e;
        }
    </style>
</head>
<body>
    <div class="result-container">
        <%
            // 获取表单提交的参数
            String id = request.getParameter("id");
            String buildingNo = request.getParameter("buildingNo");
            String roomNo = request.getParameter("roomNo");
            String content = request.getParameter("content");
            String reporter = request.getParameter("reporter");
            String status = request.getParameter("status");

            // 验证参数是否完整
            if (id == null || buildingNo == null || roomNo == null || 
                content == null || reporter == null || status == null) {
                out.println("<h3 style='color:red;'>参数不完整，修改失败！</h3>");
                out.println("<a href='RepairManagement.jsp' class='btn'>返回列表</a>");
                return;
            }

            // 数据库连接配置（请替换为你的实际数据库信息）
            String url = "jdbc:mysql://localhost:3306/testdb?useSSL=false&serverTimezone=UTC";
            String dbUser = "root";
            String dbPass = "123456";

            Connection conn = null;
            PreparedStatement pstmt = null;

            try {
                // 加载数据库驱动
                Class.forName("com.mysql.jdbc.Driver");
                // 建立数据库连接
                conn = DriverManager.getConnection(url, dbUser, dbPass);
                
                // 编写更新SQL语句
                String sql = "UPDATE repair SET building_no = ?, room_no = ?, content = ?, " +
                             "reporter = ?, status = ? WHERE id = ?";
                pstmt = conn.prepareStatement(sql);
                pstmt.setInt(1, Integer.parseInt(buildingNo));
                pstmt.setString(2, roomNo);
                pstmt.setString(3, content);
                pstmt.setString(4, reporter);
                pstmt.setString(5, status);
                pstmt.setString(6, id);

                // 执行更新操作
                int rowsAffected = pstmt.executeUpdate();
                if (rowsAffected > 0) {
                    out.println("<h3 style='color:green;'>报修单修改成功！</h3>");
                } else {
                    out.println("<h3 style='color:red;'>修改失败，未找到对应的报修单记录！</h3>");
                }
            } catch (NumberFormatException e) {
                out.println("<h3 style='color:red;'>楼栋号格式错误，请输入有效的数字！</h3>");
            } catch (Exception e) {
                e.printStackTrace();
                out.println("<h3 style='color:red;'>数据库操作错误：" + e.getMessage() + "</h3>");
            } finally {
                // 关闭数据库资源
                try {
                    if (pstmt != null) pstmt.close();
                    if (conn != null) conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        %>
        <a href="RepairManagement.jsp" class="btn">返回报修管理列表</a>
    </div>
</body>
</html>
    
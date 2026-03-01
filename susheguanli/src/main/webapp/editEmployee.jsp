<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="susheguanli.Employee" %>
<%@ page import="susheguanli.DBUtil" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>编辑职工信息</title>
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
        .form-container {
            background-color: #fff;
            padding: 20px;
            border: 1px solid #ddd;
            border-radius: 4px;
            width: 500px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: inline-block;
            width: 80px;
            text-align: right;
            margin-right: 10px;
        }
        .form-control {
            width: 300px;
            padding: 6px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        .btn {
            padding: 6px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-left: 90px;
        }
        .btn-submit {
            background-color: #007bff;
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
    <div class="form-container">
        <h3>编辑职工信息</h3>
        <%
            String empId = request.getParameter("empId");
            Employee employee = null;
            
            // 从数据库查询职工信息
            Connection conn = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;
            
            try {
                conn = DBUtil.getConnection();
                String sql = "SELECT * FROM employee WHERE emp_id = ?";
                pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, empId);
                rs = pstmt.executeQuery();
                
                if (rs.next()) {
                    employee = new Employee(
                        rs.getString("emp_id"),
                        rs.getString("emp_name"),
                        rs.getString("gender"),
                        rs.getInt("age"),
                        rs.getString("managed_building")
                    );
                }
            } catch (SQLException e) {
                e.printStackTrace();
            } finally {
                try { if (rs != null) rs.close(); } catch (SQLException e) {}
                try { if (pstmt != null) pstmt.close(); } catch (SQLException e) {}
                try { if (conn != null) conn.close(); } catch (SQLException e) {}
            }
            
            // 如果未找到职工信息
            if (employee == null) {
        %>
            <p style="color: red;">未找到该职工信息</p>
            <a href="employeeInfo.jsp">返回职工列表</a>
        <%
            } else {
        %>
        <form action="${pageContext.request.contextPath}/UpdateEmployeeServlet" method="post">
            <!-- 职工号设为隐藏域，不可编辑 -->
            <input type="hidden" name="empId" value="<%= employee.getEmpId() %>">
            
            <div class="form-group">
                <label for="empName">姓名：</label>
                <input type="text" id="empName" name="empName" class="form-control" 
                       value="<%= employee.getEmpName() %>" required>
            </div>
            <div class="form-group">
                <label for="gender">性别：</label>
                <select id="gender" name="gender" class="form-control" required>
                    <option value="男" <%= "男".equals(employee.getGender()) ? "selected" : "" %>>男</option>
                    <option value="女" <%= "女".equals(employee.getGender()) ? "selected" : "" %>>女</option>
                </select>
            </div>
            <div class="form-group">
                <label for="age">年龄：</label>
                <input type="number" id="age" name="age" class="form-control" 
                       value="<%= employee.getAge() %>" required>
            </div>
            <div class="form-group">
                <label for="managedBuilding">管理楼栋：</label>
                <input type="text" id="managedBuilding" name="managedBuilding" class="form-control" 
                       value="<%= employee.getManagedBuilding() %>" required>
            </div>
            <button type="submit" class="btn btn-submit">提交修改</button>
            <button type="button" class="btn btn-cancel" onclick="history.back()">返回</button>
        </form>
        <%
            }
        %>
    </div>
</div>
</body>
</html>
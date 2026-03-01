<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*,susheguanli.DBUtil" %>
<!DOCTYPE html>
<html>
<head>
    <title>处理报修</title>
    <style>
        /* 样式与系统保持一致 */
        body {
            font-family: "Microsoft YaHei", sans-serif;
            padding: 20px;
        }
        .container {
            max-width: 600px;
            margin: 0 auto;
            background: #fff;
            padding: 20px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            border-radius: 4px;
        }
        h2 {
            margin-bottom: 20px;
            border-left: 4px solid #2c3e50;
            padding-left: 10px;
            font-size: 1.2rem;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        .form-control {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        .btn-group {
            margin-top: 20px;
        }
        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            color: white;
            cursor: pointer;
            margin-right: 10px;
        }
        .btn-primary {
            background-color: #007bff;
        }
        .btn-cancel {
            background-color: #6c757d;
        }
        .status-tag {
            display: inline-block;
            padding: 3px 8px;
            border-radius: 4px;
            color: white;
            font-size: 12px;
        }
        .status-pending { background-color: #ffc107; } /* 待处理 */
        .status-processing { background-color: #17a2b8; } /* 处理中 */
        .status-completed { background-color: #28a745; } /* 已完成 */
    </style>
</head>
<body>
    <div class="container">
        <h2>处理报修</h2>
        
        <%
            // 获取报修ID参数
            String repairId = request.getParameter("id");
            if (repairId == null || repairId.isEmpty()) {
                out.println("<p style=\"color: red;\">错误：未提供报修ID</p>");
                return;
            }
            
            Connection conn = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;
            
            try {
                conn = DBUtil.getConnection();
                // 查询报修详情
                String sql = "SELECT * FROM repair WHERE id = ?";
                pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, repairId);
                rs = pstmt.executeQuery();
                
                if (rs.next()) {
        %>
        
        <form action="UpdateRepairStatus.jsp" method="post">
            <input type="hidden" name="id" value="<%= rs.getString("id") %>">
            
            <div class="form-group">
                <label class="form-label">报修单号：</label>
                <span><%= rs.getString("repair_no") %></span>
            </div>
            
            <div class="form-group">
                <label class="form-label">宿舍楼栋号：</label>
                <span><%= rs.getInt("building_no") %></span>
            </div>
            
            <div class="form-group">
                <label class="form-label">房间号：</label>
                <span><%= rs.getString("room_no") %></span>
            </div>
            
            <div class="form-group">
                <label class="form-label">报修内容：</label>
                <div style="padding: 8px; background-color: #f8f9fa; border-radius: 4px;">
                    <%= rs.getString("content") %>
                </div>
            </div>
            
            <div class="form-group">
                <label class="form-label">当前状态：</label>
                <span class="status-tag 
                    <%= "待处理".equals(rs.getString("status")) ? "status-pending" : 
                        "处理中".equals(rs.getString("status")) ? "status-processing" : 
                        "已完成".equals(rs.getString("status")) ? "status-completed" : "" %>">
                    <%= rs.getString("status") %>
                </span>
            </div>
            
            <div class="form-group">
                <label class="form-label">处理状态：</label>
                <select class="form-control" name="status">
                    <option value="待处理" <%= "待处理".equals(rs.getString("status")) ? "selected" : "" %>>待处理</option>
                    <option value="处理中" <%= "处理中".equals(rs.getString("status")) ? "selected" : "" %>>处理中</option>
                    <option value="已完成" <%= "已完成".equals(rs.getString("status")) ? "selected" : "" %>>已完成</option>
                </select>
            </div>
            
            <div class="form-group">
                <label class="form-label">处理备注：</label>
                <textarea class="form-control" name="remark" rows="4"><%= rs.getString("remark") == null ? "" : rs.getString("remark") %></textarea>
            </div>
            
            <div class="btn-group">
                <button type="submit" class="btn btn-primary">提交处理</button>
                <button type="button" class="btn btn-cancel" onclick="window.location.href='WarrantyDetail.jsp?id=<%= rs.getString("id") %>'">取消</button>
            </div>
        </form>
        
        <%
                } else {
                    out.println("<p style=\"color: red;\">未找到该报修记录</p>");
                }
            } catch (SQLException e) {
                e.printStackTrace();
                out.println("<p style=\"color: red;\">数据库查询错误：" + e.getMessage() + "</p>");
            } finally {
                try {
                    if (rs != null) rs.close();
                    if (pstmt != null) pstmt.close();
                    if (conn != null) conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        %>
    </div>
</body>
</html>
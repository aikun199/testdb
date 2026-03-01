<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*,susheguanli.DBUtil" %>
<!DOCTYPE html>
<html>
<head>
    <title>报修详情</title>
    <style>
        /* 样式与系统保持一致 */
        body {
            font-family: "Microsoft YaHei", sans-serif;
            padding: 20px;
        }
        .container {
            max-width: 800px;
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
        .detail-row {
            display: flex;
            margin-bottom: 15px;
            padding-bottom: 10px;
            border-bottom: 1px solid #eee;
        }
        .detail-label {
            width: 120px;
            font-weight: bold;
        }
        .detail-value {
            flex: 1;
        }
        .back-btn {
            display: inline-block;
            padding: 8px 16px;
            background-color: #6c757d;
            color: white;
            border-radius: 4px;
            text-decoration: none;
            margin-top: 20px;
        }
        .back-btn:hover {
            background-color: #5a6268;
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
        <a href="RepairManagement.jsp" class="back-btn">返回列表</a>
        
        <h2>报修详情</h2>
        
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
        <div class="detail-row">
            <div class="detail-label">报修单号：</div>
            <div class="detail-value"><%= rs.getString("repair_no") %></div>
        </div>
        <div class="detail-row">
            <div class="detail-label">宿舍楼栋号：</div>
            <div class="detail-value"><%= rs.getInt("building_no") %></div>
        </div>
        <div class="detail-row">
            <div class="detail-label">房间号：</div>
            <div class="detail-value"><%= rs.getString("room_no") %></div>
        </div>
        <div class="detail-row">
            <div class="detail-label">报修人：</div>
            <div class="detail-value"><%= rs.getString("reporter") %></div>
        </div>
        <div class="detail-row">
            <div class="detail-label">报修内容：</div>
            <div class="detail-value"><%= rs.getString("content") %></div>
        </div>
        <div class="detail-row">
            <div class="detail-label">报修状态：</div>
            <div class="detail-value">
                <span class="status-tag 
                    <%= "待处理".equals(rs.getString("status")) ? "status-pending" : 
                        "处理中".equals(rs.getString("status")) ? "status-processing" : 
                        "已完成".equals(rs.getString("status")) ? "status-completed" : "" %>">
                    <%= rs.getString("status") %>
                </span>
            </div>
        </div>
        <div class="detail-row">
            <div class="detail-label">处理备注：</div>
            <div class="detail-value"><%= rs.getString("remark") == null ? "无" : rs.getString("remark") %></div>
        </div>
        <div class="detail-row">
            <div class="detail-label">报修时间：</div>
            <div class="detail-value"><%= rs.getTimestamp("create_time") %></div>
        </div>
        <div class="detail-row">
            <div class="detail-label">处理时间：</div>
            <div class="detail-value"><%= rs.getTimestamp("complete_time") == null ? "未处理" : rs.getTimestamp("complete_time") %></div>
        </div>
        
        <!-- 根据状态显示不同操作按钮 -->
        <% if ("待处理".equals(rs.getString("status")) || "处理中".equals(rs.getString("status"))) { %>
        <div style="margin-top: 20px;">
            <button onclick="window.location.href='EditRepair.jsp?id=<%= rs.getString("id") %>'">
                处理报修
            </button>
        </div>
        <% } %>
        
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
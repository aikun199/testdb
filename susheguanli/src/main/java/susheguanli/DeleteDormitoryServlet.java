package susheguanli;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Arrays;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DeleteDormitoryServlet")
public class DeleteDormitoryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // 处理GET请求（保留原逻辑，可用于兼容或测试）
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // 调用核心处理方法
        processDelete(request, response);
    }
    
    // 新增：处理POST请求（前端删除功能使用的请求方式）
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // 调用核心处理方法（与GET共用同一套逻辑）
        processDelete(request, response);
    }
    
    // 核心删除逻辑（提取为独立方法，避免代码重复）
    private void processDelete(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");
        
        // 记录请求日志（区分GET/POST）
        System.out.println("DeleteDormitoryServlet 接收到" + 
                          (request.getMethod().equals("POST") ? "POST" : "GET") + 
                          "请求: " + request.getQueryString());
        
        String idsParam = request.getParameter("ids");
        if (idsParam == null || idsParam.trim().isEmpty()) {
            response.getWriter().write("删除失败：未提供要删除的ID");
            return;
        }
        
        List<String> idList = Arrays.asList(idsParam.split(","));
        if (idList.isEmpty() || (idList.size() == 1 && idList.get(0).isEmpty())) {
            response.getWriter().write("删除失败：无效的ID格式");
            return;
        }
        
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            conn = DBUtil.getConnection();
            conn.setAutoCommit(false); // 开启事务
            
            // 检查ID是否存在
            StringBuilder checkSql = new StringBuilder("SELECT COUNT(*) FROM dormitory WHERE id IN (");
            for (int i = 0; i < idList.size(); i++) {
                checkSql.append("?");
                if (i < idList.size() - 1) checkSql.append(",");
            }
            checkSql.append(")");
            
            pstmt = conn.prepareStatement(checkSql.toString());
            for (int i = 0; i < idList.size(); i++) {
                pstmt.setString(i + 1, idList.get(i));
            }
            
            rs = pstmt.executeQuery();
            int count = 0;
            if (rs.next()) {
                count = rs.getInt(1);
            }
            
            if (count == 0) {
                response.getWriter().write("删除失败：未找到指定的记录");
                return;
            }
            
            // 执行删除操作
            pstmt.close();
            rs.close();
            
            StringBuilder deleteSql = new StringBuilder("DELETE FROM dormitory WHERE id IN (");
            for (int i = 0; i < idList.size(); i++) {
                deleteSql.append("?");
                if (i < idList.size() - 1) deleteSql.append(",");
            }
            deleteSql.append(")");
            
            pstmt = conn.prepareStatement(deleteSql.toString());
            for (int i = 0; i < idList.size(); i++) {
                pstmt.setString(i + 1, idList.get(i));
            }
            
            int rowsAffected = pstmt.executeUpdate();
            conn.commit();
            
            if (rowsAffected > 0) {
                response.getWriter().write("删除成功：已删除 " + rowsAffected + " 条记录");
            } else {
                response.getWriter().write("删除失败：未删除任何记录");
            }
            
        } catch (SQLException e) {
            // 回滚事务
            try {
                if (conn != null && !conn.isClosed()) {
                    conn.rollback();
                    System.out.println("事务已回滚");
                }
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            
            // 记录详细错误信息
            System.err.println("删除宿舍楼时发生SQL异常: " + e.getMessage());
            e.printStackTrace();
            
            // 根据错误类型返回不同的错误信息
            if (e.getMessage().contains("foreign key constraint fails")) {
                response.getWriter().write("删除失败：该宿舍楼已关联学生信息，无法直接删除");
            } else {
                response.getWriter().write("删除失败：数据库错误 - " + e.getMessage());
            }
        } catch (Exception e) {
            System.err.println("删除宿舍楼时发生未知异常: " + e.getMessage());
            e.printStackTrace();
            response.getWriter().write("删除失败：发生未知错误 - " + e.getMessage());
        } finally {
            // 关闭资源
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
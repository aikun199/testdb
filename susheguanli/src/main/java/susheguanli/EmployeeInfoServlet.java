package susheguanli;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/employeeInfo")
public class EmployeeInfoServlet extends HttpServlet {
    private static final int PAGE_SIZE = 10; // 每页显示10条

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. 强制设置请求编码为UTF-8，解决中文参数乱码
        request.setCharacterEncoding("UTF-8");
        
        // 2. 接收前端传递的搜索参数（empId=职工号，empName=姓名）
        // 注意：参数名必须与前端URL中的参数名完全一致
        String empId = getParam(request, "empId");
        String empName = getParam(request, "empName");
        int currentPage = getPageParam(request);
        
        // 打印日志，确认参数是否正确接收（便于调试）
        System.out.println("搜索参数：empId=" + empId + "，empName=" + empName + "，当前页=" + currentPage);

        // 3. 调用DAO层执行查询（仅传递empId和empName，无需其他参数）
        EmployeeDAO employeeDAO = new EmployeeDAO();
        // 核心：查询符合条件的职工列表（带分页）
        List<Employee> employeeList = employeeDAO.getEmployeeList(empId, empName, "", currentPage, PAGE_SIZE);
        // 核心：查询符合条件的总记录数（用于分页）
        int totalCount = employeeDAO.getTotalCount(empId, empName, "");
        int totalPage = (int) Math.ceil((double) totalCount / PAGE_SIZE); // 计算总页数

        // 4. 将查询结果和参数回显到前端
        request.setAttribute("employeeList", employeeList); // 职工列表
        request.setAttribute("currentPage", currentPage);   // 当前页
        request.setAttribute("totalPage", totalPage);       // 总页数
        request.setAttribute("totalCount", totalCount);     // 总记录数
        request.setAttribute("pageSize", PAGE_SIZE);        // 每页条数
        request.setAttribute("empId", empId);               // 回显职工号搜索条件
        request.setAttribute("empName", empName);           // 回显姓名搜索条件

        // 5. 转发到JSP页面显示结果
        request.getRequestDispatcher("employeeInfo.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response); // POST请求复用GET逻辑
    }

    // 工具方法：安全获取参数（为空时返回空字符串，避免null）
    private String getParam(HttpServletRequest request, String paramName) {
        String value = request.getParameter(paramName);
        return (value == null || value.trim().isEmpty()) ? "" : value.trim();
    }

    // 工具方法：获取页码（默认第1页）
    private int getPageParam(HttpServletRequest request) {
        String pageStr = request.getParameter("page");
        if (pageStr == null || pageStr.trim().isEmpty()) {
            return 1;
        }
        // 防止页码格式错误导致崩溃
        try {
            return Integer.parseInt(pageStr.trim());
        } catch (NumberFormatException e) {
            return 1;
        }
    }
}
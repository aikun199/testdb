package susheguanli;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/AddEmployeeServlet")
public class AddEmployeeServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. 设置编码，解决中文乱码
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 2. 获取表单参数并暂存（用于提交失败时回显）
        String empId = request.getParameter("empId").trim();
        String empName = request.getParameter("empName").trim();
        String gender = request.getParameter("gender");
        String ageStr = request.getParameter("age").trim();
        String managedBuilding = request.getParameter("managedBuilding").trim();

        // 暂存参数到request，用于回显
        request.setAttribute("empId", empId);
        request.setAttribute("empName", empName);
        request.setAttribute("managedBuilding", managedBuilding);
        if (!ageStr.isEmpty()) {
            request.setAttribute("age", ageStr);
        }

        // 3. 数据校验
        try {
            // 校验职工号
            if (empId.isEmpty()) {
                throw new RuntimeException("职工号不能为空");
            }
            // 校验姓名
            if (empName.isEmpty()) {
                throw new RuntimeException("姓名不能为空");
            }
            // 校验年龄
            int age = Integer.parseInt(ageStr);
            if (age < 18 || age > 65) {
                throw new RuntimeException("年龄必须在18-65之间");
            }
            // 校验管理楼栋
            if (managedBuilding.isEmpty()) {
                throw new RuntimeException("管理楼栋不能为空");
            }

            // 4. 调用DAO检查职工号是否重复
            EmployeeDAO dao = new EmployeeDAO();
            if (dao.checkEmpIdExists(empId)) {
                throw new RuntimeException("职工号已存在，请更换");
            }

            // 5. 封装数据并添加到数据库
            Employee employee = new Employee(empId, empName, gender, age, managedBuilding);
            dao.addEmployee(employee);

            // 6. 添加成功，跳转到职工列表页
            response.sendRedirect("employeeInfo.jsp");

        } catch (NumberFormatException e) {
            // 年龄格式错误
            request.setAttribute("errorMsg", "年龄必须是数字");
            request.getRequestDispatcher("addEmployee.jsp").forward(request, response);
        } catch (RuntimeException e) {
            // 其他校验错误（如空值、重复等）
            request.setAttribute("errorMsg", e.getMessage());
            request.getRequestDispatcher("addEmployee.jsp").forward(request, response);
        } catch (Exception e) {
            // 数据库操作异常
            e.printStackTrace();
            request.setAttribute("errorMsg", "添加失败：" + e.getMessage());
            request.getRequestDispatcher("addEmployee.jsp").forward(request, response);
        }
    }

    // 禁止GET请求访问
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect("addEmployee.jsp");
    }
}
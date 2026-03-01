package susheguanli;


import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/studentInfo")
public class StudentInfoServlet extends HttpServlet {
    private static final int PAGE_SIZE = 10; // 每页显示记录数

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String stuIdSearch = request.getParameter("stuId");
        String gradeSearch = request.getParameter("grade");
        String pageStr = request.getParameter("page");
        int page = 1;
        if (pageStr != null && !pageStr.trim().isEmpty()) {
            page = Integer.parseInt(pageStr);
        }

        StudentDAO studentDAO = new StudentDAO();
        List<Student> studentList = studentDAO.getStudentList(stuIdSearch, gradeSearch, page, PAGE_SIZE);
        int totalCount = studentDAO.getTotalCount(stuIdSearch, gradeSearch);
        int totalPage = (int) Math.ceil((double) totalCount / PAGE_SIZE);

        request.setAttribute("studentList", studentList);
        request.setAttribute("stuIdSearch", stuIdSearch);
        request.setAttribute("gradeSearch", gradeSearch);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPage", totalPage);
        request.setAttribute("totalCount", totalCount);
        request.setAttribute("pageSize", PAGE_SIZE);

        request.getRequestDispatcher("studentInfo.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
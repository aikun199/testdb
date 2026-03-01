package susheguanli;


import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {
    // 获取学生信息列表（支持分页和搜索）
    public List<Student> getStudentList(String stuIdSearch, String gradeSearch, int page, int pageSize) {
        List<Student> studentList = new ArrayList<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        String sql = "SELECT stu_id, stu_name, gender, grade, college, major, dormitory, phone, status " +
                     "FROM student " +
                     "WHERE 1=1 ";
        if (stuIdSearch != null && !stuIdSearch.trim().isEmpty()) {
            sql += "AND stu_id LIKE ? ";
        }
        if (gradeSearch != null && !gradeSearch.trim().isEmpty()) {
            sql += "AND grade LIKE ? ";
        }
        sql += "LIMIT ?, ?";

        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            int paramIndex = 1;
            if (stuIdSearch != null && !stuIdSearch.trim().isEmpty()) {
                pstmt.setString(paramIndex++, "%" + stuIdSearch + "%");
            }
            if (gradeSearch != null && !gradeSearch.trim().isEmpty()) {
                pstmt.setString(paramIndex++, "%" + gradeSearch + "%");
            }
            pstmt.setInt(paramIndex++, (page - 1) * pageSize);
            pstmt.setInt(paramIndex, pageSize);

            rs = pstmt.executeQuery();
            while (rs.next()) {
                Student student = new Student();
                student.setStuId(rs.getString("stu_id"));
                student.setStuName(rs.getString("stu_name"));
                student.setGender(rs.getString("gender"));
                student.setGrade(rs.getString("grade"));
                student.setCollege(rs.getString("college"));
                student.setMajor(rs.getString("major"));
                student.setDormitory(rs.getString("dormitory"));
                student.setPhone(rs.getString("phone"));
                student.setStatus(rs.getString("status"));
                studentList.add(student);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn);
            if (pstmt != null) {
                try {
                    pstmt.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
            if (rs != null) {
                try {
                    rs.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
        return studentList;
    }

    // 获取学生总记录数（支持搜索条件）
    public int getTotalCount(String stuIdSearch, String gradeSearch) {
        int count = 0;
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        String sql = "SELECT COUNT(*) FROM student WHERE 1=1 ";
        if (stuIdSearch != null && !stuIdSearch.trim().isEmpty()) {
            sql += "AND stu_id LIKE ? ";
        }
        if (gradeSearch != null && !gradeSearch.trim().isEmpty()) {
            sql += "AND grade LIKE ? ";
        }

        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            int paramIndex = 1;
            if (stuIdSearch != null && !stuIdSearch.trim().isEmpty()) {
                pstmt.setString(paramIndex++, "%" + stuIdSearch + "%");
            }
            if (gradeSearch != null && !gradeSearch.trim().isEmpty()) {
                pstmt.setString(paramIndex++, "%" + gradeSearch + "%");
            }

            rs = pstmt.executeQuery();
            if (rs.next()) {
                count = rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn);
            if (pstmt != null) {
                try {
                    pstmt.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
            if (rs != null) {
                try {
                    rs.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
        return count;
    }
}
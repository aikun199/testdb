package susheguanli;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;

public class EmployeeDAO {
    // 基础SQL片段（提取公共部分）
    private static final String BASE_SELECT_SQL = "SELECT emp_id, emp_name, gender, age, managed_building FROM employee WHERE 1=1 ";
    private static final String BASE_COUNT_SQL = "SELECT COUNT(*) FROM employee WHERE 1=1 ";

    // 获取职工信息列表（支持分页和多条件搜索）
    public List<Employee> getEmployeeList(String empId, String empName, String managedBuilding, int page, int pageSize) {
        List<Employee> employeeList = new ArrayList<>();
        String sql = buildSql(BASE_SELECT_SQL, empId, empName, managedBuilding, true);
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            // 设置搜索参数
            int paramIndex = setSearchParams(pstmt, 1, empId, empName, managedBuilding);
            // 设置分页参数
            if (isPagedQuery(sql)) {
                pstmt.setInt(paramIndex++, (page - 1) * pageSize);
                pstmt.setInt(paramIndex, pageSize);
            }

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    Employee employee = mapResultSetToEmployee(rs);
                    employeeList.add(employee);
                }
            }
        } catch (SQLException e) {
            logSqlException("查询职工列表失败", sql, e);
            throw new RuntimeException("查询职工列表失败", e);
        }
        return employeeList;
    }

    // 获取职工总记录数（支持多条件搜索）
    public int getTotalCount(String empId, String empName, String managedBuilding) {
        int count = 0;
        String sql = buildSql(BASE_COUNT_SQL, empId, empName, managedBuilding, false);
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            setSearchParams(pstmt, 1, empId, empName, managedBuilding);

            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    count = rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            logSqlException("统计职工数量失败", sql, e);
            throw new RuntimeException("统计职工数量失败", e);
        }
        return count;
    }

    // 更新职工信息
    public void updateEmployee(Employee employee) {
        String sql = "UPDATE employee " +
                     "SET emp_name=?, gender=?, age=?, managed_building=? " +
                     "WHERE emp_id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, employee.getEmpName());
            pstmt.setString(2, employee.getGender());
            pstmt.setInt(3, employee.getAge());
            pstmt.setString(4, employee.getManagedBuilding());
            pstmt.setString(5, employee.getEmpId());
            
            int affectedRows = pstmt.executeUpdate();
            if (affectedRows == 0) {
                throw new RuntimeException("更新失败：未找到职工号 [" + employee.getEmpId() + "] 的记录");
            }
        } catch (SQLException e) {
            logSqlException("更新职工信息失败", sql, e);
            throw new RuntimeException("更新职工信息失败", e);
        }
    }

    // 检查职工号是否已存在
    public boolean checkEmpIdExists(String empId) {
        String sql = "SELECT COUNT(*) FROM employee WHERE emp_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, empId.trim());
            try (ResultSet rs = pstmt.executeQuery()) {
                return rs.next() && rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            logSqlException("检查职工号失败", sql, e);
            throw new RuntimeException("检查职工号失败", e);
        }
    }

    // 添加职工信息到数据库
    public void addEmployee(Employee employee) {
        String sql = "INSERT INTO employee (emp_id, emp_name, gender, age, managed_building) " +
                     "VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, employee.getEmpId().trim());
            pstmt.setString(2, employee.getEmpName().trim());
            pstmt.setString(3, employee.getGender());
            pstmt.setInt(4, employee.getAge());
            pstmt.setString(5, employee.getManagedBuilding().trim());
            
            int affectedRows = pstmt.executeUpdate();
            if (affectedRows == 0) {
                throw new RuntimeException("添加失败：职工号 [" + employee.getEmpId() + "] 可能已存在");
            }
        } catch (SQLException e) {
            logSqlException("添加职工信息失败", sql, e);
            throw new RuntimeException("添加职工信息失败", e);
        }
    }

    // 统一构建SQL
    private String buildSql(String baseSql, String empId, String empName, String managedBuilding, boolean isPaged) {
        StringBuilder sql = new StringBuilder(baseSql);
        
        addCondition(sql, empId, "emp_id");
        addCondition(sql, empName, "emp_name");
        addCondition(sql, managedBuilding, "managed_building");
        
        if (isPaged) {
            sql.append("LIMIT ?, ?");
        }
        
        return sql.toString();
    }

    // 抽取条件添加逻辑
    private void addCondition(StringBuilder sql, String value, String column) {
        if (Objects.nonNull(value) && !value.trim().isEmpty()) {
            sql.append("AND ").append(column).append(" LIKE ? ");
        }
    }

    // 设置搜索参数（仅在参数有值时递增索引，确保与SQL占位符数量匹配）
    private int setSearchParams(PreparedStatement pstmt, int startIndex, String empId, String empName, String managedBuilding) throws SQLException {
        int paramIndex = startIndex;
        
        if (Objects.nonNull(empId) && !empId.trim().isEmpty()) {
            pstmt.setString(paramIndex++, "%" + empId.trim() + "%");
        }
        if (Objects.nonNull(empName) && !empName.trim().isEmpty()) {
            pstmt.setString(paramIndex++, "%" + empName.trim() + "%");
        }
        if (Objects.nonNull(managedBuilding) && !managedBuilding.trim().isEmpty()) {
            pstmt.setString(paramIndex++, "%" + managedBuilding.trim() + "%");
        }
        
        return paramIndex;
    }

    // 判断是否为分页查询
    private boolean isPagedQuery(String sql) {
        return sql.contains("LIMIT");
    }

    // 结果集映射到实体
    private Employee mapResultSetToEmployee(ResultSet rs) throws SQLException {
        Employee employee = new Employee();
        employee.setEmpId(rs.getString("emp_id"));
        employee.setEmpName(rs.getString("emp_name"));
        employee.setGender(rs.getString("gender"));
        employee.setAge(rs.getInt("age"));
        employee.setManagedBuilding(rs.getString("managed_building"));
        return employee;
    }

    // 增强SQL异常诊断
    private void logSqlException(String message, String sql, SQLException e) {
        System.err.println("【DAO异常】" + message);
        System.err.println("执行SQL：" + sql);
        System.err.println("异常详情：" + e.getMessage());
    }
}
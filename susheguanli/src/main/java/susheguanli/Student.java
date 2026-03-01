package susheguanli;


public class Student {
    private String stuId;    // 学号
    private String stuName;  // 姓名
    private String gender;   // 性别
    private String grade;    // 年级
    private String college;  // 学院
    private String major;    // 专业
    private String dormitory;// 宿舍号
    private String phone;    // 电话
    private String status;   // 状态（在校/离校等）

    // Getter & Setter
    public String getStuId() { return stuId; }
    public void setStuId(String stuId) { this.stuId = stuId; }

    public String getStuName() { return stuName; }
    public void setStuName(String stuName) { this.stuName = stuName; }

    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }

    public String getGrade() { return grade; }
    public void setGrade(String grade) { this.grade = grade; }

    public String getCollege() { return college; }
    public void setCollege(String college) { this.college = college; }

    public String getMajor() { return major; }
    public void setMajor(String major) { this.major = major; }

    public String getDormitory() { return dormitory; }
    public void setDormitory(String dormitory) { this.dormitory = dormitory; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
package susheguanli;


public class Employee {
    private String empId;
    private String empName;
    private String gender;
    private int age;
    private String managedBuilding;

    public Employee() {
    }

    public Employee(String empId, String empName, String gender, int age, String managedBuilding) {
        this.empId = empId;
        this.empName = empName;
        this.gender = gender;
        this.age = age;
        this.managedBuilding = managedBuilding;
    }

    // Getter 和 Setter 方法
    public String getEmpId() {
        return empId;
    }

    public void setEmpId(String empId) {
        this.empId = empId;
    }

    public String getEmpName() {
        return empName;
    }

    public void setEmpName(String empName) {
        this.empName = empName;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }

    public String getManagedBuilding() {
        return managedBuilding;
    }

    public void setManagedBuilding(String managedBuilding) {
        this.managedBuilding = managedBuilding;
    }
}
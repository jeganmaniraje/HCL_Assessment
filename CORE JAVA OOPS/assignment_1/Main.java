import java.util.Scanner;

class Main {
    public static void main(String[] args) {
        Scanner s = new Scanner(System.in);
        int employeeType = s.nextInt();
        int employeeId = s.nextInt();
        String employeeName = s.next();

        Employee emp;
        if (employeeType == 1) {
            double monthlySalary = s.nextDouble();
            emp = new FullTimeEmployee(employeeId, employeeName, monthlySalary);
        } else {
            int workingDays = s.nextInt();
            double dailyRate = s.nextDouble();
            emp = new ContractEmployee(employeeId, employeeName, workingDays, dailyRate);
        }

        System.out.println("Employee ID: " + emp.getEmployeeId());
        System.out.println("Employee Name: " + emp.getEmployeeName());
        System.out.printf("Salary: %.2f%n", emp.calculateSalary());
    }
}

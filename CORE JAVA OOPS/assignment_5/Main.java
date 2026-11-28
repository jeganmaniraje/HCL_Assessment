import java.util.Scanner;

class Main {
    public static void main(String[] args) {
        Scanner s = new Scanner(System.in);
        int employeeType = s.nextInt();
        String employeeName = s.next();

        Employee emp;
        double baseAmount;
        if (employeeType == 1) {
            double basicSalary = s.nextDouble();
            int rating = s.nextInt();
            emp = new TechnicalEmployee(employeeName, basicSalary, rating);
            baseAmount = basicSalary;
        } else {
            double salesAmount = s.nextDouble();
            emp = new SalesEmployee(employeeName, salesAmount);
            baseAmount = salesAmount;
        }

        double bonus = emp.calculateBonus();
        double totalEarnings = baseAmount + bonus;

        System.out.println("Employee Name: " + emp.employeeName);
        System.out.printf("Bonus: %.2f%n", bonus);
        System.out.printf("Total Earnings: %.2f%n", totalEarnings);
    }
}

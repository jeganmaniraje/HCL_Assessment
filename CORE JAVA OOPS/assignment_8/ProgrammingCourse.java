public class ProgrammingCourse extends Course {
    public ProgrammingCourse(double courseFee) {
        super(courseFee);
    }

    @Override
    public double calculateDiscount() {
        return (courseFee * 10.0) / 100;
    }

    @Override
    public String getCourseType() {
        return "Programming";
    }
}

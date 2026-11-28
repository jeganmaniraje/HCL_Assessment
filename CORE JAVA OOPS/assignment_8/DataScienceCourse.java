public class DataScienceCourse extends Course {
    public DataScienceCourse(double courseFee) {
        super(courseFee);
    }

    @Override
    public double calculateDiscount() {
        return (courseFee * 15.0) / 100;
    }

    @Override
    public String getCourseType() {
        return "Data Science";
    }
}

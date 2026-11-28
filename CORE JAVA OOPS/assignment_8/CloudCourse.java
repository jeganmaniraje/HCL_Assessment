public class CloudCourse extends Course {
    public CloudCourse(double courseFee) {
        super(courseFee);
    }

    @Override
    public double calculateDiscount() {
        return (courseFee * 5.0) / 100;
    }

    @Override
    public String getCourseType() {
        return "Cloud";
    }
}

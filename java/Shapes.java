import java.util.List;

public class Shapes {
    sealed interface Shape permits Circle, Rect, Triangle {}
    record Circle(double r) implements Shape {}
    record Rect(double w, double h) implements Shape {}
    record Triangle(double b, double h) implements Shape {}

    static double area(Shape s) {
        return switch (s) {
            case Circle c -> Math.PI * c.r() * c.r();
            case Rect r -> r.w() * r.h();
            case Triangle t -> 0.5 * t.b() * t.h();
        };
    }

    public static void main(String[] args) {
        List<Shape> shapes = List.of(new Circle(1.5), new Rect(3, 4), new Triangle(6, 2));
        shapes.forEach(s -> System.out.printf("%s -> %.2f%n", s, area(s)));
    }
}

import java.util.*;
import java.util.stream.*;

public class StreamDemo {
    record Employee(String name, String dept, int salary) {}

    public static void main(String[] args) {
        var staff = List.of(
            new Employee("佐藤", "開発", 520),
            new Employee("鈴木", "開発", 480),
            new Employee("高橋", "営業", 450),
            new Employee("田中", "営業", 400));

        Map<String, Double> avg = staff.stream()
            .collect(Collectors.groupingBy(Employee::dept, TreeMap::new,
                     Collectors.averagingInt(Employee::salary)));
        avg.forEach((d, s) -> System.out.printf("%s: %.1f万円%n", d, s));
    }
}

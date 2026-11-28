import Foundation

struct Student {
    let name: String
    var grades: [String: Double]
}

func averageGrade(for student: Student) -> Double? {
    guard !student.grades.isEmpty else { return nil }
    let total = student.grades.values.reduce(0, +)
    return total / Double(student.grades.count)
}

func letterGrade(from score: Double) -> String {
    switch score {
    case 90...100: return "A"
    case 80..<90:  return "B"
    case 70..<80:  return "C"
    case 60..<70:  return "D"
    default:       return "F"
    }
}

var gradebook: [String: Student] = [:]

gradebook["S001"] = Student(name: "Aarav", grades: ["Math": 92, "Science": 85, "English": 78])
gradebook["S002"] = Student(name: "Priya", grades: ["Math": 88, "Science": 95, "English": 91])
gradebook["S003"] = Student(name: "Rahul", grades: ["Math": 70, "Science": 65, "English": 72])

for (id, student) in gradebook {
    if let avg = averageGrade(for: student) {
        let letter = letterGrade(from: avg)
        print("\(student.name) (\(id)) — Average: \(String(format: "%.1f", avg)), Grade: \(letter)")
    } else {
        print("\(student.name) (\(id)) — No grades recorded")
    }
}

let unknownID = "S999"
if let student = gradebook[unknownID] {
    print("Found: \(student.name)")
} else {
    print("No student found with ID \(unknownID)")
}

if let priya = gradebook["S002"], let scienceGrade = priya.grades["Science"] {
    print("Priya's Science grade: \(scienceGrade)")
}

let topStudents = gradebook.values.filter { student in
    if let avg = averageGrade(for: student) {
        return avg >= 85
    }
    return false
}

print("\nTop students (avg >= 85):")
for student in topStudents {
    print("  \(student.name)")
}

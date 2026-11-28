import Foundation

struct Course {
    let id: Int
    let name: String
    let instructor: String
    let duration: String
    let description: String
    let prerequisites: [String]
}

struct CourseDataSource {
    static let all: [Course] = [
        Course(
            id: 1,
            name: "iOS Development",
            instructor: "Dr. Sharma",
            duration: "12 weeks",
            description: "Build native iOS apps using Swift and UIKit. Covers Auto Layout, networking, Core Data, and App Store submission.",
            prerequisites: ["Programming Basics", "OOP Concepts"]
        ),
        Course(
            id: 2,
            name: "Android Development",
            instructor: "Prof. Gupta",
            duration: "12 weeks",
            description: "Develop Android applications using Kotlin and Jetpack Compose. Includes MVVM architecture, Room database, and Retrofit.",
            prerequisites: ["Java or Kotlin Basics"]
        ),
        Course(
            id: 3,
            name: "Web Development",
            instructor: "Ms. Patel",
            duration: "10 weeks",
            description: "Full-stack web development with HTML, CSS, JavaScript, React, and Node.js. Covers REST APIs and deployment.",
            prerequisites: ["HTML & CSS"]
        ),
        Course(
            id: 4,
            name: "Data Science",
            instructor: "Dr. Kumar",
            duration: "14 weeks",
            description: "Statistical analysis, data visualization, and machine learning fundamentals using Python, Pandas, and Scikit-learn.",
            prerequisites: ["Python Basics", "Statistics"]
        ),
        Course(
            id: 5,
            name: "Machine Learning",
            instructor: "Prof. Singh",
            duration: "16 weeks",
            description: "Supervised and unsupervised learning, neural networks, deep learning with TensorFlow and PyTorch.",
            prerequisites: ["Linear Algebra", "Python", "Data Science"]
        ),
        Course(
            id: 6,
            name: "Cloud Computing",
            instructor: "Dr. Reddy",
            duration: "8 weeks",
            description: "AWS, Azure, and GCP fundamentals. Covers compute, storage, networking, serverless, and infrastructure as code.",
            prerequisites: ["Networking Basics", "Linux"]
        )
    ]
}

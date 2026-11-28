import Foundation

enum ValidationError: Error {
    case emptyField(fieldName: String)
    case invalidEmail(email: String)
}

extension ValidationError: CustomStringConvertible {
    var description: String {
        switch self {
        case .emptyField(let fieldName):
            return "'\(fieldName)' must not be empty."
        case .invalidEmail(let email):
            return "'\(email)' is not a valid email address."
        }
    }
}

func validateRegistration(name: String, email: String) throws {
    guard !name.trimmingCharacters(in: .whitespaces).isEmpty else {
        throw ValidationError.emptyField(fieldName: "Name")
    }

    guard !email.trimmingCharacters(in: .whitespaces).isEmpty else {
        throw ValidationError.emptyField(fieldName: "Email")
    }

    let emailPattern = #"^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#
    let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailPattern)
    guard emailPredicate.evaluate(with: email) else {
        throw ValidationError.invalidEmail(email: email)
    }

    print("Registration valid — Name: \(name), Email: \(email)")
}

let testCases: [(name: String, email: String)] = [
    ("Shyam", "shyam@example.com"),
    ("", "test@example.com"),
    ("Ravi", ""),
    ("Meena", "meena@invalid"),
    ("Anil", "anil@@broken..com"),
]

for testCase in testCases {
    do {
        try validateRegistration(name: testCase.name, email: testCase.email)
    } catch let error as ValidationError {
        print("Validation failed: \(error)")
    } catch {
        print("Unexpected error: \(error)")
    }
}

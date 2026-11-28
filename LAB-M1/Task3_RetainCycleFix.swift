import Foundation

class Person {
    let name: String
    var apartment: Apartment?

    init(name: String) {
        self.name = name
        print("\(name) is initialized")
    }

    deinit {
        print("\(name) is deinitialized")
    }
}

class Apartment {
    let unit: String
    weak var tenant: Person?

    init(unit: String) {
        self.unit = unit
        print("Apartment \(unit) is initialized")
    }

    deinit {
        print("Apartment \(unit) is deinitialized")
    }
}

var john: Person? = Person(name: "John")
var unit4A: Apartment? = Apartment(unit: "4A")

john?.apartment = unit4A
unit4A?.tenant = john

john = nil
unit4A = nil

print("\nExplanation:")
print("The retain cycle occurred because Person held a strong reference to Apartment")
print("and Apartment held a strong reference back to Person.")
print("Neither could be deallocated because each kept the other's reference count above zero.")
print("Fix: Declare 'tenant' in Apartment as 'weak var tenant: Person?'.")
print("This makes the Apartment -> Person reference weak, so it does not increment")
print("the reference count. When 'john' is set to nil, Person deallocates,")
print("which releases its strong reference to Apartment, allowing Apartment to deallocate too.")

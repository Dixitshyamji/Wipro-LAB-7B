import Foundation

struct Stack<Element> {
    private var items: [Element] = []

    var isEmpty: Bool { items.isEmpty }
    var count: Int { items.count }

    var peek: Element? { items.last }

    mutating func push(_ item: Element) {
        items.append(item)
    }

    mutating func pop() -> Element? {
        return items.isEmpty ? nil : items.removeLast()
    }
}

print("=== Integer Stack ===")
var intStack = Stack<Int>()
intStack.push(10)
intStack.push(20)
intStack.push(30)
print("Count: \(intStack.count)")
print("Peek: \(intStack.peek ?? 0)")
if let popped = intStack.pop() {
    print("Popped: \(popped)")
}
print("Count after pop: \(intStack.count)")
if let popped = intStack.pop() {
    print("Popped: \(popped)")
}
if let popped = intStack.pop() {
    print("Popped: \(popped)")
}
print("Is empty: \(intStack.isEmpty)")
print("Pop from empty: \(String(describing: intStack.pop()))")

print("\n=== String Stack ===")
var stringStack = Stack<String>()
stringStack.push("Swift")
stringStack.push("Kotlin")
stringStack.push("Rust")
print("Count: \(stringStack.count)")
print("Peek: \(stringStack.peek ?? "nil")")
while let item = stringStack.pop() {
    print("Popped: \(item)")
}
print("Is empty: \(stringStack.isEmpty)")

/// Prints "Hello, world!"
print("Hello, world!")

// MARK: - Simple values

/// Константы и переменные
var myVariable = 42
myVariable = 50
let myConstant = 42

/// Если начальное значение не даёт достаточно информации (или его нет), укажите тип, написав его после имени переменной через двоеточие.
let implicitInteger = 70
let implicitDouble = 70.0
let explicitDouble: Double = 70
let floatConstant: Float = 4

/// Если нужно преобразовать значение в другой тип, явно создайте экземпляр нужного типа.
let label = "The width is"
let width = 94
let widthLabel = label + String(width)

/// Более простой способ включать значения в строки: заключить значение в скобки и поставьте перед скобками обратный слеш (\).
let apples = 3
let oranges = 5
let appleSummary = "I have \(apples) apples."
let fruitSummary = "I have \(apples + oranges) pieces of fruit."

let name = "Alesha"
let greetings = "Hello, \(name)"

let a = 0.12
let b = 0.245
let sum = "Summarize: \(a + b)"

/// Используйте три двойные кавычки (""") для строк, занимающих несколько строк.
let quotation = """
I said "I have \(apples) apples."
And then I said "I have \(apples + oranges) pieces of fruit."
"""

/// Массивы и словари
var fruits = ["strawberries", "limes", "tangerines"]
fruits[1] = "grapes"

var occupations = [
    "Malcolm": "Captain",
    "Kaylee": "Mechanic",
]
occupations["Jayne"] = "Public Relations"

/// Массивы автоматически увеличиваются по размеру по мере добавления элементов.
fruits.append("blueberries")
print(fruits)

/// Создание пустого массива и словаря.
let emptyArray: [String] = []
let emptyDictionary: [String: Float] = [:]

/// Запись пустого массива и словаря.
fruits = []
occupations = [:]

// MARK: - Control flow

/// Цикл for с условной конструкцией if внутри.
let individualScores = [75, 43, 103, 87, 12]
var teamScore = 0
for score in individualScores {
    if score > 50 {
        teamScore += 3
    } else {
        teamScore += 1
    }
}
print(teamScore)

/// Создание опционала
var optionalString: String? = "Hello"
print(optionalString == nil)

/// Использование if с let для извлечения опциналов.
var optionalName: String? = nil // "John Appleseed"
var greeting = "Hello!"
if let name = optionalName {
    greeting = "Hello, \(name)"
} else {
    greeting = "Hello"
}

/// Извлечение опционала с помощью оператора ??
let nickname: String? = nil
let fullName: String = "John Appleseed"
let informalGreeting = "Hi \(nickname ?? fullName)"

/// Более короткая форма извлечения опционала с if let.
if let nickname {
    print("Hey, \(nickname)")
}

/// Оператор switch
/// let можно использовать в шаблоне, чтобы присвоить значение, совпавшее с этим шаблоном, константе.
let vegetable = "red pepper"
switch vegetable {
case "celery":
    print("Add some raisins and make ants on a log.")
case "cucumber", "watercress":
    print("That would make a good tea sandwich.")
case let x where x.hasSuffix("pepper"):
    print("Is it a spicy \(x)?")
default:
    print("Everything tastes good in soup.")
}

/// цикл for-in
let interestingNumbers = [
    "Prime": [2, 3, 5, 7, 11, 13],
    "Fibonacci": [1, 1, 2, 3, 5, 8],
    "Square": [1, 4, 9, 16, 25],
]
var largest = (type: "zero", number: 0)
for (type, numbers) in interestingNumbers {
    for number in numbers {
        if number > largest.number {
            largest.type = type
            largest.number = number
        }
    }
}
print(largest)

/// циклы while и repeat while
var n = 2
while n < 100 {
    n *= 2
}
print(n)

var m = 2
repeat {
    m *= 2
} while m < 100
print(m)

/// Создание диапазона в цикле
var total = 0
for i in 0..<4 {
    total += i
}
print(total)

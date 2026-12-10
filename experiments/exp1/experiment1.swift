import Foundation

print("Hello, customer")

//addition
let a = 18.50, b = 3.25
print(a + b)

//multiplication
let c = 5, d = 24.00 //Double changes int to double
let e = (Double(c) * d) //prints 120.0, needs another decimal place
print(e)

//decimal place
print(String(format: "%.2f", e))

//user input
print("enter a number: ")
let num1 = readLine()
print("you entered: " + (num1!)) // to forceful unwrap the string use !

//if else statement
let g = 0
let h = -1

//test 0
if(g > 0) {
    print("number is positive")
} else {
    print("number is not positive")
}

//test negative
if(h > 0) {
    print("number is positive")
} else {
    print("number is not positive")
}

//test positive
if(e > 0) {
    print("number is positive")
} else {
    print("number is not positive")
}


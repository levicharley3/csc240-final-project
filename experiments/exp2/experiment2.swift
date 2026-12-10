import Foundation

//working in cents then applying format in dollars
let items = [(3, 1850), (10, 325), (2,2400)] //quantity and price, created an array to store all data

let taxRate = 825 //8.25% tax
let payers = 4
var subtotal = 0
var discountRate = 0

//loop adding about subtotal.
for item in items {
    subtotal += item.0 * item.1
}

print("subtotal: " + String(format: "$%.2f", Double(subtotal) / 100))

//discount
if subtotal >= 50000{
    discountRate = 10
} else  if subtotal >= 10000 {
    discountRate = 5
}
let discount = subtotal * discountRate / 100

let discountSubtotal = subtotal - discount

print("discount: " + String(format: "$%.2f", Double(discount) / 100)) //print discount
print("subtotal after discount: " + String(format: "$%.2f", Double(discountSubtotal) / 100)) //print new subtotal

//tax
let tax = (discountSubtotal * taxRate + 5000) / 10000 //+5000 because of rounding to not lose a penny
print("tax: " + String(format: "$%.2f", Double(tax) / 100))

//total
let total = discountSubtotal + tax
print("total: " + String(format: "$%.2f", Double(total) / 100))

//bill split
//losing a cent. might need a loop, need 4 shares for 4 people
let shares = total / payers
print("shares for " + String(payers) + ": " + String(format: "$%.2f", Double(shares) / 100)) 
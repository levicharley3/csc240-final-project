import Foundation

//array totals, payers
let bill = [ (13986, 4),
            (13889, 4),
            (10284, 3),
            (10824, 2),
            (217, 2),
            (10293, 4),
            (48713, 7) ]


//must give remainder cents to first payers in order
for (total, payers) in bill {

    let shares = total / payers //loses cents
    let remainder = total % payers //finds leftover cents

    for i in 0..<payers {
    // calculate this specific payer's share here
    //if i > remainder, add 1 to share.
    var payerShare = shares

    if i < remainder{
        payerShare += 1 
    }
    print("Payer \(i + 1)  \(String(format: "$%.2f", Double(payerShare) / 100))")
}


    print("Total: $\(Double(total) / 100)")
    //print("shares for " + String(payers) + ":  $\(Double(shares) / 100)")
    //print("remaining cents: \(remainder)")
    print()

}

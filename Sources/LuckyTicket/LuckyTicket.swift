

func checkLuckyTicket(ticket: String) -> Bool {

    guard ticket.allSatisfy({$0.isNumber}) && ticket.count % 2 == 0 else {
        return false
    }
    let middleIndex = ticket.count / 2
    let ticketNumber = ticket.compactMap { Int(String($0)) }
    let leftSum = ticketNumber[0..<middleIndex].reduce(0, { total, nextNumber in total + nextNumber })
    let rightSum = ticketNumber[middleIndex..<ticketNumber.count].reduce(0, { total, nextNumber in total + nextNumber  })
    return leftSum == rightSum
}



// Lucky Ticket
// 1. to check if a data contains even number of chars and all these chars are numbers
// 2. to check if the sum of left part equals to the sum of right part
// 3. if the sums are equal - ticket is lucky
//

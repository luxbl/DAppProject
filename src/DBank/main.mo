import Debug "mo:base/Debug";

actor DBank {
  stable var currentBalance: Nat =  3000;
  //currentBalance := 1000;
  let id = 12345;

  //Debug.print(debug_show(id));

  public func topUp(amount : Nat) {
    currentBalance += amount;
    Debug.print(debug_show(currentBalance))
  };

  //Allow users to withdraw an amount from the current balance
  // Decrease the current balance by the amount withdrawn

  public func withdraw(amount : Nat){
    let tempBalance: Int = currentBalance - amount;
    if (tempBalance >= 0){
    currentBalance -= amount;
    Debug.print(debug_show(currentBalance));
    }else {
      Debug.print("Amount is high, exceeds current balance")
    }
  };

  public query func checkBalance(): async Nat {
    return currentBalance;
  };

  public func getId() : async Nat {
    return id;
  };

  //topUp();
}

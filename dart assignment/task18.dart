class BankAccount {
  String accountNumber;
  String accountHolder;
  double balance;

  BankAccount(this.accountNumber, this.accountHolder, this.balance);

  void deposit(double amount) {
    if (amount > 0) {
      balance += amount;
      print('Deposited \$${amount}. New balance: \$${balance}');
    }
  }

  void withdraw(double amount) {
    if (amount > balance) {
      print('Insufficient funds! Cannot withdraw \$${amount}. Current balance: \$${balance}');
    } else if (amount <= 0) {
      print('Invalid amount.');
    } else {
      balance -= amount;
      print('Withdrew \$${amount}. New balance: \$${balance}');
    }
  }

  void checkBalance() {
    print('Account: $accountNumber | Holder: $accountHolder | Balance: \$${balance}');
  }
}

void main() {
  var myAccount = BankAccount('123456789', 'John Doe', 1000.0);
  myAccount.checkBalance();
  myAccount.deposit(500.0);
  myAccount.withdraw(200.0);
  myAccount.withdraw(2000.0); // Should fail
}

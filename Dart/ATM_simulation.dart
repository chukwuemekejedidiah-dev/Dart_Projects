import 'dart:io';
void main() {
  double balance = 100000;
  int attempts = 0;

  while (true) {
    print('1. Check Balance\n2. Deposit\n3. Withdraw\n4. Exit');
    stdout.write('Choose: ');
    var choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        print('Balance: $balance');
        break;
      case '2':
        stdout.write('Amount: ');
        var amount = double.parse(stdin.readLineSync()!);
        if (amount > 0) balance += amount;
        break;
      case '3':
        if (attempts >= 3) {
          print('Withdrawal limit reached. Bye!');
          return;
        }
        stdout.write('Amount: ');
        var amount = double.parse(stdin.readLineSync()!);
        if (amount > 0 && balance >= amount) {
          balance -= amount;
        } else if (balance < amount) {
          print('Insufficient funds');
          attempts++;
        }
        break;
      case '4':
        print('Bye!');
        return;
      default:
        print('Invalid choice');
    }
  }
}

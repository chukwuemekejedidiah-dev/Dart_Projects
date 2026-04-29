import 'dart:io';

void main() {
  const username = 'user';
  const password = 'pass';
  int attempts = 0;
  bool isLocked = false;

  while (attempts < 3 && !isLocked) {
    stdout.write('Username: ');
    var inputUser = stdin.readLineSync();
    stdout.write('Password: ');
    var inputPass = stdin.readLineSync();

    if (inputUser == username && inputPass == password) {
      print('Login Successful');
      return;
    } else {
      print('Invalid credentials');
      attempts++;
    }
  }
  print('Account locked');
}

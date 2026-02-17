import 'dart:io';

class EmergencyRequest {
  String name;
  String location;
  String type;
  int severity;
  bool resolved = false;

  EmergencyRequest(this.name, this.location, this.type, this.severity);

  void display() {
    print('Name: $name');
    print('Location: $location');
    print('Emergency Type: $type');
    print('Severity Level: $severity');
    print('Status: ${resolved ? "Resolved" : "Pending"}');
    print('--------------------------');
  }
}

void main() {
  List<EmergencyRequest> requests = [];

  // WELCOME SCREEN
  print('================================');
  print('   EMERGENCY REQUEST SYSTEM');
  print('================================');
  print('A system for managing and');
  print('prioritizing emergency requests.\n');

  // MAIN MENU
  while (true) {
    print('\nMAIN MENU');
    print('1. Submit Emergency Request');
    print('2. View All Requests');
    print('3. View Highest Priority Request');
    print('4. Resolve a Request');
    print('5. Summary Report');
    print('6. Exit');
    stdout.write('Choose an option: ');
    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        stdout.write('Name: ');
        String name = stdin.readLineSync()!;
        stdout.write('Location: ');
        String location = stdin.readLineSync()!;
        stdout.write('Emergency Type: ');
        String type = stdin.readLineSync()!;

        int severity;
        while (true) {
          stdout.write('Severity Level (1-5): ');
          severity = int.parse(stdin.readLineSync()!);
          if (severity >= 1 && severity <= 5) break;
          print('Invalid input. Enter 1 to 5 only.');
        }

        requests.add(EmergencyRequest(name, location, type, severity));
        print('Emergency request submitted.');
        break;

      case '2':
        if (requests.isEmpty) {
          print('No emergency requests available.');
        } else {
          for (var req in requests) {
            req.display();
          }
        }
        break;

      case '3':
        EmergencyRequest? highest;
        for (var req in requests) {
          if (!req.resolved &&
              (highest == null || req.severity > highest.severity)) {
            highest = req;
          }
        }

        if (highest == null) {
          print('No pending emergency requests.');
        } else {
          print('\nHIGHEST PRIORITY REQUEST');
          highest.display();
        }
        break;

      case '4':
        stdout.write('Enter name to resolve: ');
        String name = stdin.readLineSync()!;
        bool found = false;

        for (var req in requests) {
          if (req.name == name && !req.resolved) {
            req.resolved = true;
            found = true;
            print('Request resolved.');
            break;
          }
        }

        if (!found) {
          print('Request not found or already resolved.');
        }
        break;

      case '5':
        int pending = 0;
        int resolved = 0;

        for (var req in requests) {
          req.resolved ? resolved++ : pending++;
        }

        print('\nSUMMARY REPORT');
        print('Total Requests: ${requests.length}');
        print('Pending: $pending');
        print('Resolved: $resolved');
        break;

      case '6':
        print('\nThank you for using the Emergency Request System.');
        print('System closed.');
        return;

      default:
        print('Invalid option. Try again.');
    }
  }
}

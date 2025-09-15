// Problem 1: Book Class
class Book {
  String title;
  String author;
  double price;
  Book(this.title, this.author, this.price);
  double discountedPrice(double discountPercent) {
    if (discountPercent >= 0 && discountPercent <= 100) {
      double discountAmount = price * (discountPercent / 100);
      return price - discountAmount;
    } else {
      print('Invalid discount percentage. Price remains the same.');
      return price;
    }
  }

  void createAndDisplay() {
    var book1 = Book('The Hitchhiker\'s Guide to the Galaxy', 'Douglas Adams', 15.99);
    var book2 = Book('Dune', 'Frank Herbert', 25.50);
    print('Book 1: Title: ${book1.title}, Author: ${book1.author}, Original Price: \$${book1.price.toStringAsFixed(2)}');
    print('Discounted Price (20%): \$${book1.discountedPrice(20).toStringAsFixed(2)}');
    print('');
    print('Book 2: Title: ${book2.title}, Author: ${book2.author}, Original Price: \$${book2.price.toStringAsFixed(2)}');
    print('Discounted Price (15%): \$${book2.discountedPrice(15).toStringAsFixed(2)}');
    print('');
  }
}

// Problem 2: Employee Class and Subclasses
class Employee {
  String name;
  double salary;
  Employee(this.name, this.salary);
  void displayInfo() {
    print('Name: $name, Salary: \$${salary.toStringAsFixed(2)}');
  }

  static void createAndDisplay() {
    var manager = Manager('Alice', 95000.00, 'Marketing');
    var developer = Developer('Bob', 80000.00, 'Dart');
    manager.displayInfo();
    developer.displayInfo();
    print('');
  }
}

class Manager extends Employee {
  String department;
  Manager(String name, double salary, this.department) : super(name, salary);
  @override
  void displayInfo() {
    print('Name: $name, Salary: \$${salary.toStringAsFixed(2)}, Department: $department');
  }
}

class Developer extends Employee {
  String programmingLanguage;
  Developer(String name, double salary, this.programmingLanguage) : super(name, salary);
  @override
  void displayInfo() {
    print('Name: $name, Salary: \$${salary.toStringAsFixed(2)}, Programming Language: $programmingLanguage');
  }
}

// Problem 3: Appliance Abstract Class and Subclasses
abstract class Appliance {
  void turnOn();
  void turnOff();
  static void createAndDisplay() {
    var fan = Fan();
    var light = Light();
    fan.turnOn();
    fan.turnOff();
    print('');
    light.turnOn();
    light.turnOff();
  }
}

class Fan extends Appliance {
  @override
  void turnOn() {
    print('Fan is now running.');
  }
  @override
  void turnOff() {
    print('Fan is turned off.');
  }
}

class Light extends Appliance {
  @override
  void turnOn() {
    print('Light is switched on.');
  }
  @override
  void turnOff() {
    print('Light is switched off.');
  }
}
void main() {
  Book('dummy', 'dummy', 0.0).createAndDisplay();
  Employee.createAndDisplay();
  Appliance.createAndDisplay();
}
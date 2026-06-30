class Vehicle {
  String type;
  String fuelType;
  int maxSpeed;

  Vehicle(this.type, this.fuelType, this.maxSpeed);

  void displayDetails() {
    print('Type: $type');
    print('Fuel: $fuelType');
    print('Max Speed: $maxSpeed km/h');
  }
}

class Car extends Vehicle {
  Car(String fuelType, int maxSpeed) : super('Car', fuelType, maxSpeed);
  
  void carSpecificDetail() {
    print('This is a 4-wheeled passenger vehicle.');
  }
}

class Bike extends Vehicle {
  Bike(String fuelType, int maxSpeed) : super('Bike', fuelType, maxSpeed);

  void bikeSpecificDetail() {
    print('This is a 2-wheeled vehicle.');
  }
}

void main() {
  var myCar = Car('Petrol', 220);
  myCar.displayDetails();
  myCar.carSpecificDetail();

  print('\n---\n');

  var myBike = Bike('Gasoline', 180);
  myBike.displayDetails();
  myBike.bikeSpecificDetail();
}

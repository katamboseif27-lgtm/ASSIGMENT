 //GROUP 04 
 //NAME                          REG NO  
 /*SEIF KATAMBO KOMBO          BIT/E/2023/0018
  OMNES CYPRIAN                BIT/D/2023/0008
  FREDRICK  SHIGERA            BIT/E/2023/0007
  */


// Main Vehicle class with multiple constructors
class Vehicle {
  // Attributes
  String brand;
  String model;
  int year;
  double rentalPrice;
  bool isAvailable;
  String licensePlate;
  String fuelType;
  int mileage;
  
  // 1. DEFAULT CONSTRUCTOR - All parameters required
  Vehicle(this.brand, this.model, this.year, this.rentalPrice, 
          this.isAvailable, this.licensePlate, this.fuelType, this.mileage);
  
  // 2. NAMED CONSTRUCTOR 1 - New car (default values for new vehicles)
  Vehicle.newCar(String brand, String model, int year, String licensePlate)
      : this.brand = brand,
        this.model = model,
        this.year = year,
        this.rentalPrice = 80.0,
        this.isAvailable = true,
        this.licensePlate = licensePlate,
        this.fuelType = 'Petrol',
        this.mileage = 0;
  
  // 3. NAMED CONSTRUCTOR 2 - Economy car (cheap rental)
  Vehicle.economy(String brand, String model, int year, String licensePlate)
      : this.brand = brand,
        this.model = model,
        this.year = year,
        this.rentalPrice = 40.0,
        this.isAvailable = true,
        this.licensePlate = licensePlate,
        this.fuelType = 'Petrol',
        this.mileage = 50000;
  
  // 4. NAMED CONSTRUCTOR 3 - Luxury car (expensive rental)
  Vehicle.luxury(String brand, String model, int year, String licensePlate)
      : this.brand = brand,
        this.model = model,
        this.year = year,
        this.rentalPrice = 200.0,
        this.isAvailable = true,
        this.licensePlate = licensePlate,
        this.fuelType = 'Hybrid',
        this.mileage = 10000;
  
  // 5. NAMED CONSTRUCTOR 4 - Electric vehicle
  Vehicle.electric(String brand, String model, int year, String licensePlate)
      : this.brand = brand,
        this.model = model,
        this.year = year,
        this.rentalPrice = 100.0,
        this.isAvailable = true,
        this.licensePlate = licensePlate,
        this.fuelType = 'Electric',
        this.mileage = 15000;
  
  // 6. NAMED CONSTRUCTOR 5 - From another vehicle (copy)
  Vehicle.copy(Vehicle other)
      : this.brand = other.brand,
        this.model = other.model,
        this.year = other.year,
        this.rentalPrice = other.rentalPrice,
        this.isAvailable = other.isAvailable,
        this.licensePlate = 'Copy-' + other.licensePlate,
        this.fuelType = other.fuelType,
        this.mileage = other.mileage;
  
  // Methods
  void rent() {
    if (isAvailable) {
      isAvailable = false;
      print('✅ $brand $model rented for \$$rentalPrice/day');
    } else {
      print('❌ $brand $model is NOT available');
    }
  }
  
  void returnVehicle() {
    isAvailable = true;
    mileage += 100; // Add 100km per rental
    print('🔙 $brand $model returned. Mileage: $mileage km');
  }
  
  void showDetails() {
    print('''
    ┌─────────────────────────────────
    │ VEHICLE: $brand $model
    │ Year: $year
    │ License: $licensePlate
    │ Fuel: $fuelType
    │ Mileage: $mileage km
    │ Price: \$$rentalPrice/day
    │ Available: ${isAvailable ? '✅' : '❌'}
    └─────────────────────────────────''');
  }
  
  // Static method - doesn't need object
  static String companyInfo() {
    return 'Fast Rentals Inc. - Since 2010';
  }
}

// Rental System class
class RentalSystem {
  List<Vehicle> vehicles = [];
  
  void addVehicle(Vehicle vehicle) {
    vehicles.add(vehicle);
    print('➕ Added: ${vehicle.brand} ${vehicle.model}');
  }
  
  void showAllVehicles() {
    print('\n📋 ALL VEHICLES IN SYSTEM:');
    print('=' * 40);
    for (var i = 0; i < vehicles.length; i++) {
      print('${i + 1}. ${vehicles[i].brand} ${vehicles[i].model} - \$${vehicles[i].rentalPrice}/day');
    }
  }
  
  void showAvailableVehicles() {
    print('\n✅ AVAILABLE VEHICLES:');
    print('=' * 40);
    for (var vehicle in vehicles) {
      if (vehicle.isAvailable) {
        vehicle.showDetails();
      }
    }
  }
  
  double calculateTotalValue() {
    double total = 0;
    for (var vehicle in vehicles) {
      total += vehicle.rentalPrice;
    }
    return total;
  }
}

// Main function - Entry point
void main() {
  print('🚗 ${Vehicle.companyInfo()}');
  print('=' * 40 + '\n');
  
  // Create rental system
  RentalSystem system = RentalSystem();
  
  // DEMONSTRATING ALL CONSTRUCTOR TYPES
  
  print('1. CREATING VEHICLES WITH DIFFERENT CONSTRUCTORS:\n');
  
  // Using DEFAULT constructor
  Vehicle car1 = Vehicle('Toyota', 'Camry', 2020, 60.0, true, 'ABC123', 'Petrol', 25000);
  print('Default constructor:');
  car1.showDetails();
  system.addVehicle(car1);
  
  // Using NAMED constructor - new car
  Vehicle car2 = Vehicle.newCar('Honda', 'Civic', 2023, 'XYZ789');
  print('\nNamed constructor - newCar:');
  car2.showDetails();
  system.addVehicle(car2);
  
  // Using NAMED constructor - economy
  Vehicle car3 = Vehicle.economy('Suzuki', 'Swift', 2018, 'DEF456');
  print('\nNamed constructor - economy:');
  car3.showDetails();
  system.addVehicle(car3);
  
  // Using NAMED constructor - luxury
  Vehicle car4 = Vehicle.luxury('Mercedes', 'S-Class', 2022, 'GHI789');
  print('\nNamed constructor - luxury:');
  car4.showDetails();
  system.addVehicle(car4);
  
  // Using NAMED constructor - electric
  Vehicle car5 = Vehicle.electric('Tesla', 'Model 3', 2023, 'JKL012');
  print('\nNamed constructor - electric:');
  car5.showDetails();
  system.addVehicle(car5);
  
  // Using NAMED constructor - copy
  Vehicle car6 = Vehicle.copy(car4);
  print('\nNamed constructor - copy:');
  car6.showDetails();
  system.addVehicle(car6);
  
  // Show all vehicles
  system.showAllVehicles();
  
  // Rent some vehicles
  print('\n2. RENTING VEHICLES:\n');
  car1.rent();
  car2.rent();
  car2.rent(); // Try to rent already rented vehicle
  
  // Show available vehicles
  print('\n3. CURRENT AVAILABILITY:');
  system.showAvailableVehicles();
  
  // Return a vehicle
  print('\n4. RETURNING VEHICLE:');
  car1.returnVehicle();
  
  // Show available again
  print('\n5. UPDATED AVAILABILITY:');
  system.showAvailableVehicles();
  
  // Statistics
  print('\n6. SYSTEM STATISTICS:');
  print('Total vehicles: ${system.vehicles.length}');
  print('Daily rental value: \$${system.calculateTotalValue()}');
  
  print('\n' + '=' * 40);
  print('🏁 SYSTEM DEMONSTRATION COMPLETE');
  print('=' * 40);
}
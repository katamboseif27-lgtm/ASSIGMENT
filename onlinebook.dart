import 'dart:io';

// ================= ABSTRACT CLASS =================
abstract class Book {
  String title;
  String author;
  double price;

  Book(this.title, this.author, this.price);

  void displayDescription();
  double calculateDiscount();
}

// ================= FICTION BOOK =================
class FictionBook extends Book {
  String genre;

  FictionBook(String title, String author, double price, this.genre)
      : super(title, author, price);

  @override
  void displayDescription() {
    print("Fiction Book");
    print("Title: $title");
    print("Author: $author");
    print("Genre: $genre");
    print("Price: Tsh $price");
  }

  @override
  double calculateDiscount() {
    return price * 0.20; // 20% discount
  }
}

// ================= NON-FICTION BOOK =================
class NonFictionBook extends Book {
  String topic;

  NonFictionBook(String title, String author, double price, this.topic)
      : super(title, author, price);

  @override
  void displayDescription() {
    print("Non-Fiction Book");
    print("Title: $title");
    print("Author: $author");
    print("Topic: $topic");
    print("Price: Tsh $price");
  }

  @override
  double calculateDiscount() {
    return price * 0.15; // 15% discount
  }
}

// ================= MAIN PROGRAM =================
void main() {
  List<Book> bookstore = [];

  // Add books to store
  bookstore.add(FictionBook("The River", "Omnec Cyprian", 50000, "Adventure"));
  bookstore.add(
      NonFictionBook("Modern Computing", "Fred Shingela", 60000, "Technology"));

  print("===== ONLINE BOOKSTORE =====");
  print("Available Books:\n");

  // SHOW BOOK LIST CLEARLY
  for (int i = 0; i < bookstore.length; i++) {
    print("Book ${i + 1}");
    bookstore[i].displayDescription();
    print("----------------------------");
  }

  // USER INPUT
  stdout.write("\nEnter your name: ");
  String customerName = stdin.readLineSync()!;

  stdout.write("Select book number to buy: ");
  int choice = int.parse(stdin.readLineSync()!) - 1;

  // PURCHASE PROCESS
  if (choice >= 0 && choice < bookstore.length) {
    Book selectedBook = bookstore[choice];
    double discount = selectedBook.calculateDiscount();
    double finalPrice = selectedBook.price - discount;

    print("\n===== PURCHASE RECEIPT =====");
    print("Customer: $customerName");
    print("Book: ${selectedBook.title}");
    print("Original Price: Tsh ${selectedBook.price}");
    print("Discount: Tsh $discount");
    print("Final Price to Pay: Tsh $finalPrice");
    print("Purchase Successful ✔");
  } else {
    print("Invalid book selection ❌");
  }
}

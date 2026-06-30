class Book {
  String title;
  String author;
  int publicationYear;

  Book(this.title, this.author, this.publicationYear);

  void displayDetails() {
    print('Title: $title');
    print('Author: $author');
    print('Publication Year: $publicationYear');
  }

  bool isOverTenYearsOld() {
    int currentYear = DateTime.now().year;
    return (currentYear - publicationYear) > 10;
  }
}

void main() {
  Book myBook = Book('The Great Gatsby', 'F. Scott Fitzgerald', 1925);
  myBook.displayDetails();
  print('Is over 10 years old? ${myBook.isOverTenYearsOld()}');

  Book recentBook = Book('Dart Programming', 'Jane Doe', 2024);
  print('\n---\n');
  recentBook.displayDetails();
  print('Is over 10 years old? ${recentBook.isOverTenYearsOld()}');
}

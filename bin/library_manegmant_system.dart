void main(List<String> arguments) {
  //create an book obj
  Book b1 = Book(1,'Crime and Punishment ','Fyodor Dostoevsky');
  Book b2 = Book(2,'Jane Eyre','Charlotte Brontë');
  PrintedBook p1 = PrintedBook(3, "The alchemist", "Paulo Coelho", 280);
  EBook e1 = EBook(4, "Thinking, Fast and Slow", "Daniel Kahneman", 500);
print(" --------------------------");

  // display book details
  b1.displayInfo();
  b2.displayInfo();

print("--------------------------");

  //borrow & return
  b1.borrow();
  b1.returnItem();

print("-------------------------");

//create an member obj
List <Member> members = [
 Member(1,"Ahmad"),
 Member(2,"Sarah"), 
 Member(3,"Mona"),
 Member(4,"Omar")];


//create an library obj
Library lib = Library([], []);
lib.addBook(b1);
lib.addBook(b2);
lib.addBook(p1);
lib.addBook(e1);

for (var m in members){
  lib.addMember(m);
}


print("All Books in Library");
lib.showAllBooks();
print("-------------");
print("All Members in Library");
lib.showAllMembers();

}// end of the main



// _________________All class ______________

//Parent Class
class Book extends LibraryItem implements Borrowable{
  // instance
  int _id = 0;
  String _title = "";
  String author = "";

// constructer
Book(this._id, this._title, this.author);

// setter & getter
void setid (int id){
  this._id = id;
}

void settitle (String title){
  this._title = title;
}

int getid (){
  return _id;
}
String gettitle (){
  return _title;
}

  //method
void displayInfo(){
  print("Id: $_id, Title: $_title, Author: $author");
}
@override
  void borrow() {
      print("This book $_title has been borrowed.");
  }

@override
  bool returnItem() {
  print("The book $_title has been returned.");
  return true;
  }
}
enum Genre {Fiction, Nonfiction}

//1st Child Class
class PrintedBook extends Book{
  //instance
  int pages = 0;
  //constructer
  PrintedBook(int _id, String _title, String author,this.pages): 
  super(_id,_title,author);
  //method
  @override
  void displayInfo() {
    super.displayInfo();
  }
}

//2nd Child Class
class EBook extends Book{
  //instance
  double fileSizeMB = 0.0;
  //constructer
  EBook(int _id, String _title, String author,this.fileSizeMB): 
  super(_id,_title,author);
  //method
  @override
  void displayInfo() {
    super.displayInfo();
  }
}

//Abstract Class 
abstract class LibraryItem{
  //abstract method
void displayInfo();
}

//Interface 
 abstract class Borrowable {
 void borrow();
bool returnItem();

} 

// class
class Member{
  int id = 0; 
  String name = "";
//constr
Member(this.id,this.name);
void displayMemberInfo(){
  print("Id: $id, Name: $name");
}  
}

//class
class Library {
  //instance
  List <Book> book = [];
  List <Member> member = [];

  //constructour 
Library(this.book,this.member);

  //method
 void addBook(Book b){
    book.add(b);
  }

void addMember(Member m){
  member.add(m);
}

void showAllBooks(){
for(var b in book){
  b.displayInfo();
}
}

void showAllMembers(){
for(var m in member){
  m.displayMemberInfo();
}
}
}
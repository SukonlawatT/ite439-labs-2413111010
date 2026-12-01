
class Product {
// fields
  final String id;
  final String name;
  final double price;
  final int stock;

// constructor
  Product ({
    required this.id,
    required this.name,
    required this.price,
    this.stock =0,
  });

//shippingLabel() method
String shippingLabel(){
  return price >= 1000 ? 'ส่งฟรี' : 'ค่าส่ง 50 บาท'; // คล้ายๆ if/else
}

//toString() method
@override
/*  String toString() {
    // TODO: implement toString
    return 'Product($id) $name ${price.toStringAsFixed(2)} บาท';
  }*/
  String toString() => 'Product($id) $name ${price.toStringAsFixed(2)} บาท';

  //getter method
  bool get isInStock => stock > 0; // คล้ายๆ if/else
  String get priceWithVat => (price * 1.07).toStringAsFixed(2); // คล้ายๆ if/else

// end of class product
}

class Book extends Product{
  final String auther;

  Book({
    required super.id,
    required super.name,
    required super.price,
    super.stock,
    required this.auther,
  });

  @override
  String toString() => 'ส่งฟรีทุกกรณี';


}// end of class book

void main(){

  final mouse = Product(id: 'p1', name: 'Lenovo', price: 590);
  final laptop = Product(id: 'p2', name: 'Asus', price: 32900, stock: 5);

  print(mouse.name);
  print(laptop.price);
  print(mouse.stock);

  print(mouse); //print(mouse.toString()); ไม่มีใครเขียนแบบนี้กันแล้ว
  print(laptop.shippingLabel());

  print(mouse.isInStock);
  print(laptop.priceWithVat);

  final book = Book(id: 'b1', name: 'Harry potter', price: 450, stock: 3, auther: 'JK Rolling');
  
  print(book.isInStock);
  final cart = <Product>[mouse, laptop, book];
  for(final item in cart){
    print('${item.name} -> ${item.shippingLabel()}');
  }
}


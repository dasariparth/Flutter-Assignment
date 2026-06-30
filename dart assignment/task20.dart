class Product {
  String name;
  double price;

  Product(this.name, this.price);
}

class Cart {
  List<Product> items = [];

  void addProduct(Product p) {
    items.add(p);
    print('${p.name} added to cart.');
  }

  double calculateTotal() {
    return items.fold(0, (sum, item) => sum + item.price);
  }
}

class Order {
  Cart cart;
  Order(this.cart);

  void processOrder() {
    print('Processing order for ${cart.items.length} items...');
    print('Total Price: \$${cart.calculateTotal()}');
  }
}

void main() {
  var p1 = Product('Laptop', 999.99);
  var p2 = Product('Mouse', 25.50);
  var p3 = Product('Keyboard', 45.00);

  var myCart = Cart();
  myCart.addProduct(p1);
  myCart.addProduct(p2);
  myCart.addProduct(p3);

  var myOrder = Order(myCart);
  myOrder.processOrder();
}

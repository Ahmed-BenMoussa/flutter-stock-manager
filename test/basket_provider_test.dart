import 'package:flutter_test/flutter_test.dart';
import 'package:sat/data/models/bill_item_model.dart';
import 'package:sat/logic/providers/basket_provider.dart';

void main() {
  BillItemModel item() =>
      BillItemModel(productId: 'p1', name: 'Coffee', quantity: 1, price: 2.5);

  test('adding the same product twice increases its quantity', () {
    final basket = BasketProvider()
      ..addProduct(item())
      ..addProduct(item());

    expect(basket.items.length, 1);
    expect(basket.getQuantity('p1'), 2);
    expect(basket.totalPrice, 5.0);
  });

  test('removing the last unit removes the product', () {
    final basket = BasketProvider()
      ..addProduct(item())
      ..removeProduct('p1');

    expect(basket.items, isEmpty);
    expect(basket.totalPrice, 0);
  });
}

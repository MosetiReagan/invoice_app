import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_pos/model/product_model.dart';

void main() {
  final productJson = <String, dynamic>{
    'productName': 'Coffee',
    'productCategory': 'Grocery',
    'size': '250g',
    'color': 'Brown',
    'weight': '250',
    'capacity': '',
    'type': 'Retail',
    'brandName': 'Example',
    'productCode': 'COFFEE-250',
    'productStock': '12',
    'productUnit': 'Bag',
    'productSalePrice': '15.50',
    'productPurchasePrice': '10.00',
    'productDiscount': '0',
    'productWholeSalePrice': '14.00',
    'productDealerPrice': '13.00',
    'productManufacturer': 'Example Roasters',
    'productPicture': '',
  };

  test('product records preserve all fields when serialized', () {
    final product = ProductModel.fromJson(productJson);

    expect(product.productName, 'Coffee');
    expect(product.productStock, '12');
    expect(product.toJson(), productJson);
  });

  test('numeric database values become the strings used by product forms', () {
    final product = ProductModel.fromJson({
      ...productJson,
      'productStock': 12,
      'productSalePrice': 15.5,
      'productDiscount': 0,
    });

    expect(product.productStock, '12');
    expect(product.productSalePrice, '15.5');
    expect(product.productDiscount, '0');
    expect(product.toJson()['productSalePrice'], '15.5');
  });
}

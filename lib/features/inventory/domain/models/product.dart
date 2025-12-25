import 'package:hive/hive.dart';

part 'product.g.dart';

@HiveType(typeId: 0)
class MProduct extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String designation;

  @HiveField(2)
  final String subDesignation;

  @HiveField(3)
  final String categoryId;

  @HiveField(4)
  final String unit;

  @HiveField(5)
  final String barcode;

  @HiveField(6)
  final double priceVente;

  MProduct({
    required this.id,
    required this.designation,
    this.subDesignation = '',
    this.categoryId = '',
    this.unit = 'pièce',
    this.barcode = '',
    this.priceVente = 0.0,
  });
}

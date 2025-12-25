import 'package:hive/hive.dart';

part 'inventory_entry.g.dart';

@HiveType(typeId: 1)
class MInventaire extends HiveObject {
  @HiveField(0)
  final int productId;

  @HiveField(1)
  final double quantity;

  @HiveField(2)
  final DateTime date;

  @HiveField(3)
  final String note;

  @HiveField(4)
  final String motif; // 'entrée', 'sortie', 'ajustement'

  MInventaire({
    required this.productId,
    required this.quantity,
    required this.date,
    this.note = '',
    this.motif = 'ajustement',
  });
}

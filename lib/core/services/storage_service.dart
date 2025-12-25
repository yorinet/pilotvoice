import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pilotvoice/features/inventory/domain/models/product.dart';
import 'package:pilotvoice/features/inventory/domain/models/inventory_entry.dart';

class StorageService {
  static const String productsBoxName = 'products';
  static const String inventoryBoxName = 'inventory';

  Future<void> init() async {
    final appDocumentDir = await getApplicationDocumentsDirectory();
    await Hive.initFlutter(appDocumentDir.path);

    // Register Adapters
    Hive.registerAdapter(MProductAdapter());
    Hive.registerAdapter(MInventaireAdapter());

    // Open Boxes
    await Hive.openBox<MProduct>(productsBoxName);
    await Hive.openBox<MInventaire>(inventoryBoxName);
  }

  Box<MProduct> get productsBox => Hive.box<MProduct>(productsBoxName);
  Box<MInventaire> get inventoryBox => Hive.box<MInventaire>(inventoryBoxName);

  // Helper methodologies could be added here
}

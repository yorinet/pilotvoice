import 'package:pilotvoice/core/services/storage_service.dart';
import 'package:pilotvoice/features/inventory/domain/models/product.dart';
import 'package:pilotvoice/features/inventory/domain/models/inventory_entry.dart';

class ProductRepository {
  final StorageService _storageService;

  ProductRepository(this._storageService);

  // Products
  List<MProduct> getAllProducts() {
    return _storageService.productsBox.values.toList();
  }

  Future<void> addProduct(MProduct product) async {
    await _storageService.productsBox.put(product.id, product);
  }

  Future<void> updateProduct(MProduct product) async {
    await _storageService.productsBox.put(product.id, product);
  }

  MProduct? getProductById(int id) {
    return _storageService.productsBox.get(id);
  }

  // Inventory
  Future<void> addInventoryEntry(MInventaire entry) async {
    await _storageService.inventoryBox.add(entry);
  }

  List<MInventaire> getInventoryForProduct(int productId) {
    return _storageService.inventoryBox.values
        .where((e) => e.productId == productId)
        .toList();
  }

  double getStockForProduct(int productId) {
    final entries = getInventoryForProduct(productId);
    double stock = 0;
    for (var entry in entries) {
      if (entry.motif == 'entrée') {
        stock += entry.quantity;
      } else if (entry.motif == 'sortie') {
        stock -= entry.quantity;
      } else {
        // ajustement (assume positive for now or check quantity sign)
        stock += entry.quantity;
      }
    }
    return stock;
  }
}

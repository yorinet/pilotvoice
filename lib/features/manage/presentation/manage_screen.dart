import 'package:flutter/material.dart';
import 'package:pilotvoice/core/theme.dart';
import 'package:pilotvoice/core/widgets/glass_card.dart';

class ManageScreen extends StatelessWidget {
  const ManageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestion Produit'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Informations Produit'),
            const SizedBox(height: 16),
            _buildField(
              Icons.edit_note_rounded,
              'Désignation',
              'ex: Réfrigérateur Samsung',
            ),
            const SizedBox(height: 12),
            _buildField(
              Icons.category_outlined,
              'Catégorie',
              'Choisir une catégorie',
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildField(Icons.payments_outlined, 'Prix', '0.00'),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildField(
                    Icons.qr_code_scanner_rounded,
                    'Code-barres',
                    '123456789',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildSectionHeader('Stock / Inventaire'),
            const SizedBox(height: 16),
            _buildField(Icons.add_shopping_cart_rounded, 'Quantité', '0'),
            const SizedBox(height: 32),
            _buildFeedbackCard(),
            const SizedBox(height: 100), // Space for confirm bar
          ],
        ),
      ),
      bottomSheet: _buildConfirmationBar(),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: AppTheme.primaryColor,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildField(IconData icon, String label, String hint) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      borderRadius: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white54, fontSize: 11),
          ),
          TextField(
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Colors.white24, fontSize: 14),
              isDense: true,
              border: InputBorder.none,
              icon: Icon(icon, color: Colors.white70, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeedbackCard() {
    return GlassCard(
      color: Colors.white.withValues(alpha: 0.08),
      child: Column(
        children: [
          const Row(
            children: [
              Icon(Icons.info_outline_rounded, color: AppTheme.primaryColor),
              SizedBox(width: 12),
              Text(
                'Feedback Vocal',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Voulez-vous ajouter le produit "Réfrigérateur Samsung" au stock avec une quantité de 10 ?',
            style: TextStyle(fontSize: 14),
          ),
          const SizedBox(height: 8),
          Text(
            'هل تريد إضافة "ثلاجة سامسونج" بكمية 10؟',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.7),
              fontFamily: 'Roboto', // Fallback for AR if needed
            ),
            textAlign: TextAlign.right,
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmationBar() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.backgroundColor.withValues(alpha: 0.9),
        border: const Border(top: BorderSide(color: Colors.white10)),
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: const BorderSide(color: AppTheme.errorColor),
                foregroundColor: AppTheme.errorColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text('ANNULER'),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.accentColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text(
                'CONFIRMER',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

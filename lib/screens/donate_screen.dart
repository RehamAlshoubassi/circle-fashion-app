import 'package:flutter/material.dart';

import '../core/l10n/l10n_extension.dart';
import '../core/l10n/labels.dart';
import '../core/theme/app_colors.dart';
import '../models/donation.dart';
import '../state/app_scope.dart';

//donation form
class DonateScreen extends StatefulWidget {
  const DonateScreen({super.key, required this.onDone});

  final VoidCallback onDone;

  @override
  State<DonateScreen> createState() => _DonateScreenState();
}

class _DonateScreenState extends State<DonateScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _quantityController = TextEditingController(text: '1');
  final _notesController = TextEditingController();
  ClothingType? _type;
  ClothingCondition? _condition;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _quantityController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final donation = Donation(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      donorName: _nameController.text.trim(),
      phone: _phoneController.text.trim(),
      type: _type!,
      condition: _condition!,
      quantity: int.parse(_quantityController.text),
      notes: _notesController.text.trim(),
      createdAt: DateTime.now(),
    );
    await AppScope.of(context).activity.addDonation(donation);
    _formKey.currentState!.reset();
    _quantityController.text = '1';
    setState(() {
      _type = null;
      _condition = null;
    });
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.l10n.donationThanks)));
    widget.onDone();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.donateTitle)),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            const _DonateIntro(),
            const SizedBox(height: 20),
            TextFormField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(labelText: l10n.donorName),
              validator: (value) => (value == null || value.trim().length < 2)
                  ? l10n.donorNameError
                  : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(labelText: l10n.phoneNumber),
              validator: (value) =>
                  (value == null ||
                      value.replaceAll(RegExp(r'\D'), '').length < 9)
                  ? l10n.phoneError
                  : null,
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<ClothingType>(
              initialValue: _type,
              decoration: InputDecoration(labelText: l10n.clothingType),
              items: [
                for (final type in ClothingType.values)
                  DropdownMenuItem(value: type, child: Text(type.label(l10n))),
              ],
              onChanged: (value) => setState(() => _type = value),
              validator: (value) =>
                  value == null ? l10n.clothingTypeError : null,
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<ClothingCondition>(
              initialValue: _condition,
              decoration: InputDecoration(labelText: l10n.condition),
              items: [
                for (final condition in ClothingCondition.values)
                  DropdownMenuItem(
                    value: condition,
                    child: Text(condition.label(l10n)),
                  ),
              ],
              onChanged: (value) => setState(() => _condition = value),
              validator: (value) => value == null ? l10n.conditionError : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _quantityController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: l10n.piecesCount),
              validator: (value) {
                final quantity = int.tryParse(value ?? '');
                return (quantity == null || quantity < 1 || quantity > 100)
                    ? l10n.piecesError
                    : null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _notesController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: l10n.notesOptional,
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(onPressed: _submit, child: Text(l10n.submitDonation)),
          ],
        ),
      ),
    );
  }
}

//donation info card
class _DonateIntro extends StatelessWidget {
  const _DonateIntro();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Icon(Icons.recycling, size: 40, color: AppColors.primary),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              context.l10n.donateIntro,
              style: const TextStyle(height: 1.4, color: AppColors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

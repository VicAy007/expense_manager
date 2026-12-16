import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/expense_category.dart';
import '../providers/expense_provider.dart';

class AddCategoryDialog extends StatefulWidget {
  final Function(ExpenseCategory) onAdd;

  const AddCategoryDialog({super.key, required this.onAdd});

  @override
  State<AddCategoryDialog> createState() => _AddCategoryDialogState();
}

class _AddCategoryDialogState extends State<AddCategoryDialog> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Ajouter une nouvelle catégorie'),
      content: TextField(
        controller: _controller,
        decoration: InputDecoration(labelText: 'Nom de la catégorie'),
      ),
      actions: [
        TextButton(
          child: Text('Annuler'),
          onPressed: () => Navigator.of(context).pop(),
        ),
        TextButton(
          child: Text('Ajouter'),
          onPressed: () {
            var newCategory = ExpenseCategory(
              id: DateTime.now().toString(),
              name: _controller.text,
            );
            widget.onAdd(newCategory);
            Provider.of<ExpenseProvider>(
              context,
              listen: false,
            ).addCategory(newCategory);
            _controller.clear(); // Clear the input field
            Navigator.of(context).pop();
          },
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

import 'package:provider/provider.dart';

import 'package:material_ui/material_ui.dart';

import '../models/tag.dart';
import '../providers/expense_provider.dart';

class AddTagDialog extends StatefulWidget {
  final Function(Tag) onAdd;

  const AddTagDialog({super.key, required this.onAdd});

  @override
  State<AddTagDialog> createState() => _AddTagDialogState();
}

class _AddTagDialogState extends State<AddTagDialog> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Ajouter un nouveau tag'),
      content: TextField(
        controller: _controller,
        decoration: InputDecoration(labelText: 'Nom du tag'),
      ),
      actions: [
        TextButton(
          child: Text('Annuler'),
          onPressed: () => Navigator.of(context).pop(),
        ),
        TextButton(
          child: Text('Ajouter'),
          onPressed: () {
            var newTag = Tag(
              id: DateTime.now().toString(),
              name: _controller.text,
            );
            widget.onAdd(newTag);
            // Mettre à jour le fournisseur et l'interface utilisateur
            Provider.of<ExpenseProvider>(context, listen: false).addTag(newTag);
            // Effacer le champ de saisie pour la prochaine entrée
            _controller.clear();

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

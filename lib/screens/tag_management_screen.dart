import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/expense_provider.dart';
import '../widgets/add_tag_dialog.dart';

class TagManagementScreen extends StatelessWidget {
  const TagManagementScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Gérer les Étiquettes"),
        backgroundColor: Colors
            .deepPurple, // Couleur thématique similaire à vos inspirations
        foregroundColor: Colors.white,
      ),
      body: Consumer<ExpenseProvider>(
        builder: (context, provider, child) {
          return ListView.builder(
            itemCount: provider.tags.length,
            itemBuilder: (context, index) {
              final tag = provider.tags[index];
              return ListTile(
                title: Text(tag.name),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    // Supprimer l'étiquette
                    provider.deleteTag(tag.id);
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AddTagDialog(
              onAdd: (newTag) {
                Provider.of<ExpenseProvider>(
                  context,
                  listen: false,
                ).addTag(newTag);
                Navigator.pop(context); // Fermer la boîte de dialogue après avoir ajouté la nouvelle étiquette
              },
            ),
          );
        },
        tooltip: 'Ajouter une Nouvelle Étiquette',
        child: Icon(Icons.add),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/item_provider.dart';
import '../models/item_model.dart';

class CrudScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('CRUD')),
      body: Consumer<ItemProvider>(
        builder: (ctx, itemProvider, _) {
          return ListView.builder(
            itemCount: itemProvider.items.length,
            itemBuilder: (ctx, index) {
              var item = itemProvider.items[index];
              return ListTile(
                title: Text(item.name),
                subtitle: Text(item.description),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(Icons.edit),
                      onPressed: () {
                        _showEditDialog(context, item, itemProvider);
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () {
                        itemProvider.deleteItem(item.id);
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          _showAddDialog(context);
        },
      ),
    );
  }

  void _showAddDialog(BuildContext context) {
    var nameController = TextEditingController();
    var descriptionController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Adicionar Item'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameController, decoration: InputDecoration(labelText: 'Nome')),
            TextField(controller: descriptionController, decoration: InputDecoration(labelText: 'Descrição')),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
            },
            child: Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              if (nameController.text.isNotEmpty && descriptionController.text.isNotEmpty) {
                Provider.of<ItemProvider>(context, listen: false).addItem(
                  nameController.text,
                  descriptionController.text,
                );
                Navigator.of(ctx).pop();
              }
            },
            child: Text('Adicionar'),
          ),
        ],
      ),
    );
  }

  void _showEditDialog(BuildContext context, Item item, ItemProvider itemProvider) {
    var nameController = TextEditingController(text: item.name);
    var descriptionController = TextEditingController(text: item.description);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Editar Item'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameController, decoration: InputDecoration(labelText: 'Nome')),
            TextField(controller: descriptionController, decoration: InputDecoration(labelText: 'Descrição')),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
            },
            child: Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              if (nameController.text.isNotEmpty && descriptionController.text.isNotEmpty) {
                itemProvider.updateItem(
                  item.id,
                  nameController.text,
                  descriptionController.text,
                );
                Navigator.of(ctx).pop();
              }
            },
            child: Text('Salvar'),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/foundation.dart';

import '../../models/expense.dart';
import '../../models/expense_category.dart';
import '../../models/tag.dart';

import 'package:localstorage/localstorage.dart';

import 'dart:convert';

class ExpenseProvider with ChangeNotifier {
  final LocalStorage storage;
  // Liste des dépenses
  List<Expense> _expenses = [];

  // Liste des catégories
  final List<ExpenseCategory> _categories = [
    ExpenseCategory(id: '1', name: 'Nourriture', isDefault: true),
    ExpenseCategory(id: '2', name: 'Transport', isDefault: true),
    ExpenseCategory(id: '3', name: 'Divertissement', isDefault: true),
    ExpenseCategory(id: '4', name: 'Bureau', isDefault: true),
    ExpenseCategory(id: '5', name: 'Salle de sport', isDefault: true),
  ];

  // Liste des étiquettes
  final List<Tag> _tags = [
    Tag(id: '1', name: 'Petit-déjeuner'),
    Tag(id: '2', name: 'Déjeuner'),
    Tag(id: '3', name: 'Dîner'),
    Tag(id: '4', name: 'Gâterie'),
    Tag(id: '5', name: 'Café'),
    Tag(id: '6', name: 'Restaurant'),
    Tag(id: '7', name: 'Train'),
    Tag(id: '8', name: 'Vacances'),
    Tag(id: '9', name: 'Anniversaire'),
    Tag(id: '10', name: 'Régime'),
    Tag(id: '11', name: 'Soirée cinéma'),
    Tag(id: '12', name: 'Technologie'),
    Tag(id: '13', name: 'Choses de voiture'),
    Tag(id: '14', name: 'Prendre soin de soi'),
    Tag(id: '15', name: 'Streaming'),
  ];

  // Getters
  List<Expense> get expenses => _expenses;
  List<ExpenseCategory> get categories => _categories;
  List<Tag> get tags => _tags;

  ExpenseProvider(this.storage) {
    _loadExpensesFromStorage();
  }

  void _loadExpensesFromStorage() {
    var storedExpenses = storage.getItem('expenses');
    if (storedExpenses != null) {
      final List<dynamic> decoded = jsonDecode(storedExpenses as String);
      _expenses = decoded
          .map((item) => Expense.fromJson(Map<String, dynamic>.from(item)))
          .toList();
      notifyListeners();
    }
  }

  // Ajouter une dépense
  void addExpense(Expense expense) {
    _expenses.add(expense);
    _saveExpensesToStorage();
    notifyListeners();
  }

  void _saveExpensesToStorage() {
    storage.setItem(
      'expenses',
      jsonEncode(_expenses.map((e) => e.toJson()).toList()),
    );
  }

  void addOrUpdateExpense(Expense expense) {
    int index = _expenses.indexWhere((e) => e.id == expense.id);
    if (index != -1) {
      // Mettre à jour la dépense existante
      _expenses[index] = expense;
    } else {
      // Ajouter une nouvelle dépense
      _expenses.add(expense);
    }
    _saveExpensesToStorage(); // Enregistrer la liste mise à jour dans le stockage local
    notifyListeners();
  }

  // Supprimer une dépense
  void deleteExpense(String id) {
    _expenses.removeWhere((expense) => expense.id == id);
    _saveExpensesToStorage(); // Enregistrer la liste mise à jour dans le stockage local
    notifyListeners();
  }

  // Ajouter une catégorie
  void addCategory(ExpenseCategory category) {
    if (!_categories.any((cat) => cat.name == category.name)) {
      _categories.add(category);
      notifyListeners();
    }
  }

  // Supprimer une catégorie
  void deleteCategory(String id) {
    _categories.removeWhere((category) => category.id == id);
    notifyListeners();
  }

  // Ajouter une étiquette
  void addTag(Tag tag) {
    if (!_tags.any((t) => t.name == tag.name)) {
      _tags.add(tag);
      notifyListeners();
    }
  }

  // Supprimer une étiquette
  void deleteTag(String id) {
    _tags.removeWhere((tag) => tag.id == id);
    notifyListeners();
  }

  void removeExpense(String id) {
    _expenses.removeWhere((expense) => expense.id == id);
    _saveExpensesToStorage(); // Enregistrer la liste mise à jour dans le stockage local
    notifyListeners();
  }
}

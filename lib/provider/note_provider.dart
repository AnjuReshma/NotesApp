import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../model/note_model.dart';


class NoteProvider extends ChangeNotifier {
final Box<Note> _box = Hive.box<Note>('notes');


String _searchQuery = '';
String _selectedCategory = 'All';
bool _darkMode = false;


bool get darkMode => _darkMode;
String get selectedCategory => _selectedCategory;


List<Note> get notes {
var list = _box.values.where((n) => !n.isArchived).toList();


if (_selectedCategory != 'All') {
list = list.where((n) => n.category == _selectedCategory).toList();
}


if (_searchQuery.isNotEmpty) {
list = list
.where((n) => n.title.toLowerCase().contains(_searchQuery.toLowerCase()))
.toList();
}


list.sort((a, b) => b.isPinned ? 1 : -1);
return list;
}
List<String> get categories {
  final existingCategories = _box.values.map((e) => e.category).toSet();
  return ['All', 'General', 'Work', 'Personal', 'Ideas', 'Todo']
      .where((cat) => cat == 'All' || existingCategories.contains(cat))
      .toList();
}
List<Note> get archivedNotes => _box.values.where((n) => n.isArchived).toList();


void toggleTheme() {
_darkMode = !_darkMode;
notifyListeners();
}


void setSearch(String value) {
_searchQuery = value;
notifyListeners();
}


void setCategory(String value) {
_selectedCategory = value;
notifyListeners();
}


void addNote(Note note) {
_box.add(note);
notifyListeners();
}
void updateNote(Note note, String title, String content) {
note.title = title;
note.content = content;
note.save();
notifyListeners();
}


void togglePin(Note note) {
note.isPinned = !note.isPinned;
note.save();
notifyListeners();
}


void toggleArchive(Note note) {
note.isArchived = !note.isArchived;
note.save();
notifyListeners();
}


void deleteNote(Note note) {
note.delete();
notifyListeners();
}
}

import 'package:hive/hive.dart';
part 'note_model.g.dart';


@HiveType(typeId: 1)
class Note extends HiveObject {
@HiveField(0)
String title;


@HiveField(1)
String content;


@HiveField(2)
String category;


@HiveField(3)
int color;


@HiveField(4)
DateTime createdAt;


@HiveField(5)
bool isPinned;


@HiveField(6)
bool isArchived;


Note({
required this.title,
required this.content,
required this.category,
required this.color,
required this.createdAt,
this.isPinned = false,
this.isArchived = false,
});
}
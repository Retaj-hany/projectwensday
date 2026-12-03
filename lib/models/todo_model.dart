class TodoModel {
  final int id;
  final String title;
  final String? description;
  final bool isCompleted;
  final String createdAt;

  new({
    required this.id,
    required this.title,
    required this.description,
    required this.isCompleted,
    required this.createdAt,
  });
}

class TodoList {
  final List<TodoModel> todoss;
  final String message;
  final bool status;

  new({required this.todoss, required this.message, required this.status});

  factory TodoList.fromjson(Map json) {
    final templist = json["todoList"] 
        .map<TodoModel>(
          (item) => TodoModel(
            id: item["id"],
            title: item["title"],
            description: item["description"] ?? "",
            isCompleted: item["isCompleted"],
            createdAt: item["createdAt"],
          ),
        )
        .toList();
    return TodoList(
      todoss: templist,
      message: json["message"],
      status: json["status"],
    );
  }
}

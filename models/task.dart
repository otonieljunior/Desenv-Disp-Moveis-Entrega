class Task {
  String id;
  String title;
  bool done;
  String date; 

  Task({
    required this.id,
    required this.title,
    required this.done,
    required this.date,
  });

  factory Task.fromMap(Map<String, dynamic> m) => Task(
    id: m['id'],
    title: m['title'],
    done: m['done'],
    date: m['date'],
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'done': done,
    'date': date,
  };
}

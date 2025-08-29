class Task {
  String content;
  DateTime timestamp;
  bool done;

  Task(
    {
      required this.content,
      required this.timestamp,
      required this.done,
    }
  );

  factory Task.fromMap(Map m) {
    return Task(
      content: m['content'],
      timestamp: m['timestamp'],
      done: m['done'],
    );
  }

  Map toMap() {
    return {
      "content": content,
      "timestamp": timestamp,
      "done": done,
    };
  }
}
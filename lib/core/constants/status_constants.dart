enum NotionStatus {
  inProgress('In Progress'),
  todo('Todo'),
  done('Done');

  final String value;
  const NotionStatus(this.value);

  static NotionStatus fromString(String value) {
    return NotionStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => NotionStatus.todo,
    );
  }
} 
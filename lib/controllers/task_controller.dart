import '../data/services/task_service.dart';

class TaskController {
  final TaskService _service = TaskService();

  getTasks() => _service.getTasks();
  deleteTask(int id) => _service.deleteTask(id);
}

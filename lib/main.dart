import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mushroom Reminder',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B4513),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class Task {
  final String id;
  final String title;
  final String description;
  final DateTime? dueDate;
  bool isDone;

  Task({
    required this.id,
    required this.title,
    required this.description,
    this.dueDate,
    this.isDone = false,
  });

  String get formattedDate {
    if (dueDate == null) return 'Tidak ada deadline';
    return DateFormat('dd MMM yyyy • HH:mm').format(dueDate!);
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Task> tasks = [
    Task(
      id: '1',
      title: 'Belajar Flutter',
      description: 'Pelajari navigation & state management',
      dueDate: DateTime.now().add(const Duration(days: 1)),
    ),
    Task(
      id: '2',
      title: 'Mengerjakan Laporan',
      description: 'Selesaikan laporan praktikum',
      dueDate: DateTime.now().add(const Duration(days: 2)),
    ),
  ];

  void addTask(Task task) {
    setState(() {
      tasks.add(task);
    });
  }

  void deleteTask(String id) {
    setState(() {
      tasks.removeWhere((task) => task.id == id);
    });
  }

  int get completedTasks =>
      tasks.where((task) => task.isDone).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7F2),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFD2691E),
                    Color(0xFF8B4513),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(35),
                  bottomRight: Radius.circular(35),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          '🍄',
                          style: TextStyle(fontSize: 34),
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Mushroom Reminder',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Tetap produktif hari ini ✨',
                              style: TextStyle(
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  Row(
                    children: [
                      Expanded(
                        child: _buildInfoCard(
                          '${tasks.length}',
                          'Total Tugas',
                          Icons.assignment,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildInfoCard(
                          '$completedTasks',
                          'Selesai',
                          Icons.check_circle,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: tasks.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [
                          Text(
                            '🍄',
                            style: TextStyle(fontSize: 80),
                          ),
                          SizedBox(height: 12),
                          Text(
                            'Belum ada tugas',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: tasks.length,
                      itemBuilder: (context, index) {
                        final task = tasks[index];

                        return AnimatedContainer(
                          duration:
                              const Duration(milliseconds: 300),
                          margin:
                              const EdgeInsets.only(bottom: 18),
                          child: Material(
                            elevation: 6,
                            borderRadius:
                                BorderRadius.circular(28),
                            color: task.isDone
                                ? const Color(0xFFE8F5E9)
                                : Colors.white,
                            child: InkWell(
                              borderRadius:
                                  BorderRadius.circular(28),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        DetailScreen(task: task),
                                  ),
                                );
                              },
                              child: Padding(
                                padding:
                                    const EdgeInsets.all(18),
                                child: Row(
                                  children: [
                                    Container(
                                      padding:
                                          const EdgeInsets.all(
                                              14),
                                      decoration: BoxDecoration(
                                        gradient:
                                            const LinearGradient(
                                          colors: [
                                            Color(0xFFFFD8B5),
                                            Color(0xFFFFB074),
                                          ],
                                        ),
                                        borderRadius:
                                            BorderRadius
                                                .circular(20),
                                      ),
                                      child: const Text(
                                        '🍄',
                                        style: TextStyle(
                                            fontSize: 28),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment
                                                .start,
                                        children: [
                                          Text(
                                            task.title,
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight:
                                                  FontWeight.bold,
                                              decoration:
                                                  task.isDone
                                                      ? TextDecoration
                                                          .lineThrough
                                                      : null,
                                            ),
                                          ),
                                          const SizedBox(
                                              height: 6),
                                          Text(
                                            task.description,
                                            style: TextStyle(
                                              color: Colors
                                                  .grey.shade700,
                                            ),
                                          ),
                                          const SizedBox(
                                              height: 12),
                                          Row(
                                            children: [
                                              const Icon(
                                                Icons.schedule,
                                                size: 16,
                                                color: Colors
                                                    .brown,
                                              ),
                                              const SizedBox(
                                                  width: 5),
                                              Text(
                                                task.formattedDate,
                                                style:
                                                    const TextStyle(
                                                  fontSize: 12,
                                                  color:
                                                      Colors.brown,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    Column(
                                      children: [
                                        Checkbox(
                                          value: task.isDone,
                                          activeColor:
                                              Colors.green,
                                          onChanged: (value) {
                                            setState(() {
                                              task.isDone =
                                                  value!;
                                            });
                                          },
                                        ),
                                        IconButton(
                                          onPressed: () {
                                            deleteTask(
                                                task.id);
                                          },
                                          icon: const Icon(
                                            Icons.delete_outline,
                                            color: Colors.red,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF8B4513),
        foregroundColor: Colors.white,
        elevation: 8,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Tugas'),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddTaskScreen(),
            ),
          );

          if (result != null && result is Task) {
            addTask(result);
          }
        },
      ),
    );
  }

  Widget _buildInfoCard(
    String value,
    String label,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 30),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() =>
      _AddTaskScreenState();
}

class _AddTaskScreenState
    extends State<AddTaskScreen> {
  final titleController = TextEditingController();
  final descController = TextEditingController();

  DateTime? selectedDate;

  Future<void> pickDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );

    if (pickedDate != null && mounted) {
      final pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (pickedTime != null && mounted) {
        setState(() {
          selectedDate = DateTime(
            pickedDate.year,
            pickedDate.month,
            pickedDate.day,
            pickedTime.hour,
            pickedTime.minute,
          );
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7F2),
      appBar: AppBar(
        title: const Text('Tambah Tugas 🍄'),
        backgroundColor: Colors.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            _buildField(
              controller: titleController,
              hint: 'Judul tugas',
              icon: Icons.assignment,
            ),
            const SizedBox(height: 20),
            _buildField(
              controller: descController,
              hint: 'Deskripsi tugas',
              icon: Icons.description,
              maxLines: 4,
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    const Color(0xFFFFD8B5),
                foregroundColor:
                    const Color(0xFF6D4C41),
                padding:
                    const EdgeInsets.symmetric(
                        vertical: 16),
              ),
              onPressed: pickDate,
              icon: const Icon(Icons.calendar_month),
              label: Text(
                selectedDate == null
                    ? 'Pilih Deadline'
                    : DateFormat(
                        'dd MMM yyyy • HH:mm',
                      ).format(selectedDate!),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    const Color(0xFF8B4513),
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(
                        vertical: 18),
              ),
              onPressed: () {
                final task = Task(
                  id: DateTime.now()
                      .millisecondsSinceEpoch
                      .toString(),
                  title: titleController.text,
                  description:
                      descController.text,
                  dueDate: selectedDate,
                );

                Navigator.pop(context, task);
              },
              child: const Text(
                'Simpan Tugas',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.all(20),
        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(24),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  final Task task;

  const DetailScreen({
    super.key,
    required this.task,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7F2),
      appBar: AppBar(
        title: const Text('Detail Tugas 🍄'),
        backgroundColor: Colors.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
                BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(
                color:
                    Colors.brown.withValues(alpha: 0.1),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  '🍄',
                  style: TextStyle(fontSize: 90),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                task.title,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                task.description,
                style: TextStyle(
                  fontSize: 16,
                  height: 1.7,
                  color: Colors.grey.shade700,
                ),
              ),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE7D2),
                  borderRadius:
                      BorderRadius.circular(22),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.schedule,
                      color: Colors.brown,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        task.formattedDate,
                        style: const TextStyle(
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
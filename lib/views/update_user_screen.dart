import 'package:flutter/material.dart';
import '../controllers/user_controller.dart';

class UpdateUserScreen extends StatefulWidget {
  const UpdateUserScreen({super.key});

  @override
  State<UpdateUserScreen> createState() => _UpdateUserScreenState();
}

class _UpdateUserScreenState extends State<UpdateUserScreen> {
  final UserController controller = UserController();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  void loadUser() async {
    try {
      final user = await controller.getUser();
      setState(() {
        nameController.text = user['name'] ?? '';
        phoneController.text = user['phone'] ?? '';
        loading = false;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Error loading user: $e")));
        setState(() => loading = false);
      }
    }
  }

  void updateUser() async {
    setState(() => loading = true);
    try {
      final data = {"name": nameController.text, "phone": phoneController.text};
      final result = await controller.updateUser(data);

      if (mounted) {
        setState(() {
          // Cập nhật lại UI với dữ liệu từ server trả về
          nameController.text = result['name'] ?? nameController.text;
          phoneController.text = result['phone'] ?? phoneController.text;
          loading = false;
        });

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Update success!")));
        print("Updated user: $result");
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Update failed: $e")));
        setState(() => loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return const Center(child: CircularProgressIndicator());

    return Scaffold(
      appBar: AppBar(title: const Text("Update User")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextFormField(controller: nameController),
            TextFormField(controller: phoneController),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: updateUser, child: const Text("Save")),
          ],
        ),
      ),
    );
  }
}

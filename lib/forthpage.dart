import 'package:material_ui/material_ui.dart';

class ForthPage extends StatelessWidget {
  final String telephonenumber;
  const ForthPage({super.key, required this.telephonenumber});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Forth Page"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          children: [
            Text('telephone_number: $telephonenumber'),
            btnBack(context),
          ],
        ),
      ),
    );
  }

  Widget btnBack(BuildContext context) => TextButton(
    onPressed: () => Navigator.pop(context),
    child: const Text("Go Back"),
  );
}

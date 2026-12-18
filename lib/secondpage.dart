import 'package:material_ui/material_ui.dart';

import 'main.dart';
import 'thirdpage.dart';

class SecondPage extends StatefulWidget {
  final int studentid;
  const SecondPage({super.key, required this.studentid});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Second Page"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          children: [
            const Text("Second Page"),
            const SizedBox(height: 24),
            Text('Student: ${widget.studentid}'),
            const SizedBox(height: 24),
            btntoMainPage(context),
            btntoThirdPage(context),
            btnBack(context),
          ],
        ),
      ),
    );
  }

  Widget btntoMainPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const MyHomePage(title: 'Page Connection'),
      ),
    ),
    child: const Text("Go to Main Page"),
  );

  Widget btntoThirdPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            Thirdpage(num: 0, text: 'from second page', boolean: true),
      ),
    ),
    child: const Text("Go to Third Page"),
  );

  Widget btnBack(BuildContext context) => TextButton(
    onPressed: () => Navigator.pop(context),
    child: const Text("Go Back"),
  );
}

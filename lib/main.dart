import 'package:flutter/material.dart';

void main() {
  runApp(const AccessibilityDemoApp());
}

class AccessibilityDemoApp extends StatelessWidget {
  const AccessibilityDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Accessibility Demo",
      home: const AccessibilityHomePage(),
    );
  }
}

class AccessibilityHomePage extends StatefulWidget {
  const AccessibilityHomePage({super.key});

  @override
  State<AccessibilityHomePage> createState() =>
      _AccessibilityHomePageState();
}

class _AccessibilityHomePageState
    extends State<AccessibilityHomePage> {
  bool notifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Accessibility Demo"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          MergeSemantics(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [

                    Semantics(
                      label: "Profile picture of John Smith",
                      image: true,
                      child: const CircleAvatar(
                        radius: 40,
                        child: Text(
                          "JS",
                          style: TextStyle(fontSize: 24),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      "John Smith",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Text(
                      "Flutter Developer",
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [

              Semantics(
                label: "Call John",
                hint: "Double tap to call",
                button: true,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.call),
                  label: const Text("Call"),
                ),
              ),

              Semantics(
                label: "Send Email",
                hint: "Double tap to send email",
                button: true,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.email),
                  label: const Text("Email"),
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          Semantics(
            label: "Settings",
            hint: "Double tap to open settings",
            button: true,
            child: MergeSemantics(
              child: ListTile(
                leading: ExcludeSemantics(
                  child: const Icon(Icons.settings),
                ),
                title: ExcludeSemantics(
                  child: const Text("Settings"),
                ),
                trailing: ExcludeSemantics(
                  child: const Icon(Icons.arrow_forward_ios),
                ),
                onTap: () {},
              ),
            ),
          ),

          const Divider(),

          MergeSemantics(
            child: SwitchListTile(
              value: notifications,
              onChanged: (value) {
                setState(() {
                  notifications = value;
                });
              },
              title: const Text("Receive Notifications"),
            ),
          ),

          const SizedBox(height: 30),

          const Center(
            child: ExcludeSemantics(
              child: FlutterLogo(
                size: 100,
              ),
            ),
          ),

          const SizedBox(height: 10),

          const Center(
            child: Text("Flutter Logo"),
          ),
        ],
      ),
    );
  }
}
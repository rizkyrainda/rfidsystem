import 'package:flutter/material.dart';

class SettingRFIDTag extends StatefulWidget {
  const SettingRFIDTag({Key? key}) : super(key: key);

  @override
  _SettingRFIDTagState createState() => _SettingRFIDTagState();
}

class _SettingRFIDTagState extends State<SettingRFIDTag> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Setting RFID Tag')),
      body: Container(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            TextFormField(
              decoration: new InputDecoration(hintText: "Masukan ID Sarana", labelText: "ID Sarana", icon: Icon(Icons.abc)),
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              children: [
                ElevatedButton(onPressed: () {}, child: Text("Submit")),
                const SizedBox(
                  width: 10,
                ),
                ElevatedButton(onPressed: () {}, child: Text("Refresh")),
              ],
            )
          ],
        ),
      ),
    );
  }
}

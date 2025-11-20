import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Selectable Buttons',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Custom buttons'),
        ),
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                SelectableButton(),
                SizedBox(height: 16),
                SelectableButton(),
                SizedBox(height: 16),
                SelectableButton(),
                SizedBox(height: 16),
                SelectableButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SelectableButton extends StatefulWidget {
  const SelectableButton({super.key});

  @override
  State<SelectableButton> createState() => _SelectableButtonState();
}

class _SelectableButtonState extends State<SelectableButton> {
  bool _selected = false;

  String get _label => _selected ? 'Selected' : 'Not selected';
  Color get _textColor => _selected ? Colors.white : Colors.black;
  Color get _bgColor => _selected ? Colors.blue[500]! : Colors.blue[50]!;

  void _toggle() => setState(() => _selected = !_selected);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 400,
      height: 100,
      child: ElevatedButton(
        onPressed: _toggle,
        style: ElevatedButton.styleFrom(
          backgroundColor: _bgColor,
          shape: const StadiumBorder(),
          elevation: 4,
        ),
        child: Center(
          child: Text(
            _label,
            style: TextStyle(color: _textColor, fontSize: 20),
          ),
        ),
      ),
    );
  }
}

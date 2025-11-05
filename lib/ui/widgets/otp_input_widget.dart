import 'package:avees/app/colors.dart';
import 'package:flutter/material.dart';

class OtpInput extends StatefulWidget {
  final int cellCount;
  final Function(String) onCodeChanged;

  const OtpInput(
      {super.key, required this.cellCount, required this.onCodeChanged});

  @override
  State<OtpInput> createState() => _OtpInputState();
}

class _OtpInputState extends State<OtpInput> {
  late List<TextEditingController> _controllers;
  late List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers =
        List.generate(widget.cellCount, (_) => TextEditingController());
    _focusNodes = List.generate(widget.cellCount, (_) => FocusNode());
  }

  void _onChanged(int index) {
    if (_controllers[index].text.isNotEmpty) {
      if (index < widget.cellCount - 1) {
        FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
      } else {
        _focusNodes[index].unfocus();
      }
    } else if (_controllers[index].text.isEmpty) {
      if (index > 0) {
        FocusScope.of(context).requestFocus(_focusNodes[index - 1]);
      }
    }
    String code = _controllers.map((controller) => controller.text).join();
    widget.onCodeChanged(code);
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context).width / widget.cellCount - 10;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(widget.cellCount, (index) {
        return Container(
          width: size,
          height: size,
          padding: EdgeInsets.all(2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            border: Border.all(color: Color(0xFFF9FAFB)),
          ),
          child: Center(
            child: TextField(
              cursorColor: AppColor.primary,
              controller: _controllers[index],
              focusNode: _focusNodes[index],
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              maxLength: 1,
              style: TextStyle(
                fontSize: 16,
                color: Colors.black,
              ),
              decoration: InputDecoration(
                counterText: '',
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: AppColor.primary,
                  ),
                ),
                border: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: AppColor.neural300,
                  ),
                ),
              ),
              onChanged: (text) {
                _onChanged(index);
              },
            ),
          ),
        );
      }),
    );
  }
}

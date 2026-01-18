import 'package:flutter/material.dart';

class TodoBottomSheet extends StatefulWidget {
  final TextEditingController controller;
  final String title;
  final String buttonTitle;
  final VoidCallback onPressed;
  final VoidCallback onCancel;
  const TodoBottomSheet({
    super.key,
    required this.controller,
    required this.title,
    required this.onCancel,
    required this.onPressed,
    required this.buttonTitle,
  });

  @override
  State<TodoBottomSheet> createState() => _TodoBottomSheetState();
}

class _TodoBottomSheetState extends State<TodoBottomSheet> {
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();

    // Auto focus AFTER bottom sheet is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(_focusNode);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        left: 20,
        right: 20,
      ),
      child: Column(
        spacing: 10,
        crossAxisAlignment: .start,
        mainAxisSize: .min,
        children: [
          Text(widget.title, style: TextStyle(fontWeight: .bold, fontSize: 20)),
          TextFormField(
            focusNode: _focusNode,
            keyboardType: TextInputType.text,
            controller: widget.controller,
            decoration: InputDecoration(
              hintText: "Enter task name",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
          Row(
            spacing: 10,
            mainAxisAlignment: .end,
            children: [
              MaterialButton(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10),
                ),
                elevation: 2,
                color: Colors.amber,
                onPressed: () {
                  widget.onPressed();
                },
                child: Text(
                  widget.buttonTitle,
                  style: TextStyle(color: Colors.black),
                ),
              ),
              MaterialButton(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10),
                ),
                elevation: 2,
                color: Colors.amber,
                onPressed: () {
                  widget.onCancel();
                },
                child: Text("Cancel", style: TextStyle(color: Colors.black)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

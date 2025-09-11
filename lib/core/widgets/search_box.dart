import 'package:flutter/material.dart';

class SearchBox extends StatefulWidget {
  const SearchBox({super.key, this.hintText, this.controller, this.onChange, this.isLoading = false, this.onClear});

  final String? hintText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChange;
  final VoidCallback? onClear;
  final bool isLoading;

  @override
  State<SearchBox> createState() => _SearchBoxState();
}

class _SearchBoxState extends State<SearchBox> {
  late final TextEditingController _controller = widget.controller ?? TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(40),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.15), offset: const Offset(0, 2), blurRadius: 8),
          ],
        ),
        child: TextField(
          controller: _controller,
          onChanged: widget.onChange,
          decoration: InputDecoration(
            hintText: widget.hintText ?? "",
            hintStyle: TextStyle(color: Colors.grey.shade500),
            border: InputBorder.none,
            isDense: true,
            contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            prefixIcon: widget.isLoading
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: Padding(padding: EdgeInsets.all(12), child: CircularProgressIndicator(strokeWidth: 4)),
                  )
                : Icon(Icons.search, size: 24),
            suffixIcon: _controller.text.isNotEmpty
                ? IconButton(
                    // padding: EdgeInsets.zero,
                    // constraints: const BoxConstraints(),
                    icon: const Icon(Icons.clear, size: 24),
                    onPressed: () {
                      _controller.clear();
                      widget.onClear?.call();
                      widget.onChange?.call('');
                      setState(() {});
                    },
                  )
                : null,
          ),
        ),
      ),
    );
  }
}

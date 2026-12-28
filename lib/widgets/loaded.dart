import 'package:flutter/material.dart';

/// Shows what [load] brings: a spinner while it loads, the error if it fails.
class Loaded<T> extends StatefulWidget {
  const Loaded({super.key, required this.load, required this.builder});

  /// Called once, when the widget first appears.
  final Future<T> Function() load;
  final Widget Function(BuildContext context, T value) builder;

  @override
  State<Loaded<T>> createState() => _LoadedState<T>();
}

class _LoadedState<T> extends State<Loaded<T>> {
  late final Future<T> _future = widget.load();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.hasError) return Center(child: Text('Lỗi: ${snapshot.error}'));
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
        return widget.builder(context, snapshot.data as T);
      },
    );
  }
}

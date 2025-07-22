import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';

class SlidableList extends StatelessWidget {
  const SlidableList({
    super.key,
    required this.child,
    required this.index,
    required this.onDismissed,
    required this.onPressDelete,
  });

  final Widget child;
  final int index;
  final Function() onDismissed;
  final Function(BuildContext)? onPressDelete;
  @override
  Widget build(BuildContext context) {
    return Slidable(
      key: ValueKey(index),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        extentRatio: 0.2,
        dismissible: DismissiblePane(onDismissed: onDismissed),
        children: [
          SlidableAction(
            onPressed: onPressDelete,
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            icon: Entypo.trash,
          ),
        ],
      ),
      child: child,
    );
  }
}

import 'package:flutter/material.dart';

class DraggableCard extends StatefulWidget {
  const DraggableCard({super.key, this.child, this.onDragEnd});

  final Widget? child;
  final VoidCallback? onDragEnd;

  @override
  State<DraggableCard> createState() => _DraggableCardState();
}

class _DraggableCardState extends State<DraggableCard>
    with SingleTickerProviderStateMixin {
  final ValueNotifier<Offset> _dragOffset = ValueNotifier(Offset.zero);

  void updateDragOffset(Offset delta) {
    _dragOffset.value += delta;
  }

  void resetDragOffset() {
    _dragOffset.value = Offset.zero;
  }

  @override
  void dispose() {
    _dragOffset.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Draggable(
      onDragUpdate: (details) {
        updateDragOffset(details.delta);
      },
      feedback: ValueListenableBuilder(
        valueListenable: _dragOffset,
        builder: (context, offset, child) {
          return Transform.rotate(
            angle: (offset.dx / 800),
            child: Material(color: Colors.transparent, child: widget.child),
          );
        },
      ),
      onDragEnd: (details) {
        final double screenWidth = MediaQuery.of(context).size.width;
        final double screenHeight = MediaQuery.of(context).size.height;
        final Offset center = Offset(screenWidth / 2, screenHeight / 2);
        final Offset cardCenter = details.offset + const Offset(165, 175);

        if ((cardCenter - center).distance > 200) {
          widget.onDragEnd?.call();
          resetDragOffset();
        } else {
          resetDragOffset();
        }
      },
      onDragStarted: () => resetDragOffset(),
      childWhenDragging: const SizedBox.shrink(),
      child: widget.child ?? const SizedBox.shrink(),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:billy/common/widgets/custom_shapes/containers/circular_container.dart';
import 'package:billy/common/widgets/custom_shapes/curved_edges/curved_edges_widgets.dart';
import 'package:billy/utils/constants/colors.dart';

class XPrimaryHeaderContainer extends StatelessWidget {
  const XPrimaryHeaderContainer({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return XCurvedEdgeWidgets(
      child: Container(
        color: XColors.primary,
        padding: const EdgeInsets.all(0),
        child: Stack(
            children: [
              Positioned( 
                top: -150, 
                right: -250,
                child: XCircularContainer(backgroundColor: XColors.textWhite.withOpacity(0.1))
              ),
              Positioned(
                top: 100, 
                right: -300,
                child: XCircularContainer(backgroundColor: XColors.textWhite.withOpacity(0.1))
              ),

              child,
            ],
          ),
      ),
    );
  }
}
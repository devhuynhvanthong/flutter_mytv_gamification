import 'package:flutter/material.dart';

class LoadingProgressIndicator extends StatelessWidget {
  const LoadingProgressIndicator(
      {super.key, this.isBackground, this.loadingColor});

  final bool? isBackground;
  final Color? loadingColor;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.width * 0.2;
    return Container(
      width: double.infinity,
      height: double.infinity,
      alignment: Alignment.center,
      child: Stack(
        children: [
          ModalBarrier(
            dismissible: false,
            color:
                isBackground != false ? Color(0xB3000000) : Colors.transparent,
          ),
          Center(
            child: Container(
              width: size,
              height: size,
              color: Colors.transparent,
              alignment: Alignment.center,
              child: CircularProgressIndicator(color: loadingColor ??Colors.white),
            ),
          )
        ],
      ),
    );
  }
}

import 'package:baemin/common/const/colors.dart';
import 'package:baemin/common/layout/default_layout.dart';
import 'package:baemin/common/view/root_tab.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OrderDoneScreen extends StatelessWidget {
  static String routeName = 'orderDone';
  const OrderDoneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultLayout(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.thumb_up_alt_outlined,
              color: PRIMARY_COLOR,
              size: 50,
            ),
            const SizedBox(height: 32),
            Text('결제가 완료되었습니다.',
            textAlign: TextAlign.center,),
            const SizedBox(height: 32),
            ElevatedButton(
                onPressed: () {
                  context.goNamed(RootTab.routeName);
                },
                style: ElevatedButton.styleFrom(
                  foregroundColor: PRIMARY_COLOR,
                ),
                child: Text('홈으로'))
          ],
        ),
      ),
    );
  }
}

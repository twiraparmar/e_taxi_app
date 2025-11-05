import 'package:avees/app/colors.dart';
import 'package:avees/gen/assets.gen.dart';
import 'package:avees/gen/fonts.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

enum DrawerMenuItemType { start, end, other }

void applyDarkWhiteSystemUi() {
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle.dark.copyWith(
      statusBarColor: Colors.white,
      systemNavigationBarColor: Colors.white,
    ),
  );
}

void applyDarkTransparentSystemUi() {
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle.dark.copyWith(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
    ),
  );
}

void applyDarkBlackSystemUi() {
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle.dark.copyWith(
      statusBarColor: Colors.black,
      systemNavigationBarColor: Colors.black,
    ),
  );
}

Widget drawerMenuItemWidget({
  required String title,
  required String iconPath,
  required GestureTapCallback? onTap,
  DrawerMenuItemType type = DrawerMenuItemType.other,
}) {
  BorderRadius borderRadius = BorderRadius.zero;
  if (type == DrawerMenuItemType.start) {
    borderRadius = BorderRadius.only(
      topLeft: Radius.circular(10),
      topRight: Radius.circular(10),
    );
  } else if (type == DrawerMenuItemType.end) {
    borderRadius = BorderRadius.only(
      bottomLeft: Radius.circular(10),
      bottomRight: Radius.circular(10),
    );
  }
  return Padding(
    padding: EdgeInsets.only(
      left: 10,
      right: 10,
    ),
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        padding: EdgeInsets.only(
          left: 10,
          right: 10,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: borderRadius,
          border: Border(
            left: BorderSide(color: AppColor.neural300),
            right: BorderSide(color: AppColor.neural300),
            top: BorderSide(color: AppColor.neural300),
            bottom: type == DrawerMenuItemType.end
                ? BorderSide(color: AppColor.neural300)
                : BorderSide.none,
          ),
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              iconPath,
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  left: 5,
                  right: 5,
                ),
                child: Text(
                  title,
                  style: TextStyle(
                    color: AppColor.drawerMenuItemTitle,
                    fontFamily: FontFamily.manrope,
                  ),
                ),
              ),
            ),
            SvgPicture.asset(
              Assets.svgs.icCaretRight,
            ),
          ],
        ),
      ),
    ),
  );
}

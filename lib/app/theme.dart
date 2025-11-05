import 'package:avees/app/colors.dart';
import 'package:avees/gen/fonts.gen.dart';
import 'package:flutter/material.dart';

var lightTheme = ThemeData(
  useMaterial3: true,
  primaryColor: AppColor.primary,
  fontFamily: FontFamily.manrope,
  scaffoldBackgroundColor: Colors.white,
  // dialogTheme: DialogTheme(
  //   elevation: 15,
  // ),
  dropdownMenuTheme: DropdownMenuThemeData(
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      isDense: true,
      fillColor: AppColor.neural300.withAlpha(100),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(
          color: AppColor.neural300,
          width: 2.0,
        ),
      ),
      constraints: BoxConstraints.tight(const Size.fromHeight(45)),
      hintStyle: TextStyle(
        fontFamily: FontFamily.manrope,
        fontSize: 16,
      ),
    )
  ),
  popupMenuTheme: PopupMenuThemeData(
    textStyle: TextStyle(
      fontFamily: FontFamily.manrope,
      fontSize: 16,
    ),
    surfaceTintColor: Colors.white,
    position: PopupMenuPosition.under,
  ),
  bottomSheetTheme: BottomSheetThemeData(
    backgroundColor: Colors.transparent,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(15),
      ),
    ),
    showDragHandle: false,
    elevation: 16,
  ),
);

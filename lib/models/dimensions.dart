import 'package:flutter/material.dart';

// set the common device dimensions here for mobile / tablet / desktop
const mobileWidth = 599;
const tabletWidth = 600;
const desktopWidth = 900;

Size size(BuildContext context) => MediaQuery.of(context).size;
bool isMobile(BuildContext context) =>
    MediaQuery.of(context).size.width < tabletWidth;
bool isTablet(BuildContext context) =>
    MediaQuery.of(context).size.width < desktopWidth &&
    MediaQuery.of(context).size.width > mobileWidth;

bool isDesktop(BuildContext context) =>
    MediaQuery.of(context).size.width >= desktopWidth;

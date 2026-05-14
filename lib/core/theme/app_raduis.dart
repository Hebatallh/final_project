import 'package:flutter/material.dart';

abstract class RadiusTokens {
  BorderRadius get small;
  BorderRadius get medium;
  BorderRadius get large;
  BorderRadius get extraLarge;

  BorderRadius get card;
  BorderRadius get button;
  BorderRadius get input;

  BorderRadius onlyTop({double? radius});
  BorderRadius onlyBottom({double? radius});
  BorderRadius onlyLeft({double? radius});
  BorderRadius onlyRight({double? radius});
}

class AppRadius implements RadiusTokens {

  AppRadius._();


  static final AppRadius instance = AppRadius._();

  static const double _sm = 8.0;
  static const double _md = 16.0;
  static const double _lg = 24.0;
  static const double _xl = 32.0;

  @override
  BorderRadius get small => BorderRadius.circular(_sm);

  @override
  BorderRadius get medium => BorderRadius.circular(_md);

  @override
  BorderRadius get large => BorderRadius.circular(_lg);

  @override
  BorderRadius get extraLarge => BorderRadius.circular(_xl);



  @override
  BorderRadius get card => BorderRadius.circular(_lg);


  @override
  BorderRadius get button => BorderRadius.circular(100);


  @override
  BorderRadius get input => BorderRadius.circular(14);

  @override
  BorderRadius onlyTop({double? radius}) {
    return BorderRadius.vertical(
      top: Radius.circular(radius ?? _md),
    );
  }

  @override
  BorderRadius onlyBottom({double? radius}) {
    return BorderRadius.vertical(
      bottom: Radius.circular(radius ?? _md),
    );
  }

  @override
  BorderRadius onlyLeft({double? radius}) {
    return BorderRadius.horizontal(
      left: Radius.circular(radius ?? _md),
    );
  }

  @override
  BorderRadius onlyRight({double? radius}) {
    return BorderRadius.horizontal(
      right: Radius.circular(radius ?? _md),
    );
  }
}
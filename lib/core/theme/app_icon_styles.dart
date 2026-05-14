abstract class IconTokens {
  double get small;
  double get medium;
  double get large;
  double get active;
  double get inactive;
}

class AppIconStyles implements IconTokens {
  AppIconStyles._();
  static final AppIconStyles instance = AppIconStyles._();

  @override
  double get small => 16;

  @override
  double get medium => 20;

  @override
  double get large => 28;

  @override
  double get active => 26;

  @override
  double get inactive => 22;
}
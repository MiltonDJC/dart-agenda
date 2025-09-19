import 'package:dart_agenda/normalize.dart';

bool isNullOrEmpty(String? toValidate) =>
    (toValidate == null || normalize(toValidate).isEmpty);

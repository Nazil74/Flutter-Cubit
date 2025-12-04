import 'package:freezed_annotation/freezed_annotation.dart';

part 'student.freezed.dart';
part 'student.g.dart';

@freezed
// student.dart
@freezed
abstract class Student with _$Student {
 const factory Student({
 required String id,
required String nama,
required String password,
 String? profileImageUrl, 
 }) = _Student;
// ...

  factory Student.fromJson(Map<String, dynamic> json) => _$StudentFromJson(json);
}
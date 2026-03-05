import 'package:equatable/equatable.dart';

class LampState extends Equatable {
  final bool isOn;
  const LampState({required this.isOn});

  //sadece değişen kısımları değiş demek
  @override
  List<Object> get props => [isOn];
}

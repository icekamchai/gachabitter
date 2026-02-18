import 'package:flutter_riverpod/flutter_riverpod.dart';

class PetStats {
  final int level;
  final int currentExp;
  final int maxExp;
  final double hungerLevel;

  PetStats({
    this.level = 5,
    this.currentExp = 450,
    this.maxExp = 1000,
    this.hungerLevel = 0.3,
  });
}

final dummyPetProvider = Provider<PetStats>((ref) => PetStats());

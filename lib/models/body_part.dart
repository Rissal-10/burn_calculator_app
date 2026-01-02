/// Model untuk bagian tubuh dan persentase luka bakar
class BodyPart {
  final String id;
  final String name;
  final double adultPercentage;
  final double childPercentage;
  bool isSelected;

  BodyPart({
    required this.id,
    required this.name,
    required this.adultPercentage,
    required this.childPercentage,
    this.isSelected = false,
  });

  double getPercentage(bool isAdult) {
    return isAdult ? adultPercentage : childPercentage;
  }
}

/// Data persentase Lund & Browder
class LundBrowderData {
  static List<BodyPart> getBodyParts() {
    return [
      BodyPart(
        id: 'head_neck',
        name: 'Kepala & Leher',
        adultPercentage: 9.0,
        childPercentage: 18.0,
      ),
      BodyPart(
        id: 'right_arm',
        name: 'Lengan Kanan',
        adultPercentage: 9.0,
        childPercentage: 9.0,
      ),
      BodyPart(
        id: 'left_arm',
        name: 'Lengan Kiri',
        adultPercentage: 9.0,
        childPercentage: 9.0,
      ),
      BodyPart(
        id: 'front_torso',
        name: 'Badan Depan',
        adultPercentage: 18.0,
        childPercentage: 18.0,
      ),
      BodyPart(
        id: 'back_torso',
        name: 'Badan Belakang',
        adultPercentage: 18.0,
        childPercentage: 18.0,
      ),
      BodyPart(
        id: 'right_leg',
        name: 'Kaki Kanan',
        adultPercentage: 18.0,
        childPercentage: 14.0,
      ),
      BodyPart(
        id: 'left_leg',
        name: 'Kaki Kiri',
        adultPercentage: 18.0,
        childPercentage: 14.0,
      ),
      BodyPart(
        id: 'genital',
        name: 'Genital',
        adultPercentage: 1.0,
        childPercentage: 1.0,
      ),
    ];
  }
}

class Medication {
  const Medication(this.name, this.dose, this.time);

  final String name;
  final String dose;
  final String time;
}

const lstMedications = [
  Medication(
    'Atorvastatin',
    '20 mg | 1 tablet | Daily',
    '8:00 am, after breakfast',
  ),
  Medication(
    'Metformin',
    '500 mg | 1 tablet | Twice daily',
    '1:00 pm, after lunch',
  ),
  Medication('Vitamin D3', '1000 IU | 1 tablet | Daily', '8:00 am, anytime'),
];

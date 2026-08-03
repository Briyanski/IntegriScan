class Disease {
  final String name;
  final String category;
  final String summary;
  final List<String> causes;
  final List<String> effects;
  final String iconAsset; // emoji fallback used instead of real assets

  const Disease({
    required this.name,
    required this.category,
    required this.summary,
    required this.causes,
    required this.effects,
    required this.iconAsset,
  });
}

const sampleDiseases = <Disease>[
  Disease(
    name: 'Eczema (Atopic Dermatitis)',
    category: 'Inflammatory',
    summary: 'A chronic condition causing itchy, inflamed skin, often starting in childhood.',
    causes: [
      'Genetic predisposition / family history',
      'Overactive immune response',
      'Skin barrier dysfunction',
      'Environmental triggers (dust, pollen, harsh soap)',
    ],
    effects: [
      'Persistent itching and redness',
      'Dry, cracked, or leathery skin patches',
      'Increased risk of skin infections',
      'Sleep disruption from itching',
    ],
    iconAsset: '🩹',
  ),
  Disease(
    name: 'Psoriasis',
    category: 'Autoimmune',
    summary: 'An autoimmune condition that speeds up skin cell turnover, forming scaly patches.',
    causes: [
      'Immune system mistakenly attacking skin cells',
      'Genetic factors',
      'Stress, infections, or skin injury as triggers',
    ],
    effects: [
      'Thick, scaly, silvery patches',
      'Joint pain in some cases (psoriatic arthritis)',
      'Emotional / social impact from visible patches',
    ],
    iconAsset: '🔬',
  ),
  Disease(
    name: 'Acne Vulgaris',
    category: 'Follicular',
    summary: 'A common condition where hair follicles become clogged with oil and dead skin.',
    causes: [
      'Excess oil (sebum) production',
      'Clogged pores from dead skin cells',
      'Bacteria (C. acnes) buildup',
      'Hormonal changes',
    ],
    effects: [
      'Whiteheads, blackheads, and pimples',
      'Possible scarring if untreated',
      'Can affect self-esteem',
    ],
    iconAsset: '🧴',
  ),
  Disease(
    name: 'Melanoma',
    category: 'Skin Cancer',
    summary: 'The most serious type of skin cancer, developing in pigment-producing cells.',
    causes: [
      'UV exposure from sun or tanning beds',
      'Family history of melanoma',
      'Numerous or atypical moles',
      'Fair skin with less natural protection',
    ],
    effects: [
      'New or changing moles/spots',
      'Can spread to other organs if untreated',
      'Early detection greatly improves outcomes',
    ],
    iconAsset: '⚠️',
  ),
  Disease(
    name: 'Tinea (Ringworm)',
    category: 'Fungal',
    summary: 'A contagious fungal infection causing a ring-shaped rash on the skin.',
    causes: [
      'Contact with infected skin or surfaces',
      'Warm, moist environments',
      'Contact with infected animals',
    ],
    effects: [
      'Ring-shaped, red, itchy rash',
      'Can spread to other body areas',
      'Contagious to others if untreated',
    ],
    iconAsset: '🦠',
  ),
];
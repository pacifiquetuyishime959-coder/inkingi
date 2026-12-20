class InkingiCategory {
  final String id;
  final String icon;
  final String labelFr;
  final String labelRn;
  final String safetyTipFr;
  final String safetyTipRn;

  const InkingiCategory({
    required this.id,
    required this.icon,
    required this.labelFr,
    required this.labelRn,
    required this.safetyTipFr,
    required this.safetyTipRn,
  });
}

class InkingiCampaign {
  final String id;
  final String titleFr;
  final String titleRn;
  final String location;
  final String date;
  final String organizer;
  int volunteers;
  bool joined;

  InkingiCampaign({
    required this.id,
    required this.titleFr,
    required this.titleRn,
    required this.location,
    required this.date,
    required this.organizer,
    required this.volunteers,
    this.joined = false,
  });
}

class InkingiLesson {
  final String id;
  final String icon;
  final String titleFr;
  final String titleRn;
  final List<String> pointsFr;
  final List<String> pointsRn;

  const InkingiLesson({
    required this.id,
    required this.icon,
    required this.titleFr,
    required this.titleRn,
    required this.pointsFr,
    required this.pointsRn,
  });
}

const List<InkingiCategory> inkingiCategories = [
  InkingiCategory(
    id: 'flood',
    icon: '🌊',
    labelFr: 'Inondation / forte pluie',
    labelRn: 'Umwuzure / imvura nyinshi',
    safetyTipFr: 'Évitez les passages inondés et rejoignez un lieu sûr si les autorités le recommandent.',
    safetyTipRn: 'Irinde guca mu mazi menshi kandi uje ahantu hatekanye.',
  ),
  InkingiCategory(
    id: 'plastic',
    icon: '♻️',
    labelFr: 'Déchets plastiques',
    labelRn: 'Imyanda y’amaplastiki',
    safetyTipFr: 'Ne manipulez pas de déchets dangereux sans gants ni équipement adapté.',
    safetyTipRn: 'Ntukore ku myanda ishobora gutera ingorane udafise ibikoresho bikwiye.',
  ),
  InkingiCategory(
    id: 'deforestation',
    icon: '🌳',
    labelFr: 'Déforestation',
    labelRn: 'Gucibwa kw’amashamba',
    safetyTipFr: 'Constatez à distance. L’application n’accuse publiquement aucune personne.',
    safetyTipRn: 'Raba uri kure. Iyi app ntiyagiriza abantu imbere y’ishengero.',
  ),
  InkingiCategory(
    id: 'landslide',
    icon: '⛰️',
    labelFr: 'Glissement de terrain / érosion',
    labelRn: 'Igihuhuta / inkukura',
    safetyTipFr: 'Ne vous approchez pas d’une pente instable. Éloignez-vous immédiatement en cas de fissure.',
    safetyTipRn: 'Ntwegere umusozi uriko urasiduka. Ja kure mu gihe ubonye imigaga.',
  ),
  InkingiCategory(
    id: 'fire',
    icon: '🔥',
    labelFr: 'Feu de brousse',
    labelRn: 'Umuriro w’amashamba',
    safetyTipFr: 'Signalez depuis un endroit sûr. Ne tentez jamais de combattre un incendie seul.',
    safetyTipRn: 'Menyesha uri ahantu hatekanye. Ntukagerageze kuzimya umuriro wenyene.',
  ),
  InkingiCategory(
    id: 'other',
    icon: '⚠️',
    labelFr: 'Autre risque environnemental',
    labelRn: 'Ikindi kiza c’ibidukikije',
    safetyTipFr: 'Indiquez la zone approximative et la description des faits observés.',
    safetyTipRn: 'Andika aho biri n’ivyo wabonye.',
  ),
];

final List<InkingiCampaign> initialInkingiCampaigns = [
  InkingiCampaign(
    id: 'C1',
    titleFr: 'Reboisement communautaire de la colline',
    titleRn: 'Gutera ibiti ku musozi',
    location: 'Bujumbura Rural (Démo)',
    date: 'Samedi 08h00',
    organizer: 'Association Verte (Démo)',
    volunteers: 24,
  ),
  InkingiCampaign(
    id: 'C2',
    titleFr: 'Journée Zéro Plastique & curage des caniveaux',
    titleRn: 'Umunsi wo gukura amaplastiki mu mihanda',
    location: 'Bujumbura Mairie (Démo)',
    date: 'Dimanche 09h00',
    organizer: 'Collectif Jeunesse (Démo)',
    volunteers: 31,
  ),
  InkingiCampaign(
    id: 'C3',
    titleFr: 'Aménagement de haies anti-érosives',
    titleRn: 'Gukora imigende irwanya inkukura',
    location: 'Gitega (Démo)',
    date: 'Samedi 07h30',
    organizer: 'Coopérative Rurale (Démo)',
    volunteers: 18,
  ),
];

const List<InkingiLesson> inkingiLessons = [
  InkingiLesson(
    id: 'L1',
    icon: '🌊',
    titleFr: 'Prévenir les inondations',
    titleRn: 'Kwirinda imyuzure',
    pointsFr: [
      'Ne pas jeter de déchets plastiques dans les caniveaux ou les rivières.',
      'Protéger la végétation sur les berges pour freiner le ruissellement.',
      'Surveiller les bulletins officiels et éviter les passages submergés.',
    ],
    pointsRn: [
      'Ntute amaplastiki mu migende y’amazi canke mu nzuzi.',
      'Kingira ivyatsi n’ibiti ku nkengera z’inzuzi.',
      'Kurikirana amakuru y’abajejwe ikirere kandi wirinde amazi menshi.',
    ],
  ),
  InkingiLesson(
    id: 'L2',
    icon: '♻️',
    titleFr: 'Réduire et trier les déchets plastiques',
    titleRn: 'Kugabanya no gutandukanya amaplastiki',
    pointsFr: [
      'Réutiliser les sacs et bouteilles autant que possible.',
      'Séparer les déchets organiques des plastiques pour faciliter le recyclage.',
      'Participer aux journées de nettoyage organisées dans votre quartier.',
    ],
    pointsRn: [
      'Subira ukoreshe amashashi n’amacupa mu gihe bishoboka.',
      'Tandukanya imyanda ibora n’amaplastiki.',
      'Itabe ibikorwa rusangi vyo gusukura quartier.',
    ],
  ),
  InkingiLesson(
    id: 'L3',
    icon: '🌲',
    titleFr: 'Protéger nos forêts et les sols',
    titleRn: 'Gukingira amashamba n’isi',
    pointsFr: [
      'Planter des arbres adaptés et assurer leur suivi (arrosage, entretien).',
      'Éviter les feux de brousse qui détruisent la fertilité du sol.',
      'Signaler rapidement les fissures ou signes d’érosion sur les pentes.',
    ],
    pointsRn: [
      'Tera ibiti kandi ubikurikirane kugira bikure neza.',
      'Irinde guturira amashamba kuko bituma isi icika inyonga.',
      'Menyesha vuba mu gihe ubonye imigaga canke inkukura ku misozi.',
    ],
  ),
];

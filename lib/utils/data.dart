import '../models/filiere.dart';
import '../models/ufr.dart';

class UFRData {
  static List<UFR> getUFRs() {
    return [
      // ========== UFR SEG ==========
      UFR(
        nom: 'UFR SEG',
        nomComplet: 'UFR Sciences Économiques et de Gestion',
        description: 'L\'UFR Sciences Économiques et de Gestion de l\'Université Thomas SANKARA (Ouaga 2) forme des cadres compétents en économie et en gestion pour répondre aux besoins du développement du Burkina Faso.',
        filieres: [
          Filiere(
            nom: 'Sciences Économiques',
            description: 'Formation complète en analyse économique, politiques économiques, développement et gestion des ressources avec plusieurs options de spécialisation.',
            duree: '3 ans (Licence) / 5 ans (Master)',
            objectifs: 'Former des économistes capables d\'analyser les phénomènes économiques, de concevoir et évaluer des politiques économiques, et de contribuer au développement économique et social du Burkina Faso et de l\'Afrique.',
            diplomes: [
              'Licence Sciences Économiques Option : Macroéconomie et Gestion du Développement (MGD)',
              'Licence Sciences Économiques Option : Économie Agricole et Sécurité Alimentaire (EASA)',
              'Licence Sciences Économiques Option : Économie de l\'Environnement et du Développement Durable (EED)',
              'Licence en Sciences de Gestion (LSG)',
              'Master en Économie Appliquée et en Économie Agricole',
              'Master en Macro-économie Appliquée et Finances Internationales (MAFI)',
              'DESS Développement local et gestion des collectivités locales et territoriales',
            ],
            debouches: [
              'Planificateur économique et social',
              'Économiste de développement',
              'Gestionnaire de projets',
              'Administration publique',
              'Administration privé',
              'ONG',
              'Organismes internationaux',
              'Grandes entreprises',
              'Cabinet d\'études',
              'Cadre en Finances internationale',
            ],
            conditions: [
              'BAC Séries C et D toute mention',
              'BAC Séries G2 mention AB au moins ou à défaut 13/20 en Maths au baccalauréat',
              'Étude du dossier scolaire',
              'Pas de test d\'entrée requis',
            ],
          ),
          Filiere(
            nom: 'Gestion',
            description: 'Formation en gestion d\'entreprise, comptabilité, finance, contrôle de gestion et management des organisations.',
            duree: '3 ans (Licence) / 5 ans (Master)',
            objectifs: 'Former des gestionnaires et managers capables de piloter des organisations, gérer les ressources financières et humaines, et contribuer au développement des entreprises et des institutions.',
            diplomes: [
              'Licence en Sciences de Gestion (LSG)',
              'Licence Sciences de Gestion Option : Économie et Gestion des Entreprises et des Organisations (EGEO)',
              'DESS Finance, Comptabilité, Contrôle',
            ],
            debouches: [
              'Administration publique',
              'Administration privé',
              'ONG',
              'Organismes internationaux',
              'Grandes entreprises',
              'Cabinet d\'études',
              'Cabinets comptable',
              'Services de comptabilité des entreprises',
              'Banques',
              'Assurances',
              'Administrations',
              'Petites, Moyennes et Grandes entreprises',
              'Entreprises de prestataires de services comptables',
            ],
            conditions: [
              'BAC Séries C et D toute mention',
              'BAC Séries G2 mention AB au moins ou à défaut 13/20 en Maths au baccalauréat',
              'Étude du dossier scolaire',
              'Pas de test d\'entrée requis',
            ],
          ),
        ],
      ),
      
      // ========== UFR SJP ==========
      UFR(
        nom: 'UFR SJP',
        nomComplet: 'UFR Sciences Juridiques et Politiques',
        description: 'L\'UFR Sciences Juridiques et Politiques (SJP) de l\'Université Thomas SANKARA (Ouaga 2) offre des formations juridiques complètes préparant aux métiers du droit et de la justice.',
        filieres: [
          Filiere(
            nom: 'Droit',
            description: 'Formation juridique complète couvrant le droit privé, le droit public, le droit des affaires et préparant aux carrières juridiques et judiciaires.',
            duree: '3 ans (Licence) / 5 ans (Master)',
            objectifs: 'Former des juristes polyvalents maîtrisant les fondamentaux du droit dans ses diverses branches. Développer les capacités d\'analyse juridique, de rédaction d\'actes, de plaidoirie et de conseil juridique. Préparer les étudiants aux métiers du droit et de la justice.',
            diplomes: [
              'Licence Droit privé et des affaires',
              'Licence Droit public',
              'Master Droit Privé',
              'Master Droit Public',
            ],
            debouches: [
              'Administration Publique ou services juridiques des entreprises',
              'Concours (Police et huissiers)',
              'Formation professionnelle dans les métiers de la justice',
              'Attaché des services administratifs (tout service)',
              'Diplomatie et Relations internationales',
              'Formation complémentaire pour être Magistrat, Avocat, Notaire, Huissier, Commissaires Priseurs',
              'Entreprises d\'Affaires nationales ou internationales / secteurs privés ou publics',
              'ONG etc.',
            ],
            conditions: [
              'BAC Séries A, G2 et D toute mention',
              'Baccalauréat Séries G1 et C mention AB au moins ou à défaut 12/20 en français au baccalauréat',
              'Étude du dossier scolaire',
              'Pas de test d\'entrée requis',
            ],
          ),
        ],
      ),
      
      // ========== UFR ST ==========
      UFR(
        nom: 'UFR ST',
        nomComplet: 'UFR Sciences et Technologies',
        description: 'L\'UFR Sciences et Technologies de l\'Université Thomas SANKARA (Ouaga 2) offre des formations scientifiques et technologiques de pointe dans les domaines des mathématiques, physique, chimie, informatique et sciences de la terre.',
        filieres: [
          Filiere(
            nom: 'MPCI (Mathématiques, Physique, Chimie et Informatique)',
            description: 'Formation pluridisciplinaire combinant les mathématiques, la physique, la chimie et l\'informatique pour une approche intégrée des sciences fondamentales et appliquées.',
            duree: '3 ans (Licence)',
            objectifs: 'Former des cadres polyvalents capables de maîtriser les concepts fondamentaux en mathématiques, physique, chimie et informatique. Développer des compétences transversales pour résoudre des problèmes scientifiques complexes et préparer les étudiants à poursuivre en master ou à intégrer directement le monde professionnel.',
            diplomes: [
              'Licence en MPCI',
              'Possibilité de poursuivre en Master (Physique, Chimie, Mathématiques, Informatique)',
            ],
            debouches: [
              'Enseignant-chercheur en sciences',
              'Ingénieur de recherche et développement',
              'Analyste de données scientifiques',
              'Technicien supérieur en laboratoire',
              'Poursuite d\'études en Master',
              'Consultant en sciences appliquées',
            ],
            conditions: [
              'Baccalauréat série C, D ou équivalent',
              'Moyenne générale minimum de 12/20',
              'Bonnes bases en mathématiques et sciences physiques',
              'Étude du dossier scolaire',
              'Pas de test d\'entrée requis',
            ],
          ),
          Filiere(
            nom: 'LIME-LISE',
            description: 'La filière LIME-LISE(Licence en Ingénierie Mathématique Économie / Ingénierie Statistique Économie ) de l\'Université Thomas Sankara (UTS) au Burkina Faso forme des spécialistes en modélisation mathématique, statistique et économique',
            duree: '3 ans (Licence)',
            objectifs: 'Former des professionnels maîtrisant les outils mathématiques, statistiques et économiques.',
            diplomes: [
              'Licence LIME-LISE',
              'Possibilité de poursuivre en Master Informatique ou Statistiques',
            ],
            debouches: [
              'Développeur d\'applications web et mobiles',
              'Analyste de données / Data Analyst',
              'Statisticien en entreprise',
              'Consultant en système d\'information',
              'Chef de projet informatique',
              'Administrateur de bases de données',
              'Développeur Business Intelligence',
            ],
            conditions: [
              'Baccalauréat série C, D, E',
              'Candidature en ligne sur le site de l\'UTS ou via Campusfaso',
              'TEST D\'ENTRÉE OBLIGATOIRE en  mathématiques',
              'Étude du dossier scolaire',
              'Entretien de motivation (selon le cas)',
            ],
          ),
          Filiere(
            nom: 'Hydrogéologie',
            description: 'Formation spécialisée dans l\'étude des eaux souterraines, la gestion durable des ressources en eau, les techniques de forage, l\'hydrogéologie appliquée et la protection de l\'environnement aquatique.',
            duree: '3 ans (Licence) / 5 ans (Master)',
            objectifs: 'Former des spécialistes capables d\'évaluer, gérer et protéger les ressources en eaux souterraines. Maîtriser les techniques de prospection, d\'exploitation et de préservation des nappes phréatiques dans un contexte de développement durable et de changement climatique.',
            diplomes: [
              'Licence en Hydrogéologie',
              'Master en Hydrogéologie',
            ],
            debouches: [
              'Bureaux d\'études et ingénierietudes',
              'Ingénieur en gestion des ressources en eau',
              'Technicien en forage et exploitation des eaux souterraines',
              'Entreprises de forage et géotechnique',
              'Recherche et Enseignement en hydrogéologie',
              'Cadre dans les ministères de l\'eau et de l\'environnement',
            ],
            conditions: [
              'Baccalauréat série C, D,E,F',
              'TEST D\'ENTRÉE OBLIGATOIRE en sciences de la terre',
              'Étude du dossier scolaire',
            ],
          ),
        ],
      ),
    ];
  }
}
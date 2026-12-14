// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class SFr extends S {
  SFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Zaine';

  @override
  String get signInButtonCheckedIn => 'Check-in effectué aujourd\'hui';

  @override
  String get signInButtonTapToCheckIn => 'Appuyez pour faire votre check-in';

  @override
  String continuousDays(int count) {
    return 'Série de $count jours';
  }

  @override
  String get s003 =>
      'Autorisez les notifications dans les réglages du système pour recevoir vos rappels de check-in';

  @override
  String get s004 => 'Alertes de check-in manqué';

  @override
  String get s005 =>
      'Rappels progressifs en cas de check-ins manqués consécutifs';

  @override
  String get s006 => 'Vous n\'avez pas encore fait votre check-in aujourd\'hui';

  @override
  String get s007 =>
      'Prenez 3 secondes pour ouvrir Zaine et faire votre check-in : votre gardien saura que tout va bien 💙';

  @override
  String get s008 => '2 jours de check-in manqués d\'affilée';

  @override
  String get s009 =>
      'Votre gardien commence peut-être à s\'inquiéter : dites-lui que tout va bien 🏠';

  @override
  String get s011 =>
      'Prenez 3 secondes aujourd\'hui pour ouvrir Zaine et faire votre check-in : offrez-vous l\'esprit tranquille ❤️';

  @override
  String get s012 =>
      'Les rappels système sont activés. Un rappel supplémentaire vous sera envoyé si vous manquez votre check-in du jour';

  @override
  String get s013 => 'Inconnu';

  @override
  String get s014 => 'Se déconnecter';

  @override
  String get s015 =>
      'Après la déconnexion, les données locales seront effacées et vous reviendrez à la page de connexion. La prochaine fois, vous devrez vous reconnecter avec votre numéro de téléphone.\n\nConfirmer la déconnexion ?';

  @override
  String get s016 => 'Annuler';

  @override
  String get s017 => 'Se déconnecter';

  @override
  String get s018 => 'Déconnexion effectuée';

  @override
  String get s019 => 'Choisir un thème';

  @override
  String get s020 => 'Mode clair';

  @override
  String get s021 => 'Frais et lumineux, blanc chaud et doux';

  @override
  String get s022 => 'Mode sombre';

  @override
  String get s023 => 'Reposant pour les yeux, profond et apaisant';

  @override
  String get s024 => 'Mode lumière douce';

  @override
  String get s025 => 'Blanc cassé chaleureux, confortable et doux';

  @override
  String get s026 =>
      'Impossible d\'ouvrir la page de la politique de confidentialité';

  @override
  String get s027 => 'Supprimer le compte';

  @override
  String get s028 =>
      'Cette action supprimera définitivement votre compte et toutes vos données :';

  @override
  String get s029 => '• Profil personnel et profil de santé';

  @override
  String get s030 => '• Historique des check-ins et relations de protection';

  @override
  String get s031 => '• Liste des contacts d\'urgence';

  @override
  String get s032 => '• Historique des abonnements';

  @override
  String get s033 => 'Cette action est irréversible !';

  @override
  String get s034 => 'Confirmer la suppression';

  @override
  String get s035 => 'Confirmation finale';

  @override
  String get s036 =>
      'Saisissez « Supprimer » pour confirmer la suppression du compte :';

  @override
  String get s037 => 'Saisissez « Supprimer »';

  @override
  String get s038 => 'Supprimer';

  @override
  String get s039 => 'Supprimer définitivement';

  @override
  String get s040 => 'Compte supprimé';

  @override
  String get s041 =>
      'Votre compte et toutes vos données ont été définitivement supprimés. L\'application va se fermer ; veuillez la rouvrir.';

  @override
  String get s042 => 'OK';

  @override
  String get s043 => 'Échec de la suppression';

  @override
  String get s045 =>
      'Veiller sur chaque check-in, veiller sur chaque élan du cœur.';

  @override
  String get s046 =>
      '« Zaine » est une application de protection pensée pour les jeunes qui vivent seuls en ville. Faites votre check-in chaque jour pour signaler que tout va bien et, en cas d\'urgence, appelez à l\'aide d\'un simple geste — pour rassurer ceux qui tiennent à vous.';

  @override
  String get s047 => 'Vérifier les mises à jour';

  @override
  String get s048 => 'Fermer';

  @override
  String get s050 => 'Vous avez déjà la dernière version !';

  @override
  String get s051 => 'Merci d\'utiliser Zaine ❤️';

  @override
  String get s052 => 'D\'accord';

  @override
  String get s053 => 'Sombre';

  @override
  String get s054 => 'Lumière douce';

  @override
  String get s055 => 'Clair';

  @override
  String get s056 => 'Réglages';

  @override
  String get s057 => 'Utilisateur Zaine';

  @override
  String get s058 => 'Profil de santé complété';

  @override
  String get s059 => 'Veuillez compléter votre profil de santé';

  @override
  String get s060 =>
      'Complétez votre profil pour débloquer toutes les fonctions d\'aide';

  @override
  String get s061 => 'Compléter';

  @override
  String get s062 => 'Apparence';

  @override
  String get s063 => 'Mode de thème';

  @override
  String get s065 => 'Rappel de check-in';

  @override
  String get s066 => 'Rappel quotidien';

  @override
  String get s067 => 'Vous rappelle de faire votre check-in quotidien';

  @override
  String get s068 => 'Heure du rappel';

  @override
  String get s069 => 'Rappel système';

  @override
  String get s070 =>
      'Si vous manquez votre check-in du jour, le système enverra un rappel supplémentaire';

  @override
  String get s071 => 'Réglages d\'aide';

  @override
  String s072(Object num) {
    return 'Appel d\'urgence au $num';
  }

  @override
  String get s073 => 'Utilisez cette fonction depuis la page d\'aide';

  @override
  String get s074 => 'Abonnement';

  @override
  String get s075 => 'Zaine Smart';

  @override
  String get s076 => 'Débloquez plus de fonctions de protection';

  @override
  String get s077 => 'Abonné';

  @override
  String get s078 => 'Mettre à niveau';

  @override
  String get s079 => 'Compte';

  @override
  String get s080 =>
      'Supprimer définitivement toutes les données, sans retour possible';

  @override
  String get s081 => 'Confidentialité et données';

  @override
  String get s082 => 'Politique de confidentialité';

  @override
  String get s083 => 'Sécurité des données';

  @override
  String get s084 =>
      'Synchronisé dans le cloud : rien n\'est perdu si vous changez d\'appareil';

  @override
  String get s085 => 'Protection des données';

  @override
  String get s086 =>
      'Votre profil de santé, vos contacts d\'urgence et votre historique de check-ins sont chiffrés et synchronisés sur nos serveurs. Reconnectez-vous sur un nouvel appareil et vos données seront restaurées automatiquement.\n\nNotre engagement :\n• Un chiffrement aux standards du secteur protège la transmission et le stockage des données\n• Vos informations ne seront jamais utilisées à des fins commerciales\n• Votre vie privée ne sera jamais communiquée à des tiers\n• Vous pouvez supprimer toutes vos données à tout moment depuis la page du profil de santé ou les réglages';

  @override
  String get s087 => 'Compris';

  @override
  String get s088 => 'Gestion du stockage';

  @override
  String get s089 => 'Vider le cache';

  @override
  String get s090 => 'Effacer les fichiers temporaires et le cache d\'images';

  @override
  String get s091 => 'Réinitialiser toutes les données';

  @override
  String get s092 =>
      'Effacer toutes les données locales (check-ins, profil, contacts)';

  @override
  String get s093 => 'À propos';

  @override
  String get s094 => 'À propos de Zaine';

  @override
  String get s095 => 'Version';

  @override
  String get s096 => 'Mode développeur ✅';

  @override
  String get s098 => 'Rassurez ceux qui tiennent à vous';

  @override
  String get s099 =>
      'Cela effacera le cache d\'images et les fichiers temporaires, sans toucher à votre historique de check-ins ni à votre profil de santé.';

  @override
  String get s100 => 'Effacer';

  @override
  String get s101 => 'Cache vidé ✓';

  @override
  String get s102 => '⚠️ Opération risquée';

  @override
  String get s103 =>
      'Cette action supprimera définitivement toutes les données suivantes :';

  @override
  String get s104 => '• Historique des check-ins et séries de jours';

  @override
  String get s105 => '• Informations du profil de santé';

  @override
  String get s106 => '• État de connexion';

  @override
  String get s107 => '• Préférences de thème';

  @override
  String get s108 =>
      'Remarque : seules les données de cet appareil seront effacées. Votre compte cloud et les données serveur ne seront pas affectés.';

  @override
  String get s109 =>
      'Pour supprimer définitivement votre compte cloud et toutes vos données, utilisez « Supprimer le compte » ci-dessous.';

  @override
  String get s110 => 'Confirmer la réinitialisation';

  @override
  String get s111 =>
      'Toutes les données ont été réinitialisées ✓ L\'application va redémarrer...';

  @override
  String get s113 => '🔒 Confirmation finale';

  @override
  String get s114 =>
      'Saisissez « Réinitialiser » pour confirmer la suppression de toutes les données :';

  @override
  String get s115 => 'Saisissez « Réinitialiser »';

  @override
  String get s116 => 'Réinitialiser';

  @override
  String s125(Object? p1) {
    return 'Rappel de check-in programmé chaque jour à $p1';
  }

  @override
  String s126(Object? p1) {
    return 'Rappel de check-in activé, chaque jour à $p1';
  }

  @override
  String s127(Object? daysSinceLastCheckIn) {
    return 'Rappel : cela fait $daysSinceLastCheckIn jours sans check-in';
  }

  @override
  String s128(Object? e) {
    return 'Échec de la suppression : $e';
  }

  @override
  String s129(Object? p1, Object? p2) {
    return 'Version actuelle v$p1 (Build $p2)';
  }

  @override
  String s130(Object? p1) {
    return 'Actuel : $p1';
  }

  @override
  String s131(Object? p1) {
    return 'Appuyez encore $p1 fois pour activer';
  }

  @override
  String s132(Object? e) {
    return 'Échec de la réinitialisation : $e';
  }

  @override
  String get s133 => '💓 Votre montre vous a détecté, check-in enregistré';

  @override
  String get s134 => '⌚ Check-in réussi depuis l\'Apple Watch';

  @override
  String get s135 => 'Check-in réussi';

  @override
  String s136(Object? streak) {
    return 'Protection sereine · Série de $streak jours';
  }

  @override
  String s137(Object? streak, Object? total) {
    return '🔥 Série de $streak jours · $total jours au total';
  }

  @override
  String get s138 => 'Votre ami(e)';

  @override
  String get s139 => 'Souhaite établir une relation de protection avec vous';

  @override
  String get s140 => 'A confirmé que tout va bien ❤️';

  @override
  String s141(Object? _entryTag, Object? _isLoggedIn, Object? _checkedInToday) {
    return '$_entryTag entrée _isLoggedIn=$_isLoggedIn _checkedInToday=$_checkedInToday';
  }

  @override
  String s142(Object? _isLoggedIn, Object? _checkedInToday) {
    return 'Entrée _isLoggedIn=$_isLoggedIn _checkedInToday=$_checkedInToday';
  }

  @override
  String get s143 => 'Connectez-vous avant de faire votre check-in';

  @override
  String get s144 => 'Pas de user_id';

  @override
  String get s145 => 'Pas de token';

  @override
  String s146(Object? e) {
    return 'Erreur de décodage : $e';
  }

  @override
  String s147(Object? p1, Object? _tokenUid) {
    return 'Avant check-in uid(local)=$p1 tokenUid(reconnu par le backend)=$_tokenUid';
  }

  @override
  String s148(Object? today, Object? uid) {
    return 'Appel do_checkin date=$today uid=$uid';
  }

  @override
  String s149(Object? res) {
    return 'Réponse do_checkin : $res';
  }

  @override
  String s150(Object? res) {
    return 'do_checkin réussi res=$res';
  }

  @override
  String get s151 => '☀️ Check-in synchronisé';

  @override
  String s152(Object? errorMsg) {
    return 'Erreur métier : $errorMsg';
  }

  @override
  String get s153 => '☀️ Check-in effectué aujourd\'hui';

  @override
  String s154(Object? errorMsg) {
    return 'Check-in enregistré, échec de la synchronisation cloud : $errorMsg';
  }

  @override
  String s155(Object? e) {
    return 'Exception : $e';
  }

  @override
  String get s156 =>
      'Check-in enregistré et placé en file d\'attente hors ligne ; synchronisation automatique dès la reconnexion ☁️';

  @override
  String get s157 => 'Veuillez d\'abord compléter vos informations';

  @override
  String get s158 =>
      'Avant d\'utiliser l\'appel d\'urgence, veuillez renseigner votre profil de santé et vos contacts d\'urgence.\n\nAinsi, les secours pourront accéder à vos informations de santé essentielles en cas d\'urgence.';

  @override
  String get s159 => 'Plus tard';

  @override
  String get s160 => 'Passer à Zaine Smart';

  @override
  String get s161 => 'Débloquer toutes les fonctions';

  @override
  String s162(Object? p1, Object? p2) {
    return '$p2/$p1';
  }

  @override
  String s163(Object? monthCheckInCount, Object? daysInMonth) {
    return '$monthCheckInCount/$daysInMonth jours de check-in';
  }

  @override
  String get s164 => 'Aujourd\'hui';

  @override
  String get s165 => 'Ce mois-ci';

  @override
  String get s166 => 'Lun';

  @override
  String get s167 => 'Mar';

  @override
  String get s168 => 'Mer';

  @override
  String get s169 => 'Jeu';

  @override
  String get s170 => 'Ven';

  @override
  String get s171 => 'Sam';

  @override
  String get s172 => 'Dim';

  @override
  String get s173 => 'Moins';

  @override
  String get s174 => '  Plus';

  @override
  String s175(Object? dateStr, Object? p1) {
    return '$dateStr $p1';
  }

  @override
  String get s176 => 'Choisir le mois';

  @override
  String s177(Object? selectedYear) {
    return '$selectedYear';
  }

  @override
  String s178(Object? month) {
    return '$month';
  }

  @override
  String get s179 => 'Homme';

  @override
  String get s180 => 'Type A';

  @override
  String get s181 => 'Type B';

  @override
  String get s182 => 'Type O';

  @override
  String get s183 => 'Type AB';

  @override
  String get s184 => 'Autre';

  @override
  String get s185 =>
      'Échec de l\'enregistrement de la photo de profil, veuillez réessayer';

  @override
  String get s186 => 'Photo de profil synchronisée dans le cloud ✓';

  @override
  String get s187 =>
      'Échec de la synchronisation de la photo de profil, veuillez réessayer plus tard';

  @override
  String s188(Object? e) {
    return 'Échec de l\'enregistrement de la photo de profil : $e';
  }

  @override
  String get s189 => 'Profil de santé enregistré !';

  @override
  String get s190 =>
      'Enregistré localement, échec de la synchronisation cloud. Vérifiez votre connexion';

  @override
  String get s191 => 'Réglages du thème';

  @override
  String get s192 => 'Signaler un problème';

  @override
  String get s193 =>
      'Votre retour est très précieux pour nous et sera traité au plus vite.';

  @override
  String get s194 => 'Décrivez le problème rencontré ou votre suggestion...';

  @override
  String get s195 =>
      'Merci pour votre retour, nous nous en occupons rapidement ! ✓';

  @override
  String get s196 => 'Envoyer le retour';

  @override
  String get s197 => 'Aucun retour pour le moment';

  @override
  String s198(Object? p1) {
    return 'Retours des utilisateurs ($p1)';
  }

  @override
  String get s199 => 'Confirmer l\'effacement';

  @override
  String get s200 =>
      'Voulez-vous vraiment supprimer tous les retours ? Cette action est irréversible.';

  @override
  String get s201 => 'Retours effacés';

  @override
  String get s202 => 'Tout effacer';

  @override
  String get s203 => 'Heure inconnue';

  @override
  String get s204 => 'Relation de protection';

  @override
  String get s205 => 'Saisir le code de gardien';

  @override
  String get s206 =>
      'Saisissez manuellement le code de gardien pour établir une relation de protection avec cette personne';

  @override
  String get s207 => 'Mode développeur';

  @override
  String get s208 => 'Non connecté';

  @override
  String get s209 => 'USER-ID copié dans le presse-papiers';

  @override
  String get s210 => 'Copier';

  @override
  String get s211 => 'Aucun';

  @override
  String get s212 => 'Simulateur de check-in';

  @override
  String get s213 =>
      'Définir le nombre de jours de check-in consécutifs pour tester les badges et les fenêtres de jalons';

  @override
  String get s214 => 'Réinitialiser les relations de protection';

  @override
  String get s215 =>
      'Revenir à l\'état initial de 3 cartes pour tester tout le parcours d\'envoi';

  @override
  String get s216 => 'Réafficher la page d\'introduction';

  @override
  String get s217 =>
      'Afficher à nouveau le guide de démarrage au prochain lancement de l\'application';

  @override
  String get s218 =>
      'Enregistré : le guide s\'affichera au prochain lancement ✓';

  @override
  String get s219 => 'Réinitialiser les tâches de démarrage';

  @override
  String get s220 =>
      'Effacer l\'état d\'achèvement des tâches de démarrage pour revivre le guide en 5 étapes';

  @override
  String get s221 =>
      'Tâches de démarrage réinitialisées : revenez à l\'accueil pour les revivre ✓';

  @override
  String get s222 => 'Changer de niveau d\'abonnement';

  @override
  String get s223 => 'Essai ↔ Smart : tester les différences d\'avantages';

  @override
  String get s224 =>
      'Simuler l\'expiration de l\'abonnement et la rétrogradation';

  @override
  String get s225 =>
      'Smart → Essai : les contacts sont conservés mais verrouillés';

  @override
  String get s226 => 'Voir les retours des utilisateurs';

  @override
  String get s227 => 'Voir tous les retours envoyés';

  @override
  String get s228 => 'Profil de santé';

  @override
  String get s229 => 'Appuyez sur la photo pour la définir';

  @override
  String get s230 => 'Appuyez sur la photo pour la changer';

  @override
  String get s231 => 'Profil complété';

  @override
  String get s232 => 'Veuillez compléter votre profil de santé';

  @override
  String get s233 =>
      'Fonction d\'aide débloquée : protégez-vous dès maintenant';

  @override
  String get s234 => 'L\'appel d\'urgence nécessite vos informations de santé';

  @override
  String get s235 => 'Centre de sécurité';

  @override
  String get s236 =>
      'Confirmation de sécurité programmée · Partage de position · Détection de chute';

  @override
  String get s237 => 'Statistiques';

  @override
  String get s238 =>
      'Calendrier de check-in · Tendances santé · Cycle menstruel';

  @override
  String get s239 => 'Mes réussites';

  @override
  String get s240 => 'Série de check-ins · Bienveillance · Jalons';

  @override
  String get s241 => 'Fiche médicale ✓ Configurée';

  @override
  String get s242 => 'Fiche médicale';

  @override
  String get s243 => 'Natif iOS';

  @override
  String get s244 =>
      'Consultable depuis l\'écran verrouillé · Sans déverrouiller le téléphone';

  @override
  String get s245 => 'Guide de configuration de la fiche médicale';

  @override
  String get s246 => 'Qu\'est-ce qu\'une fiche médicale ?';

  @override
  String get s247 =>
      'La fiche médicale est une fonction intégrée à l\'iPhone : depuis l\'écran verrouillé, n\'importe qui peut consulter vos informations médicales d\'urgence sans déverrouiller le téléphone.';

  @override
  String get s248 => 'Étapes de configuration (4 au total)';

  @override
  String get s249 => 'Ouvrez l\'app « Santé »';

  @override
  String get s250 =>
      'Sur votre iPhone, trouvez et ouvrez l\'app « Santé » (icône cœur vert)';

  @override
  String get s251 => 'Appuyez sur la photo de profil en haut à droite';

  @override
  String get s252 =>
      'Sur la page « Résumé », appuyez sur la photo de profil en haut à droite pour accéder à votre profil';

  @override
  String get s253 => 'Sélectionnez « Fiche médicale »';

  @override
  String get s254 =>
      'Faites défiler vers le bas, trouvez l\'option « Fiche médicale » et appuyez pour y accéder';

  @override
  String get s255 => 'Remplissez et enregistrez';

  @override
  String get s256 =>
      'Renseignez votre nom, groupe sanguin, allergies, contacts d\'urgence, etc., puis appuyez sur « OK »';

  @override
  String get s257 =>
      'Astuce : une fois configurée, appuyez sur « Urgence » → « Fiche médicale » depuis l\'écran verrouillé pour la consulter';

  @override
  String get s258 => 'J\'ai terminé la configuration';

  @override
  String get s259 =>
      'Veuillez ouvrir manuellement l\'app « Santé » sur votre iPhone pour effectuer la configuration';

  @override
  String s260(Object? e) {
    return 'Impossible d\'ouvrir l\'app Santé, veuillez la chercher manuellement : $e';
  }

  @override
  String get s261 => 'Configurer dans l\'app Santé';

  @override
  String get s262 =>
      'Veuillez ouvrir manuellement l\'app « Santé » sur votre iPhone pour modifier';

  @override
  String s263(Object? e) {
    return 'Impossible d\'ouvrir l\'app Santé : $e';
  }

  @override
  String get s264 => 'Modifier dans l\'app Santé';

  @override
  String get s265 => 'Confirmer la configuration';

  @override
  String get s266 =>
      'Avez-vous bien rempli et enregistré votre fiche médicale dans l\'app « Santé » de l\'iPhone ?';

  @override
  String get s267 =>
      'Une fois configurée, vos informations sont consultables depuis l\'écran verrouillé via « Urgence » → « Fiche médicale »';

  @override
  String get s268 => 'Vérifier à nouveau';

  @override
  String get s269 => '✅ Fiche médicale marquée comme configurée !';

  @override
  String get s270 => '✅ Confirmer';

  @override
  String get s271 => 'Couleur du thème';

  @override
  String get s272 => 'Code de gardien';

  @override
  String get s273 => 'Associer un code de gardien';

  @override
  String get s274 => 'Dites-nous';

  @override
  String get s275 => 'Informations de base';

  @override
  String get s276 => 'Obligatoire';

  @override
  String get s277 => 'Nom';

  @override
  String get s278 => 'Veuillez saisir votre nom';

  @override
  String get s279 => 'Veuillez saisir le nom';

  @override
  String get s280 => 'Âge';

  @override
  String get s281 => 'Veuillez saisir l\'âge';

  @override
  String get s282 => 'Veuillez saisir un âge valide';

  @override
  String get s283 => 'Sexe';

  @override
  String get s284 => 'Femme';

  @override
  String get s285 => 'Antécédents allergiques';

  @override
  String get s286 =>
      'Ex. : pénicilline, mangue, fruits de mer (indiquez « Aucun » si non concerné)';

  @override
  String get s287 => 'Veuillez renseigner vos allergies';

  @override
  String get s288 => 'Informations de santé';

  @override
  String get s289 => 'Facultatif';

  @override
  String get s290 => 'Antécédents médicaux';

  @override
  String get s291 => 'Ex. : hypertension, diabète, etc.';

  @override
  String get s292 => 'Médicaments habituels';

  @override
  String get s293 => 'Ex. : antihypertenseurs, insuline, etc.';

  @override
  String get s294 => 'Remarques d\'urgence';

  @override
  String get s295 => 'Informations utiles pour les secours';

  @override
  String get s296 => 'Mettre à jour le profil';

  @override
  String get s297 => 'Enregistrer et activer l\'aide';

  @override
  String get s298 =>
      'Votre profil de santé et vos contacts d\'urgence sont chiffrés et synchronisés dans le cloud : vos données ne seront pas perdues si vous changez d\'appareil. Nous protégeons strictement votre vie privée.';

  @override
  String get s299 => 'Famille';

  @override
  String get s300 => 'Amis';

  @override
  String get s301 => 'Collègues';

  @override
  String get s302 => 'Parents';

  @override
  String get s303 => 'Conjoint(e)';

  @override
  String get s304 => 'Enfants';

  @override
  String get s305 => 'Gardien';

  @override
  String get s306 => 'Personnalisé...';

  @override
  String get s307 => 'Frères et sœurs';

  @override
  String s308(Object? maxContacts) {
    return 'Avec Zaine Smart, vous pouvez ajouter jusqu\'à $maxContacts contacts';
  }

  @override
  String get s309 => 'Limite de contacts atteinte';

  @override
  String s310(Object? maxContacts) {
    return 'La version d\'essai permet d\'ajouter jusqu\'à $maxContacts contacts d\'urgence.';
  }

  @override
  String get s311 => 'Passez à Zaine Smart et profitez de :';

  @override
  String s312(Object? p1) {
    return 'Contacts d\'urgence : 5 → $p1';
  }

  @override
  String s313(Object? p1) {
    return 'Appel d\'urgence rapide : 1 → $p1';
  }

  @override
  String s314(Object? p1) {
    return 'SMS d\'urgence rapide : 1 → $p1';
  }

  @override
  String get s315 => 'Plus tard';

  @override
  String get s316 => 'Passer à Smart maintenant';

  @override
  String s317(Object? contactName) {
    return '$contactName a été ajouté(e) comme gardien';
  }

  @override
  String get s318 => 'Passez à Zaine Smart pour ajouter plus de contacts';

  @override
  String get s319 => 'Passer à Smart';

  @override
  String get s320 => 'Moi';

  @override
  String s321(Object? p1, Object? senderName, Object? p2) {
    return '【Zaine】Bonjour $p1 ! Je suis $senderName, je viens de vous ajouter à mes contacts d\'urgence 🛡️\n\nJ\'utilise l\'app « Zaine » pour veiller sur ma sécurité : je fais mon check-in chaque jour pour dire que tout va bien et, en cas d\'urgence, je peux appeler à l\'aide d\'un seul geste, en vous partageant ma position en temps réel après confirmation.\n\nSi vous téléchargez « Zaine » vous aussi, nous pourrons veiller l\'un sur l\'autre et être plus sereins. ❤️\n\nTouchez le lien pour accepter l\'invitation : $p2';
  }

  @override
  String get s322 => 'Envoyer le SMS d\'invitation';

  @override
  String s323(Object? name) {
    return '$name a été défini(e) comme contact d\'urgence.';
  }

  @override
  String get s324 =>
      'Modifier le contenu du SMS (les surnoms sont facultatifs)';

  @override
  String get s325 => 'Votre surnom';

  @override
  String get s326 => 'Le nom sous lequel vous apparaissez dans le SMS';

  @override
  String get s327 => 'Nom de votre correspondant';

  @override
  String get s328 => 'Comment souhaitez-vous l\'appeler';

  @override
  String get s329 => 'Aperçu du SMS :';

  @override
  String s330(Object? recipientDisplayName, Object? finalSender,
      Object? inviteShortUrl) {
    return '【Zaine】Bonjour $recipientDisplayName ! Je suis $finalSender, je viens de vous ajouter à mes contacts d\'urgence 🛡️\n\nSavoir que vous êtes là me rassure. Je fais mon check-in chaque jour sur « Zaine » et je vous préviendrai en cas d\'urgence.\n\nEnvie de découvrir l\'app de protection que j\'utilise ? Touchez ici :\n$inviteShortUrl';
  }

  @override
  String get s331 => 'Envoyer le SMS';

  @override
  String s332(Object? p1) {
    return 'L\'invitation pour $p1 est prête dans votre app de messagerie';
  }

  @override
  String get s333 =>
      'Impossible d\'ouvrir l\'app de messagerie. Vérifiez les réglages du système';

  @override
  String s334(Object? e) {
    return 'Échec de l\'envoi du SMS : $e';
  }

  @override
  String get s335 => 'Temporaire';

  @override
  String s336(Object? p1) {
    return 'Échec de l\'enregistrement : $p1';
  }

  @override
  String get s337 => 'Voir les journaux';

  @override
  String s338(Object? e) {
    return 'Erreur d\'enregistrement : $e';
  }

  @override
  String get s339 => 'Supprimer le contact';

  @override
  String s340(Object? p1) {
    return 'Voulez-vous vraiment supprimer $p1 ?';
  }

  @override
  String get s341 => '👑 Priorité';

  @override
  String get s342 => 'Sept';

  @override
  String get s343 => 'Huit';

  @override
  String get s344 => 'Neuf';

  @override
  String get s345 => 'Dix';

  @override
  String get s346 => 'Contact d\'urgence';

  @override
  String get s347 => 'Ajouter un contact';

  @override
  String get s348 =>
      'En cas d\'urgence, les appels suivent l\'ordre de priorité. Faites glisser le ☰ à gauche pour réorganiser';

  @override
  String get s349 =>
      'Premier contact = contact d\'urgence principal (priorité absolue)';

  @override
  String get s350 => 'Modifier le contact d\'urgence';

  @override
  String get s351 => 'Ajouter un contact d\'urgence';

  @override
  String get s352 =>
      'L\'ordre de priorité est enregistré automatiquement après modification';

  @override
  String get s353 =>
      'En cas d\'urgence, les appels suivent l\'ordre de priorité';

  @override
  String get s354 => 'Veuillez saisir le nom du contact';

  @override
  String get s355 => 'Numéro de téléphone';

  @override
  String get s356 => 'Veuillez saisir un numéro de téléphone à 11 chiffres';

  @override
  String get s357 => 'Veuillez saisir le numéro de téléphone';

  @override
  String get s358 => 'Veuillez saisir un numéro de téléphone valide';

  @override
  String get s359 => 'Votre lien avec cette personne';

  @override
  String get s360 => 'Veuillez choisir un lien';

  @override
  String get s361 => 'Veuillez saisir un lien personnalisé';

  @override
  String get s362 => 'Par exemple : camarade, voisin, colocataire';

  @override
  String get s363 => 'Enregistrer les modifications';

  @override
  String get s364 => 'Modifier le surnom';

  @override
  String get s365 =>
      'Saisissez le nom affiché dans « Les personnes que je protège »';

  @override
  String get s366 => 'Enregistrer';

  @override
  String get s367 => 'Les personnes que je protège';

  @override
  String get s369 => 'En attente d\'activation';

  @override
  String get s370 => 'Pas de check-in aujourd\'hui';

  @override
  String get s371 => 'Réinviter';

  @override
  String get s372 => 'Pas encore détecté';

  @override
  String get s373 => 'Sans nom';

  @override
  String get s374 => 'Gardien';

  @override
  String get s379 => 'Erreur réseau';

  @override
  String get s380 => 'Échec de la requête';

  @override
  String get s384 => 'Non inscrit';

  @override
  String get s386 => 'Échec de la création de la carte de protection gratuite';

  @override
  String get s387 => 'Erreur réseau, veuillez réessayer plus tard';

  @override
  String get s388 => 'Impossible de générer votre lien d\'invitation personnel';

  @override
  String get s390 =>
      'L\'app de messagerie est ouverte et le lien complet a été copié. Si votre correspondant ne le reçoit pas, faites un appui long pour coller et renvoyer';

  @override
  String get s392 => 'Échec du rappel';

  @override
  String get s394 => 'Mon cercle de gardiens';

  @override
  String get s396 => 'Aucun gardien pour le moment';

  @override
  String get s399 => 'Synchronisation de l\'état du cercle de gardiens…';

  @override
  String get s400 =>
      'Les contacts d\'urgence deviennent automatiquement vos gardiens';

  @override
  String get s401 =>
      'Ajoutez des contacts d\'urgence pour qu\'ils veillent sur vous';

  @override
  String get s402 => 'Messages';

  @override
  String get s403 => 'Émoji';

  @override
  String get s404 => 'Réussites';

  @override
  String get s405 => '💌 Envoyer une carte de protection';

  @override
  String get s406 =>
      'Invitez ceux qui comptent pour vous afin qu\'ils soient protégés eux aussi';

  @override
  String get s408 => 'Protection continue';

  @override
  String get s409 => 'Effectué';

  @override
  String get s410 => 'Pas de check-in';

  @override
  String get s411 => 'Statut du jour';

  @override
  String get s413 => 'Total des check-ins';

  @override
  String get s414 => 'Pas encore de gardien';

  @override
  String get s415 =>
      'Ajoutez des contacts d\'urgence\npour qu\'ils deviennent vos gardiens';

  @override
  String get s416 => 'Ajouter un gardien';

  @override
  String get s417 => 'Fonctions courantes';

  @override
  String get s418 => 'Gestion des contacts d\'urgence';

  @override
  String get s419 =>
      'Ajoutez, modifiez et réorganisez vos gardiens (10 maximum)';

  @override
  String get s420 =>
      'Consultez et modifiez les cartes de protection que vous avez envoyées';

  @override
  String get s422 => 'Confirmation de sécurité';

  @override
  String get s423 => 'Faites savoir à vos gardiens que tout va bien';

  @override
  String get s424 => 'Qu\'est-ce qu\'un cercle de gardiens';

  @override
  String get s425 => 'Découvrez le fonctionnement du cercle de gardiens';

  @override
  String get s426 => 'Vous · Check-in du jour';

  @override
  String get s427 => 'Vous avez fait votre check-in du jour, tout va bien';

  @override
  String get s429 => 'Votre gardien a signalé que tout allait bien';

  @override
  String get s430 => 'À l\'instant';

  @override
  String get s432 => 'Activité du cercle';

  @override
  String get s433 => 'Le cercle est bien calme aujourd\'hui';

  @override
  String get s434 =>
      'Faites votre check-in ou signalez que tout va bien pour que votre cercle de gardiens vous voie';

  @override
  String get s435 => 'Activer la surveillance des signes vitaux';

  @override
  String get s436 =>
      'Synchronisez la fréquence cardiaque, la saturation en oxygène et le sommeil de l\'Apple Watch';

  @override
  String get s438 => 'Protection prête · Collecte des données';

  @override
  String get s439 =>
      'Surveillance des signes vitaux activée, synchronisation des données Apple Watch en cours';

  @override
  String get s440 => 'Fréq. cardiaque';

  @override
  String get s441 => 'SpO₂';

  @override
  String get s442 => 'Sommeil';

  @override
  String get s443 => 'Appuyez pour voir tous les signes vitaux';

  @override
  String get s444 =>
      'Protection automatique active · Appuyez pour voir tous les signes vitaux';

  @override
  String get s445 =>
      'Protection automatique désactivée · Appuyez pour voir tous les signes vitaux';

  @override
  String get s446 => 'Synchronisé à l\'instant';

  @override
  String get s449 => 'Sous votre protection';

  @override
  String get s450 =>
      'Vous veillez sur eux · Envoyez une confirmation de sécurité et voyez leur réponse';

  @override
  String get s1213 => 'Les personnes qui veillent sur moi';

  @override
  String get s1214 =>
      'Ils veillent sur vous · Voyez s\'ils sont en sécurité et en ligne';

  @override
  String get s451 => 'Personne sous votre protection pour le moment';

  @override
  String get s452 =>
      'Transmettez votre code de gardien à la personne : il lui suffira de le saisir dans l\'app pour établir la relation de protection';

  @override
  String get s454 => 'Protection mutuelle';

  @override
  String get s455 => 'Appeler';

  @override
  String get s456 => 'Tout va bien';

  @override
  String get s457 => 'Rappel';

  @override
  String get s458 => 'Inviter';

  @override
  String get s459 => 'Demander une confirmation de sécurité';

  @override
  String get s460 => 'Lui rappeler de télécharger';

  @override
  String get s461 => 'Inviter à s\'inscrire';

  @override
  String get s462 => 'Ce gardien n\'a pas renseigné de numéro de téléphone';

  @override
  String get s465 => 'Appeler';

  @override
  String get s466 =>
      'Impossible d\'ouvrir le clavier d\'appel, veuillez appeler manuellement';

  @override
  String get s470 => 'Envoyer la demande';

  @override
  String get s471 =>
      'Ce gardien n\'a pas associé de numéro de téléphone : impossible d\'envoyer une confirmation de sécurité';

  @override
  String get s473 =>
      'Échec de la requête réseau. Vérifiez votre connexion et réessayez';

  @override
  String get s476 => 'Mettre fin à la protection';

  @override
  String get s479 => 'Mettre fin à la protection';

  @override
  String get s480 => 'Aucun enregistrement trouvé pour ce contact';

  @override
  String get s482 => 'Échec de la rupture';

  @override
  String get s484 =>
      'Votre cercle de gardiens est votre réseau de sécurité personnel.';

  @override
  String get s485 =>
      '🛡️ Ajoutez des proches et des amis de confiance comme gardiens';

  @override
  String get s486 =>
      '🔔 Vos gardiens voient votre statut de check-in quotidien';

  @override
  String get s487 =>
      '🆘 Vos gardiens sont prévenus immédiatement lorsqu\'une alerte SOS est déclenchée';

  @override
  String get s488 => '❤️ Rassurez ceux qui tiennent à vous';

  @override
  String get s489 => 'J\'ai compris';

  @override
  String get s490 =>
      'Envoyez un message de sécurité à vos gardiens pour leur faire savoir que tout va bien.\n\n« Je vais bien, ne vous inquiétez pas ❤️ »';

  @override
  String get s491 => 'Envoyer la confirmation';

  @override
  String get s492 =>
      'Aucun gardien pour le moment. Veuillez d\'abord ajouter un contact d\'urgence';

  @override
  String get s493 =>
      'Les informations du gardien sont incorrectes. Veuillez ajouter à nouveau le contact';

  @override
  String get s495 => 'Vous · Signalement de sécurité';

  @override
  String get s498 =>
      'Impossible d\'ouvrir la messagerie, veuillez envoyer le message de sécurité manuellement';

  @override
  String s540(Object? p1) {
    return '$p1';
  }

  @override
  String s541(Object? ph, Object? ci, Object? av, Object? p1, Object? p2) {
    return '$ph:check-in=$ci,avatar=$av,lastSignin=$p1,isActive=$p2; ';
  }

  @override
  String s542(Object? p1, Object? sb) {
    return 'batchLookup RAW_RESULTS_KEYS=$p1 | gardiens : $sb';
  }

  @override
  String s543(Object? e) {
    return 'Exception dump : $e';
  }

  @override
  String s544(Object? e) {
    return 'Exception batchLookup (solution de repli) : $e';
  }

  @override
  String s545(Object? ts) {
    return 'Non connecté (appuyez pour activer la surveillance des signes vitaux · $ts)';
  }

  @override
  String s546(Object? hr, Object? bo, Object? ts) {
    return 'Connecté (FC $hr/SpO₂ $bo · $ts)';
  }

  @override
  String s547(Object? ts) {
    return 'Connecté · Synchronisation des données ($ts)';
  }

  @override
  String s548(Object? p1) {
    return 'Check-in effectué aujourd\'hui $p1';
  }

  @override
  String s549(Object? safeName, Object? landingUrl) {
    return '【Zaine】$safeName vous invite à veiller ensemble 🛡️ J\'utilise l\'app « Zaine » pour dire que tout va bien chaque jour, et je me sens en sécurité même seul(e).\nTouchez le lien : inscrivez-vous et nous pourrons veiller l\'un sur l\'autre :\n$landingUrl';
  }

  @override
  String s550(Object? name) {
    return 'Rappel envoyé à $name de télécharger l\'app et de faire son check-in ✅';
  }

  @override
  String s551(Object? e) {
    return 'Échec de l\'envoi du rappel : $e';
  }

  @override
  String s552(Object? p1) {
    return '$p1 gardien(s)';
  }

  @override
  String s553(Object? p1) {
    return 'Protégés : $p1';
  }

  @override
  String s554(Object? p1) {
    return 'Mutuelle : $p1';
  }

  @override
  String s555(Object? p1) {
    return '$p1 jours';
  }

  @override
  String s556(Object? p1) {
    return '$p1 jours';
  }

  @override
  String s557(Object? p1) {
    return 'Gérer les $p1 personnes sous votre protection';
  }

  @override
  String s558(Object? name) {
    return '$name a fait son check-in aujourd\'hui';
  }

  @override
  String s559(Object? p1) {
    return 'Il y a $p1 minutes';
  }

  @override
  String s560(Object? _healthAuthDiag) {
    return 'Diagnostic : $_healthAuthDiag';
  }

  @override
  String s561(Object? diffMin) {
    return 'Synchronisé il y a $diffMin minutes';
  }

  @override
  String s562(Object? diffH) {
    return 'Synchronisé il y a $diffH heures';
  }

  @override
  String s563(Object? boundAt) {
    return '· Associé le $boundAt';
  }

  @override
  String s564(Object? name) {
    return 'Appeler $name';
  }

  @override
  String s565(Object? p1) {
    return 'Appel imminent : $p1\n\nLe clavier d\'appel s\'ouvrira après confirmation.';
  }

  @override
  String s566(Object? e) {
    return 'Échec de l\'appel : $e';
  }

  @override
  String s567(Object? name) {
    return 'Envoyer une demande de confirmation de sécurité à $name';
  }

  @override
  String s568(Object? name) {
    return 'Une demande de confirmation de sécurité sera envoyée à $name.\nUne fois l\'app Zaine ouverte, votre correspondant pourra appuyer sur « Tout va bien » pour confirmer.\n\nContinuer ?';
  }

  @override
  String s569(Object? name) {
    return '$name n\'est pas encore inscrit sur « Zaine » : impossible d\'envoyer une confirmation de sécurité';
  }

  @override
  String s570(Object? name) {
    return 'Demande de confirmation de sécurité envoyée à $name';
  }

  @override
  String s571(Object? p1) {
    return 'Échec de l\'envoi : $p1';
  }

  @override
  String s572(Object? name, Object? phone) {
    return 'Voulez-vous vraiment mettre fin à la protection avec $name ($phone) ?\n\nAprès la rupture, cette personne ne recevra plus vos alertes SOS et vous ne verrez plus son statut de check-in.';
  }

  @override
  String s573(Object? name, Object? phone) {
    return 'Voulez-vous vraiment retirer $name ($phone) de votre cercle de gardiens ?';
  }

  @override
  String s574(Object? p1) {
    return 'Protection avec $p1 terminée';
  }

  @override
  String s575(Object? e) {
    return 'Échec de l\'opération : $e';
  }

  @override
  String s576(Object? senderName) {
    return '【Zaine】$senderName va bien, soyez rassuré(e) ❤️';
  }

  @override
  String s577(Object? p1) {
    return 'Message de sécurité envoyé à $p1 gardiens';
  }

  @override
  String s578(Object? p1) {
    return 'SMS préparé pour $p1 gardiens. Veuillez l\'envoyer depuis votre messagerie';
  }

  @override
  String s579(Object? e) {
    return 'Fonction SMS indisponible : $e';
  }

  @override
  String get s580 => 'Réglages du cycle';

  @override
  String get s581 => 'Durée du cycle menstruel';

  @override
  String get s582 => 'Durée des règles';

  @override
  String get s583 => 'Réglages des rappels';

  @override
  String get s584 => 'Enregistrer les réglages';

  @override
  String s585(Object? p1) {
    return '$p1 jours';
  }

  @override
  String get s586 =>
      'Durée moyenne du cycle menstruel (du premier jour de ces règles au premier jour des suivantes)';

  @override
  String s587(Object? p1) {
    return '$p1 jours';
  }

  @override
  String get s588 => 'Durée moyenne des règles';

  @override
  String get s589 => 'Activer le rappel des règles';

  @override
  String get s590 => 'Vous prévient avant le début de vos règles';

  @override
  String s591(Object? p1) {
    return 'Rappel $p1 jours à l\'avance';
  }

  @override
  String s592(Object? p1) {
    return '$p1 jours';
  }

  @override
  String get s593 => 'Activer le rappel d\'ovulation';

  @override
  String get s594 => 'Vous prévient à l\'approche de l\'ovulation';

  @override
  String get s595 => 'Réglages enregistrés';

  @override
  String get s596 => 'Échec de l\'enregistrement, veuillez réessayer';

  @override
  String s597(Object? e) {
    return 'Échec de l\'analyse : $e';
  }

  @override
  String get s598 => 'Analyse de santé par IA';

  @override
  String get s599 => 'Aucune donnée d\'analyse pour le moment';

  @override
  String get s600 => 'Lancer l\'analyse';

  @override
  String get s601 => '📝 À faire aujourd\'hui';

  @override
  String get s602 => '⚠️ À surveiller';

  @override
  String get s603 => '💡 Aperçus santé';

  @override
  String get s604 => '🎯 Conseils personnalisés';

  @override
  String s605(Object? p1) {
    return 'Heure d\'analyse : $p1';
  }

  @override
  String get s606 => 'Excellent';

  @override
  String get s607 => 'Bon';

  @override
  String get s608 => 'À améliorer';

  @override
  String get s609 => 'Score de santé';

  @override
  String get s610 => 'D\'après l\'analyse de vos données de santé';

  @override
  String s611(Object? p1) {
    return 'Actuel : $p1';
  }

  @override
  String s612(Object? p1) {
    return 'Conseillé : $p1';
  }

  @override
  String get s613 => 'Urgent';

  @override
  String get s614 => 'Important';

  @override
  String get s615 => 'Conseillé';

  @override
  String get s616 => 'Astuce';

  @override
  String get s617 => 'Grave';

  @override
  String get s618 => 'Modéré';

  @override
  String get s619 => 'Léger';

  @override
  String s620(Object? p1) {
    return 'Il y a $p1 minutes';
  }

  @override
  String s621(Object? p1) {
    return 'Il y a $p1 heures';
  }

  @override
  String get s622 => 'Historique des chutes';

  @override
  String get s623 => 'À propos de la fonction';

  @override
  String get s624 => 'Détection de précision activée';

  @override
  String get s625 => 'Appairé · Actif';

  @override
  String get s626 => 'Non appairé';

  @override
  String get s627 => 'Téléphone';

  @override
  String get s628 => 'Détection auxiliaire prête';

  @override
  String s629(Object? p1) {
    return '$p1 enregistrements';
  }

  @override
  String get s630 => 'Aucune chute enregistrée';

  @override
  String get s631 =>
      'Le système assure une surveillance continue.\nL\'Apple Watch offre une détection de chute précise,\net le téléphone une détection de mouvement auxiliaire.';

  @override
  String get s632 => 'Position';

  @override
  String get s633 => 'Niveau de confiance';

  @override
  String get s634 => 'Confirmé à';

  @override
  String get s635 => 'Confirmé comme fausse alerte';

  @override
  String get s636 => 'Gardiens prévenus';

  @override
  String get s637 => 'Non prévenu';

  @override
  String get s638 => 'À propos de la détection de chute';

  @override
  String get s639 => 'Détection précise par Apple Watch';

  @override
  String get s640 =>
      'L\'accéléromètre haute précision de la Watch permet d\'identifier précisément les chutes.\nNécessite une Apple Watch Series 4 ou ultérieure.';

  @override
  String get s641 => 'Détection auxiliaire par téléphone';

  @override
  String get s642 =>
      'Utilise l\'accéléromètre de l\'iPhone pour une détection simplifiée des chutes.\nMoins précise que la Watch, mais offre une protection de base en solution de secours.';

  @override
  String get s643 => 'Prévenir le gardien';

  @override
  String get s644 =>
      'Si une chute est détectée et que vous ne répondez pas sous 60 secondes, vous pouvez confirmer pour prévenir les gardiens que vous avez désignés.';

  @override
  String get s645 => 'Avertissement';

  @override
  String get s646 =>
      'Cette fonction n\'est qu\'une aide à la sécurité et ne remplace en aucun cas un diagnostic médical ou un service de secours professionnel.';

  @override
  String get s647 =>
      'L\'autorisation de localisation est nécessaire pour définir une zone';

  @override
  String get s648 => 'Supprimer la zone sécurisée';

  @override
  String s649(Object? p1) {
    return 'Voulez-vous vraiment supprimer la zone sécurisée « $p1 » ?';
  }

  @override
  String get s650 => 'Effacer toutes les zones sécurisées';

  @override
  String get s651 =>
      'Voulez-vous vraiment supprimer toutes les zones sécurisées ? Cette action est irréversible.';

  @override
  String get s652 => 'Tout effacer';

  @override
  String get s653 => 'Zone sécurisée';

  @override
  String get s654 => 'Tout effacer';

  @override
  String get s655 => 'Ajouter une zone';

  @override
  String get s656 => 'Aucune zone sécurisée pour le moment';

  @override
  String get s657 =>
      'Définissez votre domicile ou vos lieux habituels comme zones sécurisées\nVos proches peuvent consulter votre parcours du jour après votre départ';

  @override
  String get s658 => 'Ajouter votre première zone';

  @override
  String s659(Object? p1, Object? p2) {
    return '$p1 · Rayon de $p2 m';
  }

  @override
  String get s660 => 'Activée';

  @override
  String get s661 => 'Désactivée';

  @override
  String get s662 => 'Ajouter une zone sécurisée';

  @override
  String get s663 => 'Nom de la zone';

  @override
  String get s664 => 'Ex. : Domicile, Bureau, Salle de sport';

  @override
  String get s665 => 'Type';

  @override
  String get s666 => 'Domicile';

  @override
  String get s667 => 'Bureau';

  @override
  String get s668 => 'Rayon (m)';

  @override
  String get s669 => 'Ex. : 200';

  @override
  String get s670 => 'm';

  @override
  String get s671 => 'Définir les coordonnées manuellement (facultatif)';

  @override
  String get s672 => 'Latitude';

  @override
  String get s673 => 'Longitude';

  @override
  String get s674 => 'Laissez vide pour utiliser la position actuelle';

  @override
  String get s675 => 'Veuillez saisir un nom de zone';

  @override
  String get s676 => 'Ajouter';

  @override
  String get s677 =>
      'Je vous souhaite d\'être heureux(se) et en sécurité chaque jour 💙';

  @override
  String get s678 => 'Peu importe la distance, je tiens à vous 🌟';

  @override
  String get s679 => 'Prenez soin de vous, écrivez-moi si besoin 🤗';

  @override
  String get s680 => 'Vous êtes la personne qui compte le plus pour moi 💕';

  @override
  String get s681 =>
      'La sécurité est la plus belle des nouvelles : signalez-vous chaque jour 🏠';

  @override
  String get s682 => 'À tout moment, vous n\'êtes pas seul(e) ✨';

  @override
  String s683(Object? p1) {
    return 'card/list success=false : $p1';
  }

  @override
  String s684(Object? e) {
    return 'Exception card/list : $e';
  }

  @override
  String s685(Object? p1) {
    return 'invite/stats success=false : $p1';
  }

  @override
  String s686(Object? e) {
    return 'Exception invite/stats : $e';
  }

  @override
  String get s687 => 'card/list et invite/stats renvoient tous deux 0';

  @override
  String get s688 => 'Connectez-vous avant d\'envoyer une carte de protection';

  @override
  String get s689 => 'Modifier le surnom';

  @override
  String get s690 => 'Surnom du destinataire (obligatoire)';

  @override
  String get s691 => 'Par exemple : Xiao Zhao';

  @override
  String get s692 =>
      'Pour que la personne voie d\'un coup d\'œil qu\'il s\'agit d\'un cadeau de votre part 💌';

  @override
  String get s693 => 'Veuillez saisir le surnom du destinataire';

  @override
  String get s694 => 'Générer la carte de protection';

  @override
  String get s695 =>
      'Échec de la connexion réseau, ajouté à la file de nouvelles tentatives\nUne nouvelle tentative sera effectuée automatiquement dès le retour du réseau';

  @override
  String get s696 =>
      'Votre session a expiré, veuillez vous déconnecter puis vous reconnecter';

  @override
  String get s697 =>
      'Aucune carte de protection disponible (peut-être expirée)\nAttendez que la personne invitée s\'inscrive pour obtenir de nouvelles cartes';

  @override
  String get s698 =>
      'Échec de l\'envoi de la carte, ajouté à la file de nouvelles tentatives\nAppuyez sur « Réessayer » pour renvoyer';

  @override
  String get s699 => 'Réessayer';

  @override
  String get s700 => 'Échec de la génération de la carte, veuillez réessayer';

  @override
  String get s701 => 'Carte de protection · Zaine';

  @override
  String s702(Object? e) {
    return 'Carte de protection générée, mais échec du partage : $e';
  }

  @override
  String get s703 => 'Carte de protection envoyée 💌';

  @override
  String get s704 => 'Échec du partage, veuillez réessayer';

  @override
  String get s705 => 'Enregistré dans la galerie 📷';

  @override
  String get s706 => 'Échec de l\'enregistrement';

  @override
  String get s707 =>
      'Impossible de synchroniser le quota de cartes de protection. Vérifiez votre connexion et réessayez';

  @override
  String s708(Object? _syncError) {
    return 'Diagnostic : $_syncError';
  }

  @override
  String get s709 =>
      'card/list et invite/stats renvoient tous deux 0 ou échouent';

  @override
  String s710(Object? _availableCards) {
    return 'Synchronisation réussie, $_availableCards cartes de protection restantes';
  }

  @override
  String get s711 =>
      'Échec de la synchronisation, veuillez réessayer plus tard';

  @override
  String get s712 =>
      'Certaines cartes de protection n\'ont pas pu être envoyées, nouvelle tentative possible';

  @override
  String get s713 =>
      'Vous n\'êtes pas connecté(e) : l\'envoi de cartes de protection nécessite un compte';

  @override
  String get s714 => 'Se connecter';

  @override
  String get s715 => 'Envoyer une carte de protection';

  @override
  String get s716 => 'Les cartes de protection arrivent bientôt';

  @override
  String get s717 =>
      'Envoyez une carte de protection à une personne qui compte pour vous\nPour qu\'elle ressente votre affection par-delà la distance';

  @override
  String get s718 => 'Cartes de protection raffinées';

  @override
  String get s719 => 'Plusieurs modèles de cartes aux designs chaleureux';

  @override
  String get s720 => 'Rituel en 3D';

  @override
  String get s721 =>
      'Une expérience immersive d\'ouverture d\'enveloppe animée';

  @override
  String get s722 => 'Partage émotionnel';

  @override
  String get s723 => 'Nouez de vrais liens grâce aux cartes de protection';

  @override
  String get s724 => 'Bientôt disponible sur Android';

  @override
  String get s725 =>
      'La version Android est en plein développement\nNous voulons vous offrir la plus belle expérience de protection qui soit';

  @override
  String s726(Object? _availableCards) {
    return 'Cartes de protection restantes : $_availableCards';
  }

  @override
  String get s727 => 'En attente de l\'inscription du destinataire...';

  @override
  String get s728 =>
      'Carte de protection expirée — faites un check-in pour en débloquer une nouvelle';

  @override
  String get s729 =>
      'Cartes de protection épuisées — invitez des amis à s\'inscrire pour en débloquer';

  @override
  String get s730 => 'Cartes de protection épuisées';

  @override
  String s731(Object? _availableCards) {
    return '$_availableCards cartes';
  }

  @override
  String get s732 => 'Inscription sous 24 h';

  @override
  String s733(Object? remainingDays) {
    return 'Encore $remainingDays jours de check-in';
  }

  @override
  String get s734 => 'Déblocable';

  @override
  String get s735 => 'Chargement';

  @override
  String get s736 => 'À débloquer';

  @override
  String s737(Object? _availableCards) {
    return '$_availableCards disponibles';
  }

  @override
  String s738(Object? _initialRemainingDays) {
    return 'Validité restante de la carte initiale : $_initialRemainingDays jours';
  }

  @override
  String get s739 =>
      'Sans inscription sous 24 heures, la carte sera automatiquement renvoyée';

  @override
  String s740(Object? totalDays, Object? targetDays) {
    return '$totalDays jours de check-in au total — encore $targetDays jours pour débloquer 1 carte de protection';
  }

  @override
  String get s741 => '📖 Règles de déblocage par check-in';

  @override
  String get s742 => '• Check-ins cumulés (pas consécutifs !)';

  @override
  String get s743 =>
      '• Un check-in manqué ne réinitialise pas vos jours cumulés';

  @override
  String get s744 => '• Palier de déblocage : 3/7/14/30 jours';

  @override
  String get s745 =>
      '💡 Faites vos check-ins sereinement, un jour manqué n\'est pas grave !';

  @override
  String s746(Object? _totalRegistered) {
    return 'Vous protégez $_totalRegistered personnes — continuez d\'inviter pour obtenir plus de cartes';
  }

  @override
  String s747(Object? p1) {
    return '$p1 cartes envoyées';
  }

  @override
  String get s748 => 'Réduire';

  @override
  String get s749 => 'Développer';

  @override
  String s750(Object? p1) {
    return 'Ils ne sont pas encore arrivés ($p1)';
  }

  @override
  String get s751 => 'Expirée';

  @override
  String s752(Object? h, Object? m) {
    return 'Il reste $h h $m min';
  }

  @override
  String s753(Object? m, Object? s) {
    return 'Il reste $m min $s s';
  }

  @override
  String get s754 => 'La carte a été renvoyée automatiquement';

  @override
  String get s755 => 'Expire bientôt';

  @override
  String get s756 => 'Code de gardien copié';

  @override
  String get s757 => 'Lui rappeler';

  @override
  String get s758 =>
      'Appuyez sur « Lui rappeler » pour choisir un message d\'affection, puis copiez-le et collez-le dans WeChat pour l\'envoyer';

  @override
  String s759(Object? shareUrl) {
    return 'Je t\'ai envoyé une carte de protection, tu ne l\'as pas reçue ?\n👇 Touche le lien pour accepter ma protection\n$shareUrl';
  }

  @override
  String s760(Object? shareUrl) {
    return 'La carte de protection que je t\'ai envoyée expire bientôt ~\nTouche le lien pour me faire savoir que tout va bien 💛\n$shareUrl';
  }

  @override
  String s761(Object? shareUrl) {
    return 'Ta carte de protection va expirer, où es-tu ? 😂\nTouche vite le lien pour que je continue à veiller sur toi !\n$shareUrl';
  }

  @override
  String s762(Object? shareUrl) {
    return 'Je t\'ai envoyé une carte de protection 👇\nTouche le lien pour la récupérer\n$shareUrl';
  }

  @override
  String get s763 => 'Envoyez votre affection';

  @override
  String get s764 => 'Un autre message';

  @override
  String get s765 => 'Copier et ouvrir WeChat';

  @override
  String s766(Object? succeeded, Object? retried, Object? p1) {
    return 'Nouvelles tentatives terminées : $succeeded/$retried réussies$p1';
  }

  @override
  String get s767 =>
      'Échec de la nouvelle tentative, veuillez réessayer plus tard';

  @override
  String s768(Object? e) {
    return 'Erreur lors de la nouvelle tentative : $e';
  }

  @override
  String s769(Object? _invitedCount) {
    return '$_invitedCount personnes invitées à rejoindre';
  }

  @override
  String s770(Object? _invitedCount) {
    return '$_invitedCount cartes reçues';
  }

  @override
  String get s771 => 'Surnom du destinataire (facultatif), par ex. « Maman »';

  @override
  String get s772 => 'Choisir un message';

  @override
  String get s773 => 'Message personnalisé';

  @override
  String get s774 => 'Écrivez ce que vous voulez dire...';

  @override
  String get s775 => 'Enregistrer dans la galerie';

  @override
  String get s776 => 'Surveillance des signes vitaux';

  @override
  String get s777 => 'Indicateurs de protection';

  @override
  String get s778 =>
      'Enregistrez vos signes vitaux du jour et partagez-les quand vous le souhaitez';

  @override
  String get s779 =>
      'En cas d\'anomalie, vous êtes invité(e) à signaler à votre cercle de gardiens que tout va bien';

  @override
  String get s780 =>
      'Veuillez autoriser l\'accès aux données de santé sur iPhone';

  @override
  String get s781 =>
      'iOS : « Réglages → Santé → Sources de données et accès → Zaine → Tout activer ». Une fois l\'autorisation accordée, les données de cette page se synchroniseront immédiatement.';

  @override
  String get s782 => 'Revérifier';

  @override
  String get s783 => 'Lecture en cours…';

  @override
  String get s784 => 'Synchronisation…';

  @override
  String get s785 =>
      'Synchroniser et signaler que tout va bien à votre cercle de gardiens';

  @override
  String s786(Object? _lastUpdated) {
    return 'Données synchronisées à $_lastUpdated';
  }

  @override
  String get s787 => 'Données de santé pas encore synchronisées';

  @override
  String get s788 =>
      'Synchronisation réussie, votre cercle de gardiens est rassuré ❤️';

  @override
  String get s789 =>
      'Prévenir automatiquement le cercle de gardiens en cas d\'anomalie';

  @override
  String get s790 =>
      'En cas d\'anomalie détectée, comme une longue période d\'inactivité, une alerte est envoyée automatiquement en votre nom';

  @override
  String get s791 =>
      'Désactivé : les anomalies ne vous alertent que vous, dans l\'app';

  @override
  String get s792 =>
      'Activé : votre cercle de gardiens est prévenu automatiquement en cas d\'anomalie';

  @override
  String get s793 =>
      'Désactivé : les anomalies ne sont signalées que dans l\'app';

  @override
  String get s794 => 'Saturation en oxygène du sang';

  @override
  String get s795 => 'Stabilité de la marche';

  @override
  String get s796 => 'Tension artérielle';

  @override
  String get s797 => 'Unité : mmHg';

  @override
  String get s798 => 'Activité du jour';

  @override
  String s799(Object? steps) {
    return '$steps pas';
  }

  @override
  String s800(Object? exercise, Object? stand) {
    return 'Exercice $exercise min · Debout $stand h';
  }

  @override
  String get s801 => 'Nécessite une Apple Watch';

  @override
  String s802(Object? min, Object? max) {
    return 'Aujourd\'hui $min–$max bpm';
  }

  @override
  String get s803 => 'Dernières 24 heures';

  @override
  String get s804 => 'Évaluation du risque de chute';

  @override
  String get s805 => 'Stable · Risque de chute faible';

  @override
  String get s806 => 'Correct · Restez vigilant(e)';

  @override
  String get s807 => 'Faible · Risque de chute élevé';

  @override
  String get s808 => 'Données anormales';

  @override
  String get s809 => 'Sommeil de la nuit dernière';

  @override
  String s810(Object? hours, Object? minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get s811 => 'Aucune donnée';

  @override
  String get s812 => 'Sommeil profond';

  @override
  String get s813 => 'Sommeil essentiel';

  @override
  String get s814 =>
      'Source des données : HealthKit (peut inclure l\'iPhone et l\'Apple Watch)';

  @override
  String get s815 => 'Règles en cours';

  @override
  String get s816 => 'Hors règles';

  @override
  String get s817 => 'Suivi désactivé';

  @override
  String get s818 => 'Suivi du cycle menstruel';

  @override
  String s819(Object? cycleDay) {
    return 'Jour $cycleDay';
  }

  @override
  String get s820 => 'Cycle moyen';

  @override
  String s821(Object? avgCycle) {
    return '$avgCycle jours';
  }

  @override
  String get s822 => 'Prévision suivante';

  @override
  String get s823 => 'Données insuffisantes';

  @override
  String get s824 =>
      'Vous pouvez enregistrer manuellement les dates de vos règles : le système calculera automatiquement votre cycle et prédira le prochain';

  @override
  String get s825 => 'Enregistrer les règles';

  @override
  String get s826 => 'Commencer le suivi';

  @override
  String get s827 => 'Demain';

  @override
  String s828(Object? diff) {
    return 'Dans $diff jours';
  }

  @override
  String get s829 => 'Plus de données corporelles';

  @override
  String get s830 => 'Fréquence cardiaque au repos';

  @override
  String get s831 => 'Variabilité de la fréquence cardiaque VFC';

  @override
  String get s832 => 'Fréquence respiratoire';

  @override
  String get s833 => 'par min';

  @override
  String get s834 => 'Température du poignet';

  @override
  String get s835 => 'Nécessite un port nocturne';

  @override
  String get s836 => 'Distance parcourue';

  @override
  String get s837 => 'Énergie active';

  @override
  String get s838 => 'kcal';

  @override
  String get s839 =>
      'ECG · Audition · Condition physique et autres données complètes';

  @override
  String get s840 =>
      'Apple ne met ces données à disposition que dans l\'app « Santé » du système';

  @override
  String get s841 =>
      'Ouvrez l\'app « Santé » sur votre iPhone pour les consulter';

  @override
  String get s842 =>
      'Données de santé fournies par Apple HealthKit\nÀ titre indicatif uniquement, ne constituent pas un diagnostic médical';

  @override
  String get s843 => '✅ Autorisation de localisation activée !';

  @override
  String get s844 => 'Autorisation de localisation requise';

  @override
  String get s845 =>
      'Vous avez précédemment refusé l\'autorisation de localisation, veuillez l\'activer dans les réglages du système.\n\nChemin :\nConfidentialité → Service de localisation → Zaine → « Lors de l\'utilisation de l\'app »';

  @override
  String get s846 => 'Ouvrir les réglages';

  @override
  String get s847 =>
      'L\'autorisation de localisation n\'est pas activée. L\'appel d\'urgence a besoin de votre position pour envoyer le message de détresse';

  @override
  String get s848 =>
      'L\'autorisation de localisation est toujours désactivée. Assurez-vous qu\'elle est réglée sur « Lors de l\'utilisation »';

  @override
  String s849(Object? p1) {
    return '$p1° N';
  }

  @override
  String s850(Object? p1) {
    return '$p1° E';
  }

  @override
  String get s851 => 'Appel d\'urgence';

  @override
  String get s852 => 'Erreur de chargement de la page d\'appel d\'urgence';

  @override
  String s853(Object? e) {
    return 'Message d\'erreur : $e';
  }

  @override
  String get s854 => 'Profil';

  @override
  String get s855 => 'Contacts';

  @override
  String get s856 => 'Localisation';

  @override
  String get s857 => '📱 Définir le numéro de téléphone';

  @override
  String get s858 =>
      'Une fois défini, votre numéro figurera dans le SMS d\'appel d\'urgence';

  @override
  String get s859 => 'Numéro de téléphone';

  @override
  String get s860 =>
      'Veuillez saisir un numéro de téléphone valide à 11 chiffres';

  @override
  String s861(Object? normalizedPhone) {
    return 'Numéro de téléphone défini sur $normalizedPhone';
  }

  @override
  String get s862 => 'N ';

  @override
  String get s863 => 'E ';

  @override
  String s864(Object? p1) {
    return '$p1° N';
  }

  @override
  String s865(Object? p1) {
    return '$p1° E';
  }

  @override
  String get s866 => 'Adresse inconnue';

  @override
  String get s867 => '【Zaine Appel d\'urgence】';

  @override
  String s868(Object? p1) {
    return 'Personne à secourir : $p1';
  }

  @override
  String s869(Object? p1) {
    return 'Téléphone : $p1';
  }

  @override
  String s870(Object? p1) {
    return 'Âge : $p1';
  }

  @override
  String s871(Object? _bloodType) {
    return 'Groupe sanguin : $_bloodType';
  }

  @override
  String s872(Object? _disease) {
    return 'Antécédents : $_disease';
  }

  @override
  String s873(Object? _medicine) {
    return 'Médicaments : $_medicine';
  }

  @override
  String s874(Object? _allergy) {
    return 'Allergies : $_allergy';
  }

  @override
  String s875(Object? _emergencyNote) {
    return 'Remarques : $_emergencyNote';
  }

  @override
  String get s876 => 'District';

  @override
  String get s877 => 'District ';

  @override
  String get s878 => 'Comté';

  @override
  String get s879 => 'Comté ';

  @override
  String get s880 => 'Ville';

  @override
  String get s881 => 'Ville ';

  @override
  String s882(Object? addrBroken) {
    return 'Adresse : $addrBroken';
  }

  @override
  String get s883 => '🍎 Navigation Apple Plans';

  @override
  String get s884 => '📍 Navigation Google Maps';

  @override
  String get s885 =>
      '⚠️ Échec de l\'obtention de la position, rappelez immédiatement pour la confirmer !';

  @override
  String get s886 =>
      'Si possible, décrivez votre position actuelle (par ex. : carrefour XX, quartier XX, près du centre commercial XX)';

  @override
  String s887(Object num) {
    return 'Contactez-moi immédiatement ou appelez le $num !';
  }

  @override
  String get s888 => 'Zaine - App de protection pour vivre seul(e)';

  @override
  String get s889 => 'Vous';

  @override
  String s890(Object? r, Object? s, Object? shortUrl, Object num) {
    return '【Zaine · Appel d\'urgence】$r, je suis $s. Je suis peut-être en danger et j\'ai déjà envoyé ma position en temps réel et mon message de détresse via « Zaine ». Ouvrez tout de suite le lien ci-dessous pour voir où je suis et appelez le $num pour moi ! \n$shortUrl';
  }

  @override
  String get s891 => 'Historique des positions';

  @override
  String get s892 => 'Choisir une date';

  @override
  String get s893 => 'dd/MM/yyyy';

  @override
  String get s894 => 'Basculer';

  @override
  String get s895 => 'Aucun historique de position';

  @override
  String get s896 =>
      'Une fois le suivi de position activé, votre position est enregistrée toutes les 5 minutes';

  @override
  String s897(Object? p1) {
    return 'Position enregistrée $p1';
  }

  @override
  String s898(Object? p1) {
    return 'Précision ±$p1 m';
  }

  @override
  String s899(Object? p1) {
    return 'Latitude : $p1';
  }

  @override
  String s900(Object? p1) {
    return 'Longitude : $p1';
  }

  @override
  String s901(Object? p1) {
    return 'Précision de localisation d\'environ $p1 mètres (plus la valeur est petite, plus c\'est précis)';
  }

  @override
  String get s902 => 'Immobile';

  @override
  String get s903 => 'Marche';

  @override
  String get s904 => 'Course';

  @override
  String get s905 => 'Vélo';

  @override
  String get s906 => 'Conduite';

  @override
  String get s907 => 'Trajet du jour';

  @override
  String get s908 => 'Liste des trajets';

  @override
  String get s909 => 'Aucun trajet enregistré aujourd\'hui';

  @override
  String get s910 =>
      'Après activation du partage de position, votre carte d\'activité s\'affichera ici';

  @override
  String get s911 => 'Déplacements du jour';

  @override
  String get s912 => 'Zone d\'activité';

  @override
  String get s913 => '0 min';

  @override
  String get s914 => 'Temps passé dans la zone sécurisée';

  @override
  String s915(Object? h, Object? p1) {
    return '$h h $p1 min';
  }

  @override
  String s916(Object? min) {
    return '$min min';
  }

  @override
  String get s917 => 'Enregistrement sauvegardé';

  @override
  String get s918 => 'Suivi des règles';

  @override
  String get s919 => 'Date de début';

  @override
  String get s920 => 'Choisir la date de début';

  @override
  String get s921 => 'Date de fin (facultatif)';

  @override
  String get s922 => 'Choisir la date de fin';

  @override
  String get s923 => 'Intensité du flux';

  @override
  String get s924 => 'Symptômes (facultatif)';

  @override
  String get s925 => 'Remarques (facultatif)';

  @override
  String get s926 => 'Notez votre ressenti...';

  @override
  String get s927 => 'Enregistrer';

  @override
  String get s928 => 'Commencer';

  @override
  String get s929 =>
      'Saisissez votre numéro de téléphone pour activer votre protection';

  @override
  String get s930 => 'Connectez-vous avec votre numéro pour commencer';

  @override
  String get s931 => 'Veuillez saisir votre numéro de téléphone';

  @override
  String get s932 => 'Quelqu\'un vous a envoyé un code de gardien ?';

  @override
  String get s933 =>
      'Saisissez le code de gardien pour l\'associer en un geste →';

  @override
  String get s934 => 'Zaine, pour veiller sur vous qui vivez seul(e)';

  @override
  String get s935 => 'Saisir le code de gardien';

  @override
  String get s936 =>
      'Le code de gardien vous est fourni par l\'autre personne : saisissez-le pour établir la relation de protection';

  @override
  String get s937 => 'Par exemple : TFABT4';

  @override
  String get s938 => 'Veuillez saisir le code de gardien';

  @override
  String get s939 => 'Le code de gardien doit comporter au moins 4 caractères';

  @override
  String get s940 => 'Code de gardien invalide';

  @override
  String get s941 =>
      'Échec de la vérification, veuillez vérifier votre connexion';

  @override
  String get s942 =>
      '✅ Code de gardien enregistré : l\'association sera automatique après connexion';

  @override
  String get s943 => 'Confirmer';

  @override
  String s944(Object? p1) {
    return 'Échec de la connexion Apple : $p1';
  }

  @override
  String s945(Object? e) {
    return 'Échec de la connexion Apple : $e';
  }

  @override
  String get s946 => 'Le gardien attentionné de votre vie en solo';

  @override
  String get s947 =>
      'Chaque soir où vous êtes seul(e)\nvous n\'êtes pas seul(e)';

  @override
  String get s948 => 'Veiller sur chacune de vos nuits';

  @override
  String get s949 => 'Demandez de l\'aide quand vous en avez besoin';

  @override
  String get s950 =>
      'Localisation en temps réel, votre gardien réagit instantanément';

  @override
  String get s951 => 'Pour que ceux qui vous aiment cessent de s\'inquiéter';

  @override
  String get s952 =>
      'Zaine — pour que ceux qui tiennent à vous sachent que tout va bien';

  @override
  String get s953 => 'Complétez votre profil de santé';

  @override
  String get s954 =>
      'Pour que les secours connaissent votre situation dès la première minute';

  @override
  String get s955 => 'Des informations clés pour une protection précise';

  @override
  String get s956 =>
      'Groupe sanguin — une référence essentielle en cas de transfusion';

  @override
  String get s957 => 'Allergies médicamenteuses — éviter un second dommage';

  @override
  String get s958 => 'Antécédents médicaux — aider les médecins à évaluer';

  @override
  String get s959 =>
      'Ces informations ne sont envoyées que lorsqu\'une alerte est déclenchée';

  @override
  String get s960 => 'Ajoutez vos gardiens';

  @override
  String get s961 => 'Contacts d\'urgence = votre filet de sécurité';

  @override
  String get s962 => 'Ajoutez au moins 1 proche ou ami';

  @override
  String get s963 => 'Prévenus par ordre de priorité en cas d\'appel à l\'aide';

  @override
  String get s964 => 'Envoi rapide d\'un SMS de détresse + position';

  @override
  String get s965 => 'Faites glisser pour ajuster la priorité';

  @override
  String get s966 =>
      'Ils recevront votre message au moment où vous en avez le plus besoin';

  @override
  String get s967 => 'Activer l\'autorisation de localisation';

  @override
  String get s968 =>
      'Notre engagement : nous ne surveillons jamais votre position au quotidien';

  @override
  String get s969 =>
      'Votre position n\'est relevée qu\'une fois, en cas d\'appel à l\'aide';

  @override
  String get s970 =>
      'Aucun suivi, aucune surveillance, aucun envoi en temps normal';

  @override
  String get s971 =>
      'Votre position n\'est relevée que si vous déclenchez vous-même une alerte';

  @override
  String get s972 => 'Précision au mètre près, avec lien vers la carte';

  @override
  String get s973 => 'Votre vie privée, nous la défendons corps et âme';

  @override
  String get s974 =>
      'Le SMS d\'appel d\'urgence inclura votre numéro de téléphone';

  @override
  String get s975 =>
      'Vos informations ne servent qu\'à votre protection et à l\'entraide entre proches';

  @override
  String get s976 => 'Un numéro non inscrit créera automatiquement un compte';

  @override
  String get s977 =>
      'Pour que votre gardien connaisse immédiatement votre position exacte lorsque vous déclenchez une alerte, nous avons besoin de l\'autorisation de localisation.';

  @override
  String get s978 => 'Notre engagement :';

  @override
  String get s979 =>
      '• Aucun suivi, aucune surveillance, aucun envoi de votre position en temps normal';

  @override
  String get s980 =>
      '• Votre position n\'est relevée qu\'une fois, lorsque vous déclenchez vous-même une alerte';

  @override
  String get s981 => '• Votre vie privée, nous la défendons corps et âme';

  @override
  String get s982 => 'Continuer';

  @override
  String get s983 => 'Connexion...';

  @override
  String get s984 => 'Connexion / Inscription';

  @override
  String get s985 => 'Veuillez saisir un numéro de téléphone valide';

  @override
  String get s986 =>
      'Délai de connexion réseau dépassé. Vérifiez votre connexion et réessayez';

  @override
  String get s987 =>
      'Échec de la connexion réseau. Vérifiez votre connexion et réessayez';

  @override
  String get s988 =>
      'Délai de la requête réseau dépassé. Vérifiez votre connexion et réessayez';

  @override
  String get s989 =>
      'Échec de la connexion sécurisée. Vérifiez votre environnement réseau';

  @override
  String get s990 => 'Serveur occupé';

  @override
  String get s991 => 'Le serveur a renvoyé une réponse vide';

  @override
  String get s992 => 'Réponse anormale du serveur';

  @override
  String get s993 => 'Format de réponse du serveur incorrect';

  @override
  String get s994 => 'Échec de la connexion, veuillez réessayer plus tard';

  @override
  String get s995 => 'Invitation de protection';

  @override
  String s996(Object? inviterPhone) {
    return 'L\'utilisateur dont le numéro est $inviterPhone vous a désigné(e) comme contact d\'urgence';
  }

  @override
  String get s997 => 'Souhaitez-vous aussi veiller sur cette personne ?';

  @override
  String get s998 => 'Veiller l\'un sur l\'autre';

  @override
  String get s999 =>
      '  Vous pourrez voir vos statuts respectifs et vous entraider en cas d\'urgence';

  @override
  String get s1000 =>
      'Vous pouvez aussi choisir « Non merci » pour rester simplement son contact d\'urgence';

  @override
  String get s1001 => 'Non merci';

  @override
  String get s1002 => 'Un élan de tendresse par-delà la distance';

  @override
  String get s1003 => 'Monsieur Mei';

  @override
  String get s1004 =>
      'Voir ces mots, c\'est vous voir. Puissiez-vous être heureux(se) et en sécurité.';

  @override
  String get s1005 => 'Cher/Chère';

  @override
  String get s1006 => 'Surveillance des signes vitaux 24 h/24';

  @override
  String get s1007 =>
      'Fréquence cardiaque, tension, sommeil : tout sous contrôle';

  @override
  String get s1008 => 'Votre réseau de sécurité personnel';

  @override
  String get s1009 =>
      'En cas de besoin, prévenez tous vos gardiens en un geste';

  @override
  String get s1010 => 'Veuillez saisir votre code de gardien';

  @override
  String get s1011 => 'Échec de l\'activation';

  @override
  String get s1012 => 'Relation de protection établie';

  @override
  String s1013(Object? senderName) {
    return 'Vous êtes désormais le gardien de $senderName\nVous pouvez veiller ensemble sur votre sécurité';
  }

  @override
  String get s1014 =>
      'Si vous avez reçu un code de gardien, vous pouvez le saisir ici pour finaliser l\'association';

  @override
  String get s1015 => 'Code de gardien';

  @override
  String get s1016 => 'Par exemple : ABC123';

  @override
  String get s1017 =>
      'Le code de gardien vous est présenté par l\'autre personne dans l\'app : demandez-le-lui';

  @override
  String get s1018 => 'Confirmer l\'association';

  @override
  String get s1019 =>
      'Chute sans réponse : confirmez si vous souhaitez prévenir votre gardien';

  @override
  String get s1020 => '✅ Confirmation de sécurité effectuée !';

  @override
  String get s1021 =>
      '📱 Détection de chute par téléphone activée (version simplifiée)';

  @override
  String get s1022 => '📱 Détection de chute par téléphone désactivée';

  @override
  String get s1023 => 'Veuillez activer l\'autorisation de localisation';

  @override
  String get s1024 => 'Sûr';

  @override
  String get s1025 => 'Normal';

  @override
  String get s1026 => 'À surveiller';

  @override
  String get s1027 => 'État de sécurité';

  @override
  String get s1028 => 'Confirmation programmée';

  @override
  String get s1029 => 'Suivi de position';

  @override
  String get s1030 => 'Événements non confirmés';

  @override
  String get s1031 =>
      'Votre protection est pleinement activée : veillons ensemble sur votre sécurité.';

  @override
  String get s1032 =>
      'La confirmation programmée est activée. Nous vous conseillons d\'activer aussi le suivi de position pour une protection plus complète.';

  @override
  String get s1033 =>
      'Nous vous conseillons d\'activer la confirmation programmée et le suivi de position pour une protection plus complète.';

  @override
  String get s1034 => 'Conseils de sécurité';

  @override
  String get s1035 => 'Confirmez votre sécurité au moins une fois par jour';

  @override
  String get s1036 =>
      'Activer le suivi de position permet une localisation rapide en cas d\'urgence';

  @override
  String get s1037 =>
      'Associer une Apple Watch permet de synchroniser vos données de santé';

  @override
  String get s1038 =>
      'Pensez à vérifier régulièrement que vos contacts d\'urgence sont à jour';

  @override
  String get s1039 => 'Interactions sociales';

  @override
  String get s1040 => 'Maman';

  @override
  String get s1041 => 'Papa';

  @override
  String get s1042 => 'Ma meilleure amie Xiaomei';

  @override
  String get s1043 => 'Aucun message';

  @override
  String get s1044 => 'Commencez à échanger avec ceux qui veillent sur vous ~';

  @override
  String get s1045 => 'A envoyé un émoji';

  @override
  String get s1046 => 'A confirmé que tout va bien';

  @override
  String get s1047 => 'A envoyé un appel d\'urgence';

  @override
  String get s1048 => 'A débloqué une nouvelle réussite';

  @override
  String get s1049 => 'Aucun émoji reçu';

  @override
  String get s1050 => 'Ceux qui veillent sur vous vous enverront des émojis ~';

  @override
  String get s1051 => 'Hier';

  @override
  String get s1052 => 'Cette semaine';

  @override
  String s1053(Object? p1, Object? p2) {
    return '$p2/$p1';
  }

  @override
  String get s1054 => 'Santé';

  @override
  String get s1055 => 'Check-in';

  @override
  String get s1056 => 'Règles';

  @override
  String get s1057 => 'Tendance de la fréquence cardiaque';

  @override
  String get s1058 => 'Tendance de l\'oxygène sanguin';

  @override
  String get s1059 => 'Durée de sommeil';

  @override
  String get s1060 => 'min';

  @override
  String get s1061 =>
      'Analyse intelligente de vos données de santé et conseils personnalisés';

  @override
  String get s1062 =>
      'Réglages → Santé → Sources de données et accès → Zaine → Tout activer';

  @override
  String get s1063 =>
      'Veuillez ouvrir manuellement « Réglages → Santé » sur iPhone pour autoriser';

  @override
  String get s1064 =>
      'Le produit d\'abonnement n\'est pas encore prêt, veuillez réessayer plus tard';

  @override
  String get s1065 =>
      '⏰ Le produit d\'abonnement est en préparation\nIl prend effet sous 2 à 24 heures après validation par Apple';

  @override
  String get s1066 =>
      'Le service d\'achat App Store est indisponible, veuillez réessayer plus tard';

  @override
  String s1067(Object? productId) {
    return 'Produit d\'abonnement introuvable ($productId), veuillez réessayer plus tard ou contacter le support';
  }

  @override
  String get s1068 => 'Réseau';

  @override
  String get s1069 =>
      'Échec de l\'achat : réseau instable, veuillez vérifier et réessayer\n(en test sandbox, désactivez le VPN)';

  @override
  String get s1070 =>
      'Échec de la vérification, veuillez redémarrer l\'app et réessayer';

  @override
  String get s1071 =>
      '⚠️ Échec de la vérification du paiement\nRedémarrez l\'app pour réessayer automatiquement, ou contactez le support';

  @override
  String s1072(Object? e) {
    return 'Échec de la vérification : $e';
  }

  @override
  String get s1073 =>
      '⚠️ Erreur réseau, veuillez redémarrer l\'app pour réessayer automatiquement';

  @override
  String get s1074 => 'Achat annulé';

  @override
  String get s1075 => 'Historique d\'achat restauré';

  @override
  String get s1076 => 'Aucun achat récupérable trouvé';

  @override
  String get s1077 => 'd/M/yyyy';

  @override
  String get s1078 => 'Zaine';

  @override
  String get s1079 => 'Votre cercle de gardiens est désormais illuminé';

  @override
  String get s1080 => 'Illuminez votre cercle de gardiens';

  @override
  String get s1081 => 'Ceux qui tiennent à vous sont plus sereins à présent';

  @override
  String get s1082 =>
      'Pour que ceux qui tiennent à vous sachent toujours que vous êtes là';

  @override
  String s1083(Object? p1) {
    return 'Protection valable jusqu\'au $p1';
  }

  @override
  String get s1084 => 'Appel rapide à 3 personnes';

  @override
  String get s1085 => 'SMS rapide à 3 personnes';

  @override
  String get s1086 => '10 gardiens';

  @override
  String get s1087 => 'Un simple « je suis là » vaut mieux que mille mots';

  @override
  String get s1088 => 'En cas d\'urgence, prévenez 3 contacts en un instant';

  @override
  String get s1089 =>
      'Alerte en un geste : appel et SMS rapides aux 3 premiers contacts, chaque seconde compte';

  @override
  String get s1090 => 'Jusqu\'à 10 gardiens : toute la famille sereine';

  @override
  String get s1091 =>
      'Parents, partenaire, amis proches… aucune personne importante n\'est oubliée';

  @override
  String get s1092 =>
      'Les cartes de protection, pour transmettre votre affection à plus de monde';

  @override
  String get s1093 =>
      '3 cartes de protection pour commencer : invitez proches et amis dans votre cercle de gardiens et laissez l\'amour circuler';

  @override
  String get s1094 => 'Comparatif des offres de protection';

  @override
  String get s1095 => 'Capacités de protection';

  @override
  String get s1096 => 'Essai';

  @override
  String get s1097 => 'Zaine Smart';

  @override
  String get s1098 => 'Limite de contacts d\'urgence';

  @override
  String get s1099 => '5';

  @override
  String get s1100 => '10';

  @override
  String get s1101 => 'Appel d\'urgence rapide';

  @override
  String get s1102 => '1';

  @override
  String get s1103 => '3';

  @override
  String get s1104 => 'SMS d\'urgence rapide';

  @override
  String get s1105 => 'Protection intelligente';

  @override
  String get s1106 => 'Un petit abonnement, une grande sérénité';

  @override
  String s1107(Object? p1) {
    return 'Seulement $p1 par jour';
  }

  @override
  String get s1108 =>
      'Renouvellement automatique via la gestion des abonnements Apple';

  @override
  String get s1109 =>
      'Chargement du produit d\'abonnement : appuyer sur acheter actualisera automatiquement';

  @override
  String get s1110 =>
      '⚠ App Store momentanément indisponible, veuillez réessayer plus tard';

  @override
  String get s1111 => 'Chargement...';

  @override
  String get s1112 => '/mois';

  @override
  String get s1113 => '/an';

  @override
  String get s1114 => 'Mensuel';

  @override
  String get s1115 => 'Annuel';

  @override
  String s1116(Object? p1) {
    return '$p1/an';
  }

  @override
  String get s1117 => 'Économisez 28 %';

  @override
  String get s1118 => 'Activer la protection maintenant';

  @override
  String get s1119 =>
      'Activer la protection maintenant · l\'annuel est plus avantageux';

  @override
  String get s1120 => 'Votre protection est activée';

  @override
  String get s1121 => 'En cas d\'urgence, protégez rapidement 3 contacts';

  @override
  String get s1122 =>
      'Alerte en un geste : appel et SMS rapides aux 3 premiers contacts';

  @override
  String get s1123 => 'Jusqu\'à 10 gardiens';

  @override
  String get s1124 =>
      'Parents, partenaire, amis proches : aucune personne importante n\'est oubliée';

  @override
  String get s1125 => 'Les cartes de protection transmettent votre affection';

  @override
  String get s1126 =>
      'Invitez proches et amis dans votre cercle de gardiens et laissez l\'amour circuler';

  @override
  String get s1127 => 'Gérer l\'abonnement de protection';

  @override
  String get s1128 =>
      'Gérez votre abonnement de protection via votre identifiant Apple, modifiable à tout moment';

  @override
  String get s1129 => 'Gérer dans l\'identifiant Apple';

  @override
  String get s1130 => 'Votre confiance, nous la protégeons avec soin';

  @override
  String get s1131 => 'Paiement officiel Apple';

  @override
  String get s1132 => 'Annulable à tout moment';

  @override
  String get s1133 => 'Confidentialité et sécurité';

  @override
  String get s1134 => 'Restaurer l\'achat';

  @override
  String s1135(Object? p1, Object? p2) {
    return '≈$p1 $p2/mois';
  }

  @override
  String get s1136 => '≈5,00 \$/mois';

  @override
  String get s1192 => 'Renouvellement automatique mensuel';

  @override
  String get s1193 => 'Renouvellement automatique annuel';

  @override
  String s1194(Object? p1, Object? p2) {
    return '$p1/mois (environ $p2/jour)';
  }

  @override
  String s1195(Object? p1, Object? p2) {
    return '$p1/an (environ $p2/jour)';
  }

  @override
  String s1137(Object? p1) {
    return ' · Mensuel $p1';
  }

  @override
  String s1138(Object? p1) {
    return ' · Annuel $p1';
  }

  @override
  String get s1139 => 'Voir la politique de confidentialité';

  @override
  String get s1140 => 'Voir les conditions de service (contrat utilisateur)';

  @override
  String s1141(Object? url) {
    return 'Impossible d\'ouvrir la page : $url';
  }

  @override
  String get s1142 => 'Léger';

  @override
  String get s1143 => 'Plutôt faible';

  @override
  String get s1144 => 'Normal';

  @override
  String get s1145 => 'Plutôt abondant';

  @override
  String get s1146 => 'Très abondant';

  @override
  String get s1147 => 'Maux de ventre';

  @override
  String get s1148 => 'Mal de dos';

  @override
  String get s1149 => 'Maux de tête';

  @override
  String get s1150 => 'Tension mammaire';

  @override
  String get s1151 => 'Fatigue';

  @override
  String get s1152 => 'Sautes d\'humeur';

  @override
  String get s1153 => 'Appétit accru';

  @override
  String get s1154 => 'Insomnie';

  @override
  String get s1155 => 'Boutons';

  @override
  String get s1156 => 'Constipation';

  @override
  String s1157(Object? p1) {
    return 'Le serveur a renvoyé une réponse vide (HTTP $p1)';
  }

  @override
  String get s1158 => 'Serveur occupé, veuillez réessayer plus tard';

  @override
  String get s1159 => 'Trop de requêtes, veuillez réessayer plus tard';

  @override
  String s1160(Object? p1) {
    return 'Réponse anormale du serveur (HTTP $p1)';
  }

  @override
  String s1161(Object? p1) {
    return 'Format de réponse du serveur incorrect (HTTP $p1)';
  }

  @override
  String get s1162 => 'Rappel de check-in quotidien';

  @override
  String get s1163 =>
      'Vous rappelle de faire votre check-in quotidien pour que votre gardien sache que tout va bien';

  @override
  String get s1164 => 'C\'est l\'heure du check-in 🏠';

  @override
  String get s1165 =>
      'Touchez pour ouvrir Zaine, faites votre check-in du jour et rassurez votre gardien ❤️';

  @override
  String get s1166 =>
      'Rappel supplémentaire si vous n\'avez pas fait votre check-in du jour';

  @override
  String get s1167 => 'N\'oubliez pas votre check-in 💙';

  @override
  String get s1168 =>
      'Vous n\'avez pas encore fait votre check-in aujourd\'hui : prenez 3 secondes pour rassurer votre gardien';

  @override
  String get s1169 => 'StoreKit indisponible, veuillez réessayer plus tard';

  @override
  String get s1170 => 'Échec du lancement de la demande d\'achat';

  @override
  String s1171(Object? lastError) {
    return 'Échec de l\'achat : $lastError';
  }

  @override
  String get s1172 =>
      'Connexion réseau instable\nVeuillez vérifier votre réseau et réessayer\n(l\'environnement de test sandbox peut nécessiter la désactivation du VPN)';

  @override
  String get s1173 =>
      'Service sandbox momentanément indisponible\nVeuillez réessayer plus tard ou redémarrer l\'app';

  @override
  String s1174(Object? p1) {
    return 'Problème lors de l\'achat ($p1...)';
  }

  @override
  String s1175(Object? errStr) {
    return 'Erreur d\'achat : $errStr';
  }

  @override
  String s1176(Object? productId) {
    return 'Produit introuvable : $productId';
  }

  @override
  String get s1177 => 'Échec de l\'achat';

  @override
  String get s1180 =>
      'Un ami vous a envoyé un code de gardien ? Touchez pour l\'associer';

  @override
  String get languageSettings => 'Langue';

  @override
  String get languageHint => 'Changer la langue d\'affichage de l\'application';

  @override
  String get langSystem => 'Suivre le système';

  @override
  String get langZhCn => '简体中文';

  @override
  String get langZhTw => '繁體中文（台灣）';

  @override
  String get langZhHk => '繁體中文（香港）';

  @override
  String get langEn => 'English';

  @override
  String get splashSlogan =>
      'Pour que ceux qui tiennent à vous sachent toujours que vous êtes là';

  @override
  String get s1181 => 'J\'ai un code de gardien';

  @override
  String get s1182 => 'Code de gardien enregistré';

  @override
  String get s1183 => 'Saisissez le code de gardien de l\'autre personne';

  @override
  String get s1184 =>
      'Saisissez-le dès maintenant : la relation de protection sera établie automatiquement après la connexion';

  @override
  String s1185(Object? senderName) {
    return 'Code de gardien de $senderName confirmé : l\'association sera automatique après la connexion';
  }

  @override
  String get s1186 => 'Veuillez saisir le code de gardien de l\'autre personne';

  @override
  String get s1187 => 'Ce code de gardien est invalide ou a expiré';

  @override
  String get s1188 => 'Erreur réseau, veuillez réessayer plus tard';

  @override
  String get s1189 => 'Partager avec un ami';

  @override
  String get s1190 => 'Mon code de gardien';

  @override
  String get s1210 => 'Choisir dans la galerie';

  @override
  String get s1212 => 'À montrer à vos proches';

  @override
  String get s1191 =>
      'Scannez le QR code ci-dessus ou saisissez ce code dans « Zaine »\npour établir une relation de protection avec moi';

  @override
  String z0607(Object? p1) {
    return '$p1 est parti(e)';
  }

  @override
  String z0003(Object? p1) {
    return 'Il y a $p1 jours';
  }

  @override
  String z0002(Object? p1) {
    return 'Il y a $p1 heures';
  }

  @override
  String z0001(Object? p1) {
    return 'Il y a $p1 minutes';
  }

  @override
  String z0606(Object? p1, Object? p2) {
    return '$p1 zones · $p2 à l\'intérieur';
  }

  @override
  String z0611(Object? p1, Object? p2) {
    return '$p1 ($p2 m)';
  }

  @override
  String z0562(Object? p1) {
    return '$p1 positions enregistrées';
  }

  @override
  String z0579(Object? p1) {
    return '$p1 points de localisation · touchez pour les détails';
  }

  @override
  String get z0595 => 'Apple Watch associée · Surveillance en arrière-plan';

  @override
  String get z0594 => 'Détection précise par Apple Watch';

  @override
  String get z0582 => 'Détection de chute par Apple Watch';

  @override
  String get z0601 => 'Détection de chute par Apple Watch (précise)';

  @override
  String get z0599 => '⚠ À confirmer';

  @override
  String get z0598 => '✓ Confirmé';

  @override
  String z0551(Object? p1) {
    return '$p1 h du matin';
  }

  @override
  String get z0543 => '9 h';

  @override
  String z0530(Object? p1) {
    return 'Dernière confirmation : $p1';
  }

  @override
  String get z0564 => 'Dernier enregistrement';

  @override
  String z0552(Object? p1) {
    return '$p1 h de l\'après-midi';
  }

  @override
  String get z0544 => '18 h';

  @override
  String get z0025 => '12 h (midi)';

  @override
  String get z0554 => 'Partage de position';

  @override
  String get z0603 =>
      'Utilise l\'accéléromètre du téléphone pour détecter les chutes. Moins précis que l\'Apple Watch, mais « mieux que rien ». Adapté aux utilisateurs sans Apple Watch.';

  @override
  String get z0555 => 'Protégez la sécurité de vos déplacements';

  @override
  String get z0565 => 'Arrêter le suivi';

  @override
  String get z0592 => 'Désactiver la détection par téléphone';

  @override
  String z0550(Object? p1) {
    return 'dans la nuit ($p1 h)';
  }

  @override
  String get z0549 => '0 h';

  @override
  String z0557(Object? p1) {
    return 'Vos gardiens peuvent voir votre position en temps réel · $p1';
  }

  @override
  String get z0525 => 'Confirmation de sécurité programmée';

  @override
  String get z0573 => 'Temps réel';

  @override
  String get z0567 => 'Suivi en temps réel · ⚡consommation élevée';

  @override
  String get z0585 => 'Activé';

  @override
  String get z0583 => 'Connecté · Détection précise';

  @override
  String get z0556 => 'Activer';

  @override
  String get z0593 => 'Activer la détection';

  @override
  String get z0566 => 'Démarrer le suivi';

  @override
  String get z0561 => 'Facultatif avant de démarrer le suivi';

  @override
  String get z0596 => 'Détection par téléphone · Version simplifiée';

  @override
  String get z0026 => 'Chute par téléphone';

  @override
  String get z0541 => 'Battement de la montre';

  @override
  String get z0534 => 'Confirmation automatique par le battement de la montre';

  @override
  String get z0529 =>
      'Confirmation lorsque la montre vous détecte, protection sereine';

  @override
  String get z0526 => 'Fréquence des rappels';

  @override
  String get z0542 => '7 h';

  @override
  String get z0024 => 'Plages horaires';

  @override
  String get z0546 => '22 h';

  @override
  String get z0545 => '21 h';

  @override
  String z0553(Object? p1) {
    return '$p1 h du soir';
  }

  @override
  String get z0575 => 'Normal';

  @override
  String get z0568 => 'Suivi normal · Mode recommandé';

  @override
  String get z0563 => 'Aucun trajet enregistré aujourd\'hui';

  @override
  String get z0588 =>
      'Aucune chute enregistrée, le système de détection est actif';

  @override
  String z0586(Object? p1) {
    return 'Chutes récentes ($p1 à confirmer)';
  }

  @override
  String get z0587 => 'Chutes récentes';

  @override
  String get z0581 => 'Non activé';

  @override
  String get z0023 => 'Non activé';

  @override
  String get z0605 => 'Aucune zone sécurisée définie';

  @override
  String get z0584 => 'Non connecté';

  @override
  String get z0600 =>
      'Cette fonction propose deux méthodes de détection des chutes :';

  @override
  String get z0591 => 'Voir l\'historique';

  @override
  String z0590(Object? p1) {
    return 'Voir l\'historique ($p1)';
  }

  @override
  String get z0022 => 'Voir les détails';

  @override
  String get z0580 => 'Stabilité de la marche et détection des chutes';

  @override
  String get z0578 => 'Toutes les 15 min';

  @override
  String get z0572 => 'Mise à jour toutes les 15 min';

  @override
  String get z0574 => 'Toutes les 30 s';

  @override
  String get z0570 => 'Mise à jour toutes les 30 s';

  @override
  String get z0576 => 'Toutes les 5 min';

  @override
  String get z0571 => 'Mise à jour toutes les 5 min';

  @override
  String get z0539 => 'Chaque semaine';

  @override
  String z0536(Object? p1) {
    return 'Rappel hebdomadaire · $p1';
  }

  @override
  String get z0538 => 'Chaque jour';

  @override
  String z0535(Object? p1) {
    return 'Rappel quotidien · $p1';
  }

  @override
  String get z0547 => 'Ajouter une heure';

  @override
  String get z0577 => 'Éco';

  @override
  String get z0569 => 'Suivi économe · 🔋économise la batterie';

  @override
  String get z0540 => 'Quitter la zone sécurisée';

  @override
  String get z0608 =>
      'Après avoir quitté la zone sécurisée, vos proches peuvent consulter votre parcours du jour';

  @override
  String get z0528 =>
      'Confirmation automatique en quittant la zone sécurisée, sans horaire fixe';

  @override
  String get z0533 => 'Confirmation automatique en quittant la zone sécurisée';

  @override
  String get z0532 => 'Confirmer que tout va bien maintenant';

  @override
  String get z0610 => 'Gérer les zones';

  @override
  String get z0015 => 'Personnalisé';

  @override
  String z0537(Object? p1) {
    return 'Horaire personnalisé · $p1';
  }

  @override
  String get z0527 => 'Mode de déclenchement';

  @override
  String get z0609 => 'Définir une zone sécurisée';

  @override
  String get z0589 =>
      'Les données de détection des chutes servent uniquement de référence de sécurité et non de base à un diagnostic médical';

  @override
  String get z0604 =>
      'Les données de détection des chutes servent uniquement de référence de sécurité et non de base à un diagnostic médical.';

  @override
  String get z0558 => 'Collecte des données de trajet...';

  @override
  String get z0560 => 'En cours';

  @override
  String z0531(Object? p1) {
    return '$p1 non confirmés d\'affilée';
  }

  @override
  String get z0559 => 'Mode de suivi';

  @override
  String get z0548 => 'Choisir l\'heure du rappel';

  @override
  String get z0602 =>
      'Nécessite une Apple Watch Series 4 ou ultérieure. L\'accéléromètre et le gyroscope de la montre détectent précisément les chutes. En cas de chute détectée, vous pouvez prévenir vos gardiens après confirmation.';

  @override
  String get z0597 =>
      'Nécessite une Apple Watch ou l\'activation de la détection par téléphone';

  @override
  String z0890(Object? p1, Object? p2) {
    return '$p1 sem. $p2 · Check-in effectué';
  }

  @override
  String z0891(Object? p1, Object? p2) {
    return '$p1 sem. $p2 · Pas de check-in';
  }

  @override
  String z0889(Object? p1) {
    return '$p1 mois';
  }

  @override
  String get z0886 => '1 an';

  @override
  String get z0884 => '30 jours';

  @override
  String get z0883 => '7 jours';

  @override
  String get z0885 => '90 jours';

  @override
  String get z0892 => 'Multi';

  @override
  String get z0004 => 'jours';

  @override
  String get z0896 => 'Série actuelle';

  @override
  String z0888(Object? p1, Object? p2, Object? p3) {
    return 'Total $p1 jours de check-in · Série de $p2 jours · Record de $p3 jours';
  }

  @override
  String z0893(Object? p1) {
    return 'Aucun check-in ces $p1 derniers jours';
  }

  @override
  String get z0897 => 'Cette semaine';

  @override
  String get z0894 =>
      'Faites votre check-in chaque jour et illuminez votre calendrier de sécurité';

  @override
  String get z0887 => 'Carte de chaleur des check-ins';

  @override
  String get z0895 => 'Statistiques de check-in';

  @override
  String z0663(Object? p1) {
    return '$p1 jours';
  }

  @override
  String z0654(Object? p1) {
    return '$p1 jours';
  }

  @override
  String z0655(Object? p1) {
    return '$p1 jours';
  }

  @override
  String get z0659 => 'Prochaines règles';

  @override
  String get z0662 => 'Durée du cycle';

  @override
  String get z0646 =>
      'Enregistrez vos données de règles dans l\'aperçu santé pour consulter l\'analyse du cycle';

  @override
  String get z0651 => 'Période sûre';

  @override
  String z0648(Object? p1) {
    return 'Cycle moyen de $p1 jours';
  }

  @override
  String get z0652 => 'Période fertile';

  @override
  String get z0660 => 'Fenêtre de fertilité';

  @override
  String get z0645 => 'Aucun enregistrement de règles';

  @override
  String z0656(Object? p1) {
    return 'Jour $p1';
  }

  @override
  String z0661(Object? p1, Object? p2) {
    return 'Jours $p1-$p2';
  }

  @override
  String get z0647 => 'Cycle menstruel';

  @override
  String z0649(Object? p1) {
    return 'Jour $p1 des règles';
  }

  @override
  String get z0658 => 'Prévision des règles';

  @override
  String get z0653 => 'Enregistrements récents';

  @override
  String get z0657 => 'Prévision';

  @override
  String z0650(Object? p1) {
    return 'Dans $p1 jours';
  }

  @override
  String get z0666 => 'Nom · Âge · Groupe sanguin';

  @override
  String get z0029 => 'Compléter le profil de santé';

  @override
  String get z0668 =>
      'Touchez le bouton ci-dessous → fenêtre système → « Autoriser »';

  @override
  String z0671(Object? p1) {
    return 'Seulement $p1 étapes : une configuration qui dure';
  }

  @override
  String get z0667 => 'Associez au moins un proche ou un ami';

  @override
  String get z0669 => 'Pour permettre l\'appel d\'urgence';

  @override
  String get z0672 => 'Plus qu\'une dernière étape !';

  @override
  String get z0670 => 'Disponible à tout moment';

  @override
  String get z0635 =>
      'Autorisation de localisation activée : votre position précise sera envoyée en cas d\'appel à l\'aide';

  @override
  String get z0634 => 'Envoyer';

  @override
  String get z0028 => 'Activer';

  @override
  String get z0632 => 'Ajouter';

  @override
  String get z0633 => 'Envoyer 1 carte de protection';

  @override
  String get z0629 =>
      'Renseignez les informations de santé essentielles : elles seront précieuses au moment critique';

  @override
  String get z0644 =>
      'Pionnier de la protection · Toutes les tâches de démarrage accomplies';

  @override
  String get z0643 => 'Terminé';

  @override
  String get z0638 =>
      'Terminé ! Continuez vos check-ins pour débloquer d\'autres badges 🏆';

  @override
  String z0639(Object? p1, Object? p2) {
    return '$p1 jours de check-in d\'affilée, encore $p2 jours 💪';
  }

  @override
  String get z0627 => 'Toutes les tâches de démarrage sont terminées !';

  @override
  String get z0628 => 'Tâches de démarrage';

  @override
  String get z0640 =>
      'Faites votre check-in chaque jour pour que vos gardiens sachent que tout va bien';

  @override
  String get z0636 =>
      'Votre position précise ne peut être envoyée à vos gardiens qu\'en cas d\'appel à l\'aide';

  @override
  String get z0630 => 'Ajouter 1 gardien';

  @override
  String get z0631 =>
      'Les contacts d\'urgence deviennent automatiquement vos gardiens';

  @override
  String get z0641 => 'Débloquer le badge : Pionnier de la protection';

  @override
  String get z0642 => 'En cours';

  @override
  String get z0637 => '3 jours de check-in d\'affilée';

  @override
  String get z0772 => 'Bonjour';

  @override
  String get z0774 => 'Bon après-midi';

  @override
  String get z0773 => 'Bonjour';

  @override
  String get z0010 => 'Il se fait tard';

  @override
  String get z0771 => 'Bonjour';

  @override
  String get z0775 => 'Bonsoir';

  @override
  String z0722(Object? p1) {
    return '$p1 ans';
  }

  @override
  String z0732(Object? p1, Object? p2) {
    return '$p1, $p2';
  }

  @override
  String z0734(Object? p1, Object? p2, Object? p3) {
    return 'https://maps.apple.com/?daddr=$p1,$p2&q=$p3';
  }

  @override
  String get z0727 => '━━━━━━━━ Position de la personne en détresse ━━━━━━━━';

  @override
  String z0709(Object? p1) {
    return '✅ Envoyé à l\'ensemble des $p1 gardiens';
  }

  @override
  String get z0741 => 'Informations de position';

  @override
  String get z0712 => 'Passez à Zaine Smart pour notifier tous vos gardiens';

  @override
  String z0713(Object? p1) {
    return 'Envoyer un SMS à $p1';
  }

  @override
  String get z0728 => 'Adresse';

  @override
  String get z0733 => 'Coordonnées :';

  @override
  String get z0030 => 'Envoyé';

  @override
  String get z0719 => 'Copié dans le presse-papiers';

  @override
  String get z0716 => 'Tous les contacts ont été appelés';

  @override
  String get z0737 => 'Appelé';

  @override
  String get z0742 => 'Obtenue';

  @override
  String get z0740 => 'À envoyer';

  @override
  String get z0738 => 'À appeler';

  @override
  String get z0708 => 'Je vais bien maintenant';

  @override
  String get z0711 => 'Plus de gardiens';

  @override
  String get z0721 => 'Non défini';

  @override
  String get z0735 => 'Les actions suivantes sont en cours :';

  @override
  String get z0720 => 'Personne en détresse';

  @override
  String get z0718 => 'Aperçu du message (déplier)';

  @override
  String get z0717 => 'Message (replier)';

  @override
  String get z0724 => 'Antécédents médicaux';

  @override
  String get z0739 => 'Notification par SMS';

  @override
  String get z0707 => 'Appel d\'urgence déclenché';

  @override
  String get z0736 => 'Téléphone du contact d\'urgence';

  @override
  String get z0729 => 'Apple Plans';

  @override
  String get z0725 => 'Médicaments';

  @override
  String get z0743 => 'Obtention...';

  @override
  String get z0723 => 'Groupe sanguin';

  @override
  String z0731(Object num) {
    return 'Contactez-moi immédiatement ou appelez le $num !\nZaine - App de protection pour vivre seul(e)';
  }

  @override
  String get z0726 => 'Allergies';

  @override
  String get z0730 => 'Google Maps';

  @override
  String get z0031 => '(coordonnées inconnues)';

  @override
  String get z0715 => '(terminé)';

  @override
  String z0714(Object? p1) {
    return '📞 Appeler $p1';
  }

  @override
  String z0710(Object? p1, Object? p2, Object? p3) {
    return '📨 Envoi du SMS de détresse au gardien $p1/$p2 : $p3';
  }

  @override
  String z0744(Object num) {
    return '🚑 Appeler les urgences au $num';
  }

  @override
  String get z0675 => 'Rappel de bouger';

  @override
  String get z0696 =>
      'Gardez votre téléphone bien chargé : en cas d\'urgence, c\'est votre ligne de vie';

  @override
  String get z0687 => 'Gardez le contact';

  @override
  String get z0695 => 'Charge de secours';

  @override
  String get z0679 => 'Prenez soin de votre cœur';

  @override
  String get z0682 =>
      'La livraison est pratique, mais pensez aux légumes et aux protéines';

  @override
  String get z0681 => 'Mangez bien';

  @override
  String get z0690 =>
      'Si vous prenez un traitement, programmez une alarme pour ne pas oublier une prise';

  @override
  String get z0700 =>
      'Maintenez une température intérieure entre 22 et 26 °C : trop froid ou trop chaud affecte votre organisme';

  @override
  String get z0678 =>
      'Essayez de vous coucher avant 23 h 30 et dormez 7 à 8 heures';

  @override
  String get z0685 => 'Aérez la pièce';

  @override
  String get z0691 => 'Journal de l\'humeur';

  @override
  String get z0697 => 'Premiers secours';

  @override
  String get z0692 =>
      'En cas de baisse de moral, essayez d\'écrire : se confier est le premier pas vers la guérison';

  @override
  String z0680(Object num) {
    return 'En cas de palpitations ou d\'oppression thoracique, ne forcez pas : appelez le $num sans attendre';
  }

  @override
  String get z0689 => 'Prenez vos médicaments à l\'heure';

  @override
  String get z0683 => 'Détox numérique';

  @override
  String get z0686 =>
      'Aérez 15 minutes matin et soir pour renouveler l\'air intérieur';

  @override
  String get z0693 => 'Vérifiez portes et fenêtres';

  @override
  String get z0676 =>
      'Levez-vous et marchez 5 minutes toutes les 45 minutes pour protéger votre dos et votre nuque';

  @override
  String get z0688 =>
      'Appelez un proche ou un ami au moins une fois par semaine, ne vous isolez pas';

  @override
  String get z0699 => 'Réglage de la température';

  @override
  String get z0674 =>
      'Quand on vit seul, on oublie vite de boire : levez-vous et buvez un verre d\'eau tiède toutes les heures';

  @override
  String get z0684 =>
      'Posez votre téléphone 1 heure avant de dormir pour reposer votre cerveau et vos yeux';

  @override
  String get z0694 =>
      'Avant de dormir, vérifiez que portes et fenêtres sont bien fermées : la vigilance n\'est jamais de trop';

  @override
  String get z0698 =>
      'Prenez 10 minutes pour apprendre la réanimation cardio-pulmonaire (RCP) : elle peut tout changer au moment critique';

  @override
  String get z0677 => 'Rythme régulier';

  @override
  String get z0673 => 'Pensez à bien boire';

  @override
  String z0875(Object? p1, Object? p2, Object? p3, Object? p4) {
    return '$p1$p2 · $p3 ans · $p4';
  }

  @override
  String get z0879 => 'Démonstration';

  @override
  String get z0876 =>
      'Numéro de téléphone non défini, touchez ici pour le compléter →';

  @override
  String get z0874 => 'Profil · Contacts · Localisation prêts';

  @override
  String get z0877 => 'Envoi de l\'appel à l\'aide...';

  @override
  String get z0005 => 'SOS';

  @override
  String get z0878 => 'Touchez pour déclencher l\'appel d\'urgence';

  @override
  String get z0873 =>
      'À utiliser uniquement en cas d\'urgence : contacte vos contacts d\'urgence et envoie votre position';

  @override
  String z0505(Object? p1) {
    return 'L\'appel d\'urgence se déclenchera automatiquement dans $p1 s';
  }

  @override
  String get z0506 => 'Je vais bien';

  @override
  String get z0503 => 'Chute possible détectée';

  @override
  String get z0504 =>
      'Le système a détecté une éventuelle chute.\nSi tout va bien, touchez « Je vais bien ».\nSi vous avez besoin d\'aide, touchez « Besoin d\'aide ».';

  @override
  String get z0511 =>
      'Le système a détecté une éventuelle chute, veuillez confirmer votre état de sécurité';

  @override
  String get z0508 => 'Détection des chutes';

  @override
  String get z0510 => 'Rappel de détection des chutes';

  @override
  String get z0509 => 'Notification de détection des chutes';

  @override
  String get z0507 => 'Besoin d\'aide';

  @override
  String get z0470 => 'Localisation GPS en cours';

  @override
  String get z0491 => 'Localisation GPS en cours...';

  @override
  String z0477(Object num) {
    return '✅ Clavier d\'appel $num ouvert';
  }

  @override
  String get z0471 => '✅ Position obtenue';

  @override
  String get z0481 => '✅ Tous les contacts ont été prévenus';

  @override
  String get z0474 => '✅ SMS de détresse envoyé';

  @override
  String get z0500 => 'Ce qui précède est une démonstration';

  @override
  String get z0484 =>
      'Ce qui précède est une démonstration : aucune information réelle n\'a été envoyée';

  @override
  String get z0465 => 'Préparation de la démonstration...';

  @override
  String get z0466 =>
      '88 Jianguo Road, district de Chaoyang, Pékin — SOHO Modern City';

  @override
  String get z0492 => 'Envoyer le SMS de détresse';

  @override
  String get z0499 =>
      'Partager la position en temps réel avec le cercle de gardiens';

  @override
  String get z0480 =>
      'Envoyer la position en temps réel aux membres du cercle de gardiens';

  @override
  String get z0482 => 'Maman arrive';

  @override
  String get z0487 => 'Terminer';

  @override
  String get z0496 => 'Clavier d\'appel ouvert';

  @override
  String get z0493 => '3 contacts prévenus';

  @override
  String get z0475 => 'Prévenus : Maman, Papa, Dr Li';

  @override
  String get z0502 => 'J\'ai compris, retour à la page d\'aide';

  @override
  String get z0498 => 'Tous les membres ont été prévenus';

  @override
  String z0495(Object num) {
    return 'Appeler le $num';
  }

  @override
  String get z0467 => 'Lancement de l\'appel à l\'aide...';

  @override
  String get z0472 => 'Envoi du SMS de détresse...';

  @override
  String z0476(Object num) {
    return 'Appel des urgences au $num...';
  }

  @override
  String get z0469 => 'Obtention de la position...';

  @override
  String get z0479 => 'Notification des contacts d\'urgence...';

  @override
  String get z0501 =>
      'Aucun SMS réel n\'a été envoyé et aucun appel passé pendant la démonstration.\nUn véritable appel à l\'aide contactera vos gardiens et obtiendra votre position précise après votre confirmation.';

  @override
  String get z0478 => 'L\'utilisateur peut appeler manuellement les secours';

  @override
  String get z0489 =>
      'L\'utilisateur déclenche lui-même l\'appel à l\'aide en appuyant sur le bouton';

  @override
  String get z0468 =>
      'Appel à l\'aide déclenché manuellement par l\'utilisateur';

  @override
  String get z0485 =>
      'Un véritable appel à l\'aide contactera vos gardiens et enverra votre position après votre confirmation';

  @override
  String get z0490 => 'Obtenir la position';

  @override
  String get z0488 => 'Déclencher l\'aide';

  @override
  String get z0021 => 'Ouvrir le clavier d\'appel du système';

  @override
  String get z0473 => 'Prévenir 3 contacts d\'urgence';

  @override
  String get z0497 => 'Prévenir le cercle de gardiens';

  @override
  String get z0494 => 'Prévenir les contacts d\'urgence';

  @override
  String get z0483 => '🎉 Démonstration terminée';

  @override
  String get z0486 => '🎬 Mode démonstration';

  @override
  String get z0303 =>
      'Toujours false avec le modèle de confidentialité d\'iOS HealthKit, veuillez utiliser checkRealAuthStatus()';

  @override
  String get z0014 => 'Alerte d\'anomalie des signes vitaux';

  @override
  String z0304(Object? p1) {
    return 'Fréquence cardiaque trop élevée ($p1 bpm)';
  }

  @override
  String z0305(Object? p1) {
    return 'Fréquence cardiaque trop basse ($p1 bpm)';
  }

  @override
  String z0306(Object? p1) {
    return 'Saturation en oxygène trop faible ($p1 %)';
  }

  @override
  String z0307(Object? p1, Object? p2) {
    return 'Tension artérielle élevée détectée ($p1/$p2 mmHg)';
  }

  @override
  String z0308(Object? p1) {
    return 'Tension artérielle basse détectée ($p1 mmHg)';
  }

  @override
  String z0309(Object? p1) {
    return 'Fréquence respiratoire anormalement élevée ($p1/min)';
  }

  @override
  String z0310(Object? p1) {
    return 'Fréquence respiratoire anormalement basse ($p1/min)';
  }

  @override
  String z0311(Object? p1) {
    return 'Température corporelle élevée détectée ($p1 °C)';
  }

  @override
  String z0312(Object? p1) {
    return 'Température élevée pendant les règles ($p1 °C), reposez-vous';
  }

  @override
  String z0313(Object? p1) {
    return 'Vos règles pourraient bientôt arriver (jour $p1 du cycle)';
  }

  @override
  String z0314(Object? p1, Object? p2) {
    return 'Cycle menstruel plus long que d\'habitude (jour $p1, moyenne $p2)';
  }

  @override
  String z0315(Object? p1, Object? p2) {
    return 'Check-in déjà effectué aujourd\'hui, check-in automatique ignoré (les données de santé continuent d\'être synchronisées vers la montre) fromHeartbeat=$p1 hasWatchSignal=$p2';
  }

  @override
  String z0316(Object? p1) {
    return 'Exécution du check-in automatique par battement de la Watch clientId=$p1';
  }

  @override
  String z0317(Object? p1) {
    return 'Délai de check-in dépassé (10 s) source=$p1';
  }

  @override
  String z0318(Object? p1, Object? p2) {
    return 'Exception de check-in source=$p1 : $p2';
  }

  @override
  String z0319(Object? p1, Object? p2) {
    return 'Check-in réussi source=$p1 uid=$p2';
  }

  @override
  String z0320(Object? p1, Object? p2) {
    return 'Check-in non abouti (serveur) source=$p1 : $p2';
  }

  @override
  String z0333(Object? p1, Object? p2, Object? p3, Object? p4) {
    return 'Vérification planifiée du check-in : global=$p1 uid($p2)=$p3 today=$p4 => true (correspondance locale)';
  }

  @override
  String z0334(Object? p1, Object? p2) {
    return 'Vérification planifiée du check-in : pas de correspondance locale, utilisation du cache serveur => $p1 (today=$p2)';
  }

  @override
  String z0335(Object? p1, Object? p2, Object? p3) {
    return 'Vérification planifiée du check-in : pas de correspondance locale, requête serveur checked_in_today=$p1 (today=$p2) res=$p3';
  }

  @override
  String z0336(Object? p1) {
    return 'Vérification planifiée du check-in : exception de requête serveur ($p1), repli sur local=false';
  }

  @override
  String get z0337 => 'Votre montre vous a détecté 💓';

  @override
  String get z0338 => 'Tout va bien ? Ouvrez l\'app pour confirmer en un geste';

  @override
  String z0339(Object? p1) {
    return '$p1 confirmations de sécurité manquées d\'affilée';
  }

  @override
  String get z0340 =>
      'Pour en informer vos gardiens, ouvrez l\'app et prévenez-les manuellement';

  @override
  String z0341(Object? p1) {
    return '$p1 fois';
  }

  @override
  String get z0006 => 'Rappel de confirmation programmée';

  @override
  String get z0007 => 'Vous rappelle de confirmer que tout va bien';

  @override
  String get z0342 => 'Rappel de confirmation de sécurité 💚';

  @override
  String get z0343 =>
      'Vous n\'avez pas encore confirmé que tout allait bien aujourd\'hui : touchez ici pour faire votre check-in';

  @override
  String z0344(Object? p1) {
    return 'Vous avez quitté $p1';
  }

  @override
  String get z0345 => 'Votre montre vous a détecté';

  @override
  String z0346(Object? p1) {
    return 'Vous avez quitté « $p1 », veuillez ouvrir l\'app pour confirmer que tout va bien';
  }

  @override
  String get z0347 =>
      'Votre battement de cœur a été détecté, veuillez ouvrir l\'app pour confirmer que tout va bien';

  @override
  String get z0348 =>
      'Zone sécurisée quittée, sécurité confirmée automatiquement 🛡️';

  @override
  String z0349(Object? p1) {
    return 'Vous avez quitté « $p1 » : votre check-in a été effectué automatiquement';
  }

  @override
  String get z0350 =>
      'Votre montre vous a détecté : sécurité confirmée automatiquement 💓';

  @override
  String get z0351 =>
      'Votre battement de cœur a été détecté : votre check-in a été effectué automatiquement';

  @override
  String z0352(Object? p1) {
    return '$p1';
  }

  @override
  String z0353(Object? p1) {
    return 'Presque aucune activité enregistrée aujourd\'hui ($p1 pas)';
  }

  @override
  String z0354(Object? p1) {
    return 'Peu d\'activité aujourd\'hui, immobile depuis environ $p1 heures';
  }

  @override
  String z0355(Object? p1) {
    return 'Fréquence cardiaque $p1 bpm, en dehors de la plage habituelle';
  }

  @override
  String z0356(Object? p1, Object? p2) {
    return 'Forte variation de la fréquence cardiaque aujourd\'hui ($p1–$p2 bpm)';
  }

  @override
  String z0357(Object? p1) {
    return 'L\'Apple Watch a enregistré $p1 notifications de fréquence cardiaque ces 30 derniers jours';
  }

  @override
  String z0358(Object? p1) {
    return 'Oxygène sanguin $p1 %, nettement faible';
  }

  @override
  String z0359(Object? p1) {
    return 'Oxygène sanguin $p1 %, légèrement inférieur à la normale';
  }

  @override
  String z0360(Object? p1) {
    return 'Stabilité de la marche $p1 %, risque de chute élevé';
  }

  @override
  String z0361(Object? p1) {
    return 'Seulement $p1 heures de sommeil la nuit dernière';
  }

  @override
  String z0362(Object? p1) {
    return '$p1 heures de sommeil la nuit dernière, anormalement long';
  }

  @override
  String get z0008 => 'Aucune donnée de santé';

  @override
  String get z0009 =>
      'Après avoir porté une Apple Watch et activé l\'accès à la santé, votre état du jour s\'affichera ici';

  @override
  String get z0016 => 'Bonne forme ce matin';

  @override
  String get z0017 => 'État stable';

  @override
  String get z0018 => 'Tout va bien aujourd\'hui';

  @override
  String get z0019 => 'Quelques points à surveiller';

  @override
  String get z0363 =>
      'Bonne forme aujourd\'hui, vous pouvez en informer votre famille';

  @override
  String get z0364 =>
      'Il est conseillé de signaler à votre cercle de gardiens que tout va bien';

  @override
  String z0365(Object? p1) {
    return '$p1 pas aujourd\'hui, tous les signes vitaux normaux : vous pouvez en informer votre famille à tout moment';
  }

  @override
  String get z0366 =>
      'Tous les signes vitaux normaux : vous pouvez en informer votre famille à tout moment';

  @override
  String z0367(Object? p1) {
    return '$p1 alertes au total : pas forcément un problème, mais restez attentif(ve)';
  }

  @override
  String get z0368 =>
      'Certains signaux méritent votre attention : informez votre famille pour qu\'elle s\'inquiète un peu moins';

  @override
  String z0369(Object? p1) {
    return '$p1 pas aujourd\'hui, tous les signes vitaux normaux : votre famille peut être sereine';
  }

  @override
  String get z0370 =>
      'Tous les signes vitaux normaux : votre famille peut être sereine';

  @override
  String z0371(Object? p1) {
    return '$p1 alertes au total : pas forcément un problème, mais cela mérite votre attention';
  }

  @override
  String get z0372 =>
      'Des signaux anormaux ont été détectés : signaler spontanément que tout va bien rassurera votre famille';

  @override
  String get z0373 => 'Cœur';

  @override
  String get z0374 => 'Joyeux';

  @override
  String get z0375 => 'Fleur';

  @override
  String get z0376 => 'Soleil';

  @override
  String get z0377 => 'Lune';

  @override
  String get z0378 => 'Trèfle porte-bonheur';

  @override
  String get z0379 => 'Courage';

  @override
  String get z0380 => 'Bénédiction';

  @override
  String get z0381 => 'Célébration';

  @override
  String get z0382 => 'Câlin';

  @override
  String get z0383 => 'Bravo';

  @override
  String get z0384 => 'Victoire';

  @override
  String get z0385 => 'Arc-en-ciel';

  @override
  String get z0386 => 'Papillon';

  @override
  String get z0387 => 'Musique';

  @override
  String get z0388 => 'Café';

  @override
  String get z0389 => '7 jours de check-in d\'affilée';

  @override
  String get z0390 =>
      '7 jours de check-in consécutifs : votre persévérance à l\'honneur';

  @override
  String get z0391 => '30 jours de check-in d\'affilée';

  @override
  String get z0392 =>
      'Un mois de check-ins consécutifs, un cœur de gardien fidèle';

  @override
  String get z0393 => 'Maître du check-in';

  @override
  String get z0394 =>
      '100 jours de check-in au total : vous êtes devenu(e) un(e) expert(e) de la protection';

  @override
  String get z0395 => 'Première attention';

  @override
  String get z0396 => 'Premier émoji envoyé à une personne protégée';

  @override
  String get z0397 => 'Tendresse transmise';

  @override
  String get z0398 => '10 émojis d\'affection envoyés au total';

  @override
  String get z0399 => 'Ambassadeur du cœur';

  @override
  String get z0400 => '50 émojis d\'affection envoyés au total';

  @override
  String get z0401 => 'Mieux vaut prévenir';

  @override
  String get z0402 => 'Renseigner vos contacts d\'urgence';

  @override
  String get z0403 => 'Prévoir avant l\'orage';

  @override
  String get z0404 => 'Tester une fois la fonction d\'appel d\'urgence';

  @override
  String get z0405 => 'Trois gardiens';

  @override
  String get z0406 => 'Avoir 3 gardiens';

  @override
  String get z0407 => 'Alliance de gardiens';

  @override
  String get z0408 => 'Avoir 5 gardiens';

  @override
  String get z0409 => 'Protéger 10 personnes';

  @override
  String get z0410 => 'Protéger 10 proches';

  @override
  String get z0411 =>
      'Veuillez utiliser refreshAllAchievements pour actualiser les 11 succès en une seule fois';

  @override
  String get z0412 => 'Fréquence cardiaque élevée';

  @override
  String z0413(Object? p1) {
    return 'Fréquence cardiaque actuelle $p1 bpm, au-dessus de la plage normale au repos';
  }

  @override
  String get z0414 => 'Détendez votre corps et votre esprit';

  @override
  String get z0415 =>
      'Essayez la respiration profonde ou la méditation pour faire baisser votre fréquence cardiaque';

  @override
  String get z0020 => 'Commencer la méditation';

  @override
  String get z0416 => 'Fréquence cardiaque basse';

  @override
  String z0417(Object? p1) {
    return 'Fréquence cardiaque actuelle $p1 bpm, en dessous de la plage normale';
  }

  @override
  String get z0418 => 'Fréquence cardiaque normale';

  @override
  String z0419(Object? p1) {
    return 'Votre fréquence cardiaque de $p1 bpm se situe dans la plage saine';
  }

  @override
  String get z0420 => 'Excellente capacité cardio-respiratoire';

  @override
  String get z0421 =>
      'Votre fréquence cardiaque au repos est basse, signe d\'une bonne capacité cardio-respiratoire';

  @override
  String get z0422 => 'Sommeil insuffisant';

  @override
  String z0423(Object? p1) {
    return 'Seulement $p1 heures de sommeil la nuit dernière : visez 7 à 9 heures';
  }

  @override
  String z0424(Object? p1) {
    return '$p1 heures';
  }

  @override
  String get z0425 => '7-9 heures';

  @override
  String get z0426 => 'Améliorer le sommeil';

  @override
  String get z0427 =>
      'Essayez de vous coucher 30 minutes plus tôt et d\'instaurer un rythme régulier';

  @override
  String get z0428 => 'Programmer un rappel de sommeil';

  @override
  String get z0429 => 'Sommeil suffisant';

  @override
  String get z0430 =>
      'Vous avez bien dormi la nuit dernière, ce qui aide votre corps à récupérer';

  @override
  String get z0431 => 'Sommeil profond insuffisant';

  @override
  String z0432(Object? p1) {
    return 'Le sommeil profond ne représente que $p1 %, ce qui nuit à la qualité de la récupération';
  }

  @override
  String get z0433 => 'Oxygène sanguin faible';

  @override
  String z0434(Object? p1) {
    return 'Oxygène sanguin actuel $p1 % : surveillez votre santé respiratoire';
  }

  @override
  String get z0435 => 'Surveillez votre santé respiratoire';

  @override
  String get z0436 => 'Oxygène sanguin trop bas : consultez un médecin';

  @override
  String get z0437 => 'Oxygène sanguin normal';

  @override
  String get z0438 =>
      'Taux d\'oxygène sanguin satisfaisant, système respiratoire sain';

  @override
  String get z0439 => 'Stress élevé';

  @override
  String get z0440 =>
      'Variabilité de la fréquence cardiaque faible, signe d\'un état de stress important';

  @override
  String get z0441 => 'Réduire le stress';

  @override
  String get z0442 =>
      'Essayez la respiration profonde, le yoga ou la méditation pour soulager le stress';

  @override
  String get z0443 => 'Bonne gestion du stress';

  @override
  String get z0444 =>
      'Variabilité de la fréquence cardiaque satisfaisante, signe d\'une bonne gestion du stress';

  @override
  String get z0445 => 'Règles prolongées';

  @override
  String z0446(Object? p1) {
    return 'Vous êtes au jour $p1 de vos règles : consultez un médecin si cela dure trop longtemps';
  }

  @override
  String get z0447 => 'Prendre soin de soi pendant les règles';

  @override
  String get z0448 =>
      'Restez au chaud, évitez les efforts intenses et buvez de l\'eau tiède';

  @override
  String get z0449 => 'Cycle irrégulier';

  @override
  String z0450(Object? p1) {
    return 'Cycle actuel de $p1 jours, en dehors de la plage normale (21-35 jours)';
  }

  @override
  String z0451(Object? p1) {
    return '$p1 jours';
  }

  @override
  String get z0452 => '21-35 jours';

  @override
  String get z0453 => 'Check-in du jour';

  @override
  String get z0454 =>
      'Vous n\'avez pas encore confirmé que tout allait bien aujourd\'hui : touchez pour faire votre check-in et rassurer vos gardiens';

  @override
  String get z0455 => 'Faire mon check-in';

  @override
  String get z0456 =>
      'Données insuffisantes : il faut au moins 2 cycles enregistrés';

  @override
  String get z0457 => 'Données de cycle anormales';

  @override
  String z0458(Object? p1) {
    return 'Prévision basée sur $p1 cycles';
  }

  @override
  String get z0027 => 'Échec de la génération de l\'image';

  @override
  String get z0612 => 'Échec du décodage de l\'image';

  @override
  String get z0613 => 'Image du badge enregistrée dans la galerie';

  @override
  String z0614(Object? p1) {
    return 'Échec de l\'enregistrement : $p1';
  }

  @override
  String get z0615 => 'Check-in réussi ✓';

  @override
  String z0616(Object? p1) {
    return 'Vous veillez sur vous-même depuis $p1 jours d\'affilée';
  }

  @override
  String get z0617 => 'Restez';

  @override
  String get z0618 => 'à l\'écoute';

  @override
  String get z0619 => 'Scannez pour télécharger « Zaine »';

  @override
  String get z0620 =>
      'App de protection pour vivre seul(e)\nPour que ceux qui tiennent à vous sachent que tout va bien';

  @override
  String get z0621 => 'La version Android arrive bientôt\nRestez à l\'écoute';

  @override
  String z0622(Object? p1) {
    return 'Protégé(e) depuis $p1 jours';
  }

  @override
  String get z0623 => 'Enregistrer le badge';

  @override
  String z0624(Object? p1) {
    return '$p1 jours';
  }

  @override
  String get z0512 => 'Aucun message';

  @override
  String get z0513 => 'Envoyez votre premier message ~';

  @override
  String get z0514 => 'Envoi du message...';

  @override
  String z0515(Object? p1) {
    return '$p1 a envoyé un émoji';
  }

  @override
  String get z0516 => 'Succès débloqué';

  @override
  String get z0517 => 'Touchez pour voir les détails';

  @override
  String get z0518 => 'La personne protégée a fait son check-in';

  @override
  String get z0519 => 'Félicitations !';

  @override
  String get z0859 => 'Réussites de protection';

  @override
  String get z0860 => 'Tout';

  @override
  String get z0861 => 'Bienveillance';

  @override
  String get z0862 => 'Jalons';

  @override
  String z0863(Object? p1, Object? p2) {
    return '$p1 / $p2 débloqués';
  }

  @override
  String get z0864 => 'Commencez votre parcours de protection !';

  @override
  String get z0865 => 'Continuez comme ça !';

  @override
  String get z0866 => 'Beau travail !';

  @override
  String get z0867 => 'Vous approchez du but !';

  @override
  String get z0868 => 'Bravo ! Tout est débloqué !';

  @override
  String get z0869 => 'Débloqué';

  @override
  String z0870(Object? p1) {
    return 'Débloqué le $p1';
  }

  @override
  String get z0871 => 'Succès débloqué !';

  @override
  String get z0872 => 'Bravo !';

  @override
  String get z0052 => 'Roi gardien à vie';

  @override
  String get z0053 => '5 ans et plus : veiller est devenu une habitude';

  @override
  String get z0054 => 'Légende des 1400';

  @override
  String get z0055 => 'Près de 4 ans : la légende ne s\'éteint jamais';

  @override
  String get z0056 => 'Roi à la triple couronne';

  @override
  String get z0057 => '3 ans et plus : l\'allure d\'un roi';

  @override
  String get z0058 => 'Légende à la double couronne';

  @override
  String get z0059 => 'Près de 3 ans : la légende continue';

  @override
  String get z0060 => 'Diamant de la protection';

  @override
  String get z0061 => '2 ans et plus : vous êtes le gardien le plus fiable';

  @override
  String get z0062 => 'Roi à la double couronne';

  @override
  String get z0063 => 'Près de 2 ans : la gloire en double';

  @override
  String get z0064 => 'Garde au double diamant';

  @override
  String get z0065 => 'Près de 2 ans : les diamants brillent';

  @override
  String get z0066 => 'Champion de l\'année';

  @override
  String get z0067 => 'Près d\'un an et demi : un cœur de champion';

  @override
  String get z0068 => 'Flamme de l\'année';

  @override
  String get z0069 => '1 an et plus : votre persévérance force le respect';

  @override
  String get z0070 => 'Roi des 300';

  @override
  String get z0071 => 'Près d\'un an : la voie royale';

  @override
  String get z0072 => 'Garde doré';

  @override
  String get z0073 => '250 jours et plus : la qualité de l\'or';

  @override
  String get z0074 => 'Gemme de la protection';

  @override
  String get z0075 => '200 jours et plus : une gemme éclatante';

  @override
  String get z0076 => 'Garde argenté';

  @override
  String get z0077 => 'Plus de six mois : l\'éclat de l\'argent';

  @override
  String get z0078 => 'Garde de bronze';

  @override
  String get z0079 => 'Près de six mois : la ténacité du bronze';

  @override
  String get z0080 => 'Médaille de bronze';

  @override
  String get z0081 => '140 jours et plus : l\'honneur de la médaille';

  @override
  String get z0082 => 'Décoration du gardien';

  @override
  String get z0083 => '120 jours et plus : la décoration au revers';

  @override
  String get z0011 => 'Garde des cent jours';

  @override
  String get z0084 => '100 jours et plus : l\'habitude est prise';

  @override
  String get z0085 => 'Maître d\'art';

  @override
  String get z0086 => '95 jours et plus : l\'allure d\'un maître';

  @override
  String get z0087 => 'Éclat du trimestre';

  @override
  String get z0088 => 'Un trimestre : vous brillez de mille feux';

  @override
  String get z0089 => 'Star de la scène';

  @override
  String get z0090 => '85 jours et plus : une aura de star';

  @override
  String get z0091 => 'Vedette du cirque';

  @override
  String get z0092 => '80 jours et plus : la grâce d\'une vedette';

  @override
  String get z0093 => 'Expert du camping';

  @override
  String get z0094 => '75 jours et plus : la voie de l\'expertise';

  @override
  String get z0095 => 'Montagne enneigée majestueuse';

  @override
  String get z0096 => '70 jours et plus : majestueux comme une montagne';

  @override
  String get z0097 => 'Éruption volcanique';

  @override
  String get z0098 => '65 jours et plus : passionné comme le feu';

  @override
  String get z0099 => 'Flamme des deux mois';

  @override
  String get z0100 => 'Deux mois : la flamme continue de brûler';

  @override
  String get z0101 => 'Vagues en furie';

  @override
  String get z0102 => '55 jours et plus : une énergie qui ne tarit pas';

  @override
  String get z0103 => 'Tonnerre des cinquante';

  @override
  String get z0104 => '50 jours et plus : une force foudroyante';

  @override
  String get z0105 => 'Promenade dans les nuages';

  @override
  String get z0106 => '45 jours et plus : la tête dans les nuages';

  @override
  String get z0107 => 'Premier arc-en-ciel';

  @override
  String get z0108 => '40 jours et plus : un arc-en-ciel éclatant';

  @override
  String get z0109 => 'Garde du demi-mois';

  @override
  String get z0110 => '35 jours et plus : une demi-lune accomplie';

  @override
  String get z0012 => 'Étoile du mois';

  @override
  String get z0111 => 'Un mois : vous êtes un(e) véritable gardien(ne)';

  @override
  String get z0112 => 'Fruits en abondance';

  @override
  String get z0113 => '28 jours et plus : une récolte généreuse';

  @override
  String get z0114 => 'Feuilles d\'automne paisibles';

  @override
  String get z0115 => '26 jours et plus : une quiétude intacte';

  @override
  String get z0116 => 'Érables flamboyants';

  @override
  String get z0117 => '24 jours et plus : l\'érable au rouge le plus vif';

  @override
  String get z0118 => 'Arbres verdoyants';

  @override
  String get z0119 => '22 jours et plus : une ombre bienfaisante';

  @override
  String get z0120 => 'Pin bien droit';

  @override
  String get z0121 => '20 jours et plus : droit comme un pin';

  @override
  String get z0122 => 'Cactus';

  @override
  String get z0123 => '18 jours et plus : une ténacité inébranlable';

  @override
  String get z0124 => 'Palmier altier';

  @override
  String get z0125 => '16 jours et plus : la stature d\'un pin';

  @override
  String get z0126 => 'Éclosion de la quinzaine';

  @override
  String get z0127 => 'Deux semaines : vous éclosez en beauté';

  @override
  String get z0128 => 'Première rose';

  @override
  String get z0129 => '12 jours et plus : la première rose s\'épanouit';

  @override
  String get z0130 => 'Tourné(e) vers le soleil';

  @override
  String get z0131 => '10 jours et plus : vous poussez vers le soleil';

  @override
  String get z0132 => 'Marguerite en fleur';

  @override
  String get z0133 => '9 jours et plus : la marguerite s\'épanouit';

  @override
  String get z0134 => 'Premier cerisier en fleur';

  @override
  String get z0135 => '8 jours et plus : les cerisiers commencent à fleurir';

  @override
  String get z0136 => 'Étoile montante';

  @override
  String get z0137 =>
      'Une semaine : bien commencer, c\'est déjà la moitié du chemin';

  @override
  String get z0138 => 'Premiers talents';

  @override
  String get z0139 => '6 jours et plus : vos talents se révèlent';

  @override
  String get z0140 => 'Bouton prêt à éclore';

  @override
  String get z0141 => '5 jours et plus : le bouton est prêt à éclore';

  @override
  String get z0142 => 'Jeune pousse';

  @override
  String get z0143 => '4 jours et plus : la jeune pousse grandit';

  @override
  String get z0144 => 'Trèfle';

  @override
  String get z0145 => '3 jours : le trio chanceux';

  @override
  String get z0146 => 'Première pousse tendre';

  @override
  String get z0147 => '2 jours : la première pousse apparaît';

  @override
  String get z0148 => 'Graine de gardien';

  @override
  String get z0013 => 'Toute grande chose commence par un premier pas';

  @override
  String get z0149 => 'La persévérance compte plus que la perfection';

  @override
  String get z0150 =>
      'Veiller sur soi, c\'est le plus beau cadeau à offrir au monde';

  @override
  String get z0151 => 'Vous êtes plus fort(e) aujourd\'hui qu\'hier';

  @override
  String get z0152 =>
      'Vivre seul(e) sans se sentir seul(e) : quelqu\'un veille discrètement sur vous';

  @override
  String get z0153 => 'Vous êtes plus fort(e) que vous ne l\'imaginez';

  @override
  String get z0154 => 'Chaque jour est un nouveau départ';

  @override
  String get z0155 =>
      'Ne craignez pas d\'aller lentement, craignez de vous arrêter';

  @override
  String get z0156 => 'Vous méritez d\'être bien traité(e)';

  @override
  String get z0157 => 'Prenez soin de vous, et le monde s\'en portera mieux';

  @override
  String get z0158 => 'Votre persévérance est en train de tout changer';

  @override
  String get z0159 =>
      'Ne sous-estimez pas la personne que vous êtes aujourd\'hui';

  @override
  String get z0160 => 'Être en sécurité, c\'est la plus belle des nouvelles';

  @override
  String get z0161 =>
      'Soyez doux(ce) avec vous-même, vous avez aussi travaillé dur';

  @override
  String get z0162 =>
      'Un check-in prend une seconde, mais la sérénité dure toute la journée';

  @override
  String get z0163 => 'Votre existence compte en soi';

  @override
  String get z0164 => 'Prenez d\'abord soin de vous, puis du monde';

  @override
  String get z0165 => 'Aujourd\'hui encore, quelqu\'un tient à vous';

  @override
  String get z0166 => 'Votre façon de vivre pleinement est magnifique';

  @override
  String get z0167 => 'De petites habitudes, une grande force';

  @override
  String get z0168 => 'Aujourd\'hui aussi, soyez fier(ère) de vous';

  @override
  String get z0169 => 'Le mot le plus chaleureux du monde : « je suis là »';

  @override
  String get z0170 => 'Vous n\'êtes jamais seul(e)';

  @override
  String get z0171 => 'Chaque aujourd\'hui est la pierre angulaire de demain';

  @override
  String get z0172 => 'Dites-vous une chose : bravo pour aujourd\'hui';

  @override
  String get z0173 => 'Bien vivre aujourd\'hui, c\'est le meilleur demain';

  @override
  String get z0174 => 'Vous méritez la sérénité et le bonheur';

  @override
  String get z0175 => 'Aujourd\'hui aussi, n\'oubliez pas de sourire';

  @override
  String get z0176 =>
      'Veiller sur soi, c\'est veiller sur ceux qui vous aiment';

  @override
  String get z0177 =>
      'Vous traversez chaque épreuve : vous êtes vraiment formidable';

  @override
  String get z0178 =>
      'Une petite paresse hier ? Ce n\'est pas grave, on continue aujourd\'hui.';

  @override
  String get z0179 =>
      'Quelques jours sans vous voir. Comment allez-vous ? Revenir, c\'est l\'essentiel : continuons.';

  @override
  String get z0180 =>
      'Une semaine sans vous voir. À quoi travaillez-vous ces temps-ci ? Souvenez-vous, quelqu\'un vous attend.';

  @override
  String get z0181 =>
      'Presque quinze jours sans vous voir. Bon retour : quelqu\'un ici pensait à vous.';

  @override
  String get z0182 =>
      'Ça fait longtemps. Comment s\'est passé ce dernier mois ? Quoi qu\'il en soit, bienvenue chez vous.';

  @override
  String get z0183 =>
      'Vous voilà enfin de retour ! Où étiez-vous tout ce temps ? Vous nous avez manqué.';

  @override
  String get z0184 =>
      'Ça fait très longtemps. Merci de vous souvenir de cet endroit. Quelle que soit la durée de votre absence, la maison vous reste ouverte.';

  @override
  String get z0185 => 'Une semaine !';

  @override
  String get z0186 =>
      'Une semaine ! Une nouvelle habitude se met en place : vous êtes plus fort(e) que vous ne le pensez.';

  @override
  String get z0187 => 'Deux chiffres';

  @override
  String get z0188 =>
      'Check-in à deux chiffres atteint ! Continuez d\'avancer.';

  @override
  String get z0189 => '20 jours';

  @override
  String get z0190 =>
      '20 jours de persévérance : vous devenez discrètement plus fort(e).';

  @override
  String get z0191 =>
      '🎉 Un mois ! Félicitations, vous êtes « Étoile du mois » : veiller est devenu un réflexe quotidien.';

  @override
  String get z0192 => 'Un mois et demi';

  @override
  String get z0193 =>
      'Un mois et demi. Vous prouvez par vos actes que persévérer n\'est pas si difficile.';

  @override
  String get z0194 => 'Deux mois';

  @override
  String get z0195 =>
      '🔥 Deux mois ! Votre flamme de protection brûle de plus belle.';

  @override
  String get z0196 => 'Un trimestre';

  @override
  String get z0197 =>
      'Un trimestre. Vous avez traversé une saison entière : remarquable.';

  @override
  String get z0198 =>
      '⭐ Cent jours de protection ! Vous êtes votre propre héros. Cela mérite d\'être célébré.';

  @override
  String get z0199 => 'Six mois';

  @override
  String get z0200 =>
      'Six mois. Ces 180 jours de constance sont le plus beau cadeau que vous vous soyez fait.';

  @override
  String get z0201 => 'Un an';

  @override
  String get z0202 =>
      '👑 Un an ! Vous l\'avez fait. Veiller est devenu un instinct.';

  @override
  String z0203(Object? p1) {
    return 'Jalon de $p1 jours';
  }

  @override
  String z0204(Object? p1) {
    return 'Jour $p1 ! Chaque pas de votre persévérance crée un petit miracle.';
  }

  @override
  String get z0205 => 'Jour de l\'An';

  @override
  String get z0206 =>
      'Premier jour de la nouvelle année : commencez par ce check-in. Cette année encore, prenez bien soin de vous.';

  @override
  String get z0207 => 'Qingming (Fête des morts)';

  @override
  String get z0208 =>
      'Honneur aux défunts, et savourons le présent. Bien vivre est le plus bel hommage.';

  @override
  String get z0209 => 'Fête du Travail';

  @override
  String get z0210 =>
      'Un hommage à vous qui vivez pleinement. Aujourd\'hui, accordez-vous une pause.';

  @override
  String get z0211 => 'Fête des bateaux-dragons';

  @override
  String get z0212 =>
      'Bonne fête des bateaux-dragons. Nouez un cordon coloré, et avec lui votre bienveillance envers vous-même.';

  @override
  String get z0213 => 'Fête de la mi-automne';

  @override
  String get z0214 =>
      'La lune se lève sur la mer ; nous partageons cet instant malgré la distance. Vous n\'êtes pas seul(e).';

  @override
  String get z0215 => 'Fête nationale';

  @override
  String get z0216 =>
      'La fête emplit le pays, les montagnes s\'étendent au loin. N\'oubliez pas d\'être bon(ne) avec vous-même.';

  @override
  String get z0217 => 'Nouvel An chinois';

  @override
  String get z0218 =>
      'Bonne année ! Où que vous fêtiez, souvenez-vous que quelqu\'un pense toujours à vous.';

  @override
  String get z0219 => 'Réveillon du Nouvel An';

  @override
  String get z0220 =>
      'Le dernier check-in de l\'année. Vous avez bien travaillé cette année.';

  @override
  String get z0221 => 'Fête des lanternes';

  @override
  String get z0222 =>
      'Lanternes comme en plein jour, lune ronde et cœurs réunis. Puissent vos jours être chaleureux et lumineux.';

  @override
  String get z0223 => 'Longtaitou (le dragon lève la tête)';

  @override
  String get z0224 =>
      'Le deuxième jour du deuxième mois, le dragon lève la tête. Le printemps est là, et votre chance commence à se lever aussi.';

  @override
  String get z0225 => 'Qixi (Saint-Valentin chinoise)';

  @override
  String get z0226 =>
      'Ce soir, la Voie lactée scintille. Aimez-vous d\'abord, puis aimez les autres.';

  @override
  String get z0227 => 'Chongyang (Double Neuf)';

  @override
  String get z0228 =>
      'Grimpez haut pour voir loin, ciel haut et nuages légers. Peu importe l\'âge : l\'essentiel est de se mettre en marche.';

  @override
  String get z0229 => 'Petit froid';

  @override
  String get z0230 =>
      'Par grand froid, prendre soin de soi est la plus grande chaleur.';

  @override
  String get z0231 => 'Grand froid';

  @override
  String get z0232 =>
      'Le moment le plus froid de l\'année, et aussi le plus proche du printemps.';

  @override
  String get z0233 => 'Début du printemps';

  @override
  String get z0234 =>
      'Le printemps revient sur la terre. La graine dans votre cœur va germer.';

  @override
  String get z0235 => 'Pluie des eaux';

  @override
  String get z0236 =>
      'La bonne pluie connaît sa saison. Aujourd\'hui, pensez au parapluie, et pensez aussi à manger.';

  @override
  String get z0237 => 'Réveil des insectes';

  @override
  String get z0238 =>
      'Le tonnerre printanier gronde, toute chose renaît. L\'énergie en vous aussi devrait se réveiller.';

  @override
  String get z0239 => 'Équinoxe de printemps';

  @override
  String get z0240 =>
      'Jours et nuits d\'égale longueur, équilibre parfait. Aujourd\'hui, faites la paix avec vous-même.';

  @override
  String get z0241 => 'Qingming (terme solaire)';

  @override
  String get z0242 =>
      'Le printemps est doux et lumineux, tout pousse. Un bon jour pour sortir marcher.';

  @override
  String get z0243 => 'Pluie des grains';

  @override
  String get z0244 =>
      'La pluie fait naître les céréales. Semez l\'espoir et attendez la récolte.';

  @override
  String get z0245 => 'Début de l\'été';

  @override
  String get z0246 =>
      'L\'été est là : vivez pleinement, avec toute votre énergie.';

  @override
  String get z0247 => 'Petite abondance';

  @override
  String get z0248 =>
      'La juste mesure vaut mieux que la profusion. Rien ne doit être trop plein : le juste équilibre suffit.';

  @override
  String get z0249 => 'Grains en épis';

  @override
  String get z0250 =>
      'Saison des semailles : tous les efforts finiront par porter leurs fruits.';

  @override
  String get z0251 => 'Solstice d\'été';

  @override
  String get z0252 =>
      'Le jour le plus long de l\'année. Aujourd\'hui, aimez-vous un peu plus.';

  @override
  String get z0253 => 'Petite chaleur';

  @override
  String get z0254 =>
      'La chaleur monte. Un esprit calme apporte sa propre fraîcheur.';

  @override
  String get z0255 => 'Grande chaleur';

  @override
  String get z0256 =>
      'Canicule d\'été : pensez à vous offrir un verre d\'eau fraîche.';

  @override
  String get z0257 => 'Début de l\'automne';

  @override
  String get z0258 =>
      'Une feuille annonce l\'automne. Certaines choses, il faut savoir les laisser partir.';

  @override
  String get z0259 => 'Fin de la chaleur';

  @override
  String get z0260 =>
      'La chaleur recule, l\'automne s\'installe. Tout s\'améliore doucement.';

  @override
  String get z0261 => 'Rosée blanche';

  @override
  String get z0262 =>
      'La rosée blanche devient givre. Il fait plus frais : pensez à vous couvrir.';

  @override
  String get z0263 => 'Équinoxe d\'automne';

  @override
  String get z0264 =>
      'Partage équitable de l\'automne. La vie est moitié lumière, moitié sérénité.';

  @override
  String get z0265 => 'Rosée froide';

  @override
  String get z0266 =>
      'La rosée se refroidit. Si occupé(e) soyez-vous, n\'oubliez pas votre check-in.';

  @override
  String get z0267 => 'Descente du givre';

  @override
  String get z0268 =>
      'Le givre descend sur le monde. Dernier terme solaire de l\'automne : terminons-le en beauté.';

  @override
  String get z0269 => 'Début de l\'hiver';

  @override
  String get z0270 =>
      'L\'hiver est là. Pensez à garder une part de chaleur pour vous.';

  @override
  String get z0271 => 'Petite neige';

  @override
  String get z0272 =>
      'Une fine neige tombe. Puissiez-vous garder la lumière au cœur, sans craindre le froid.';

  @override
  String get z0273 => 'Grande neige';

  @override
  String get z0274 =>
      'La neige tombe dru. Dans les jours les plus froids, soyez votre propre soleil.';

  @override
  String get z0275 => 'Solstice d\'hiver';

  @override
  String get z0276 =>
      'Le solstice d\'hiver vaut un Nouvel An. Aujourd\'hui, pensez aux raviolis ou aux boulettes de riz gluant, et à votre check-in.';

  @override
  String get z0277 => 'Bon retour';

  @override
  String get z0776 => 'Mode développeur v2.0';

  @override
  String get z0777 => 'Mode d\'enregistrement promotionnel 3D';

  @override
  String get z0778 =>
      'Lance le spectacle d\'animation cinématographique, pour enregistrer une vidéo promotionnelle';

  @override
  String get z0779 => 'Réinitialiser le check-in du jour';

  @override
  String get z0780 =>
      'Efface le check-in d\'aujourd\'hui pour pouvoir le refaire';

  @override
  String get z0781 => 'Revenir à l\'état initial de 3 cartes';

  @override
  String get z0782 => 'Essai ↔ Zaine Smart';

  @override
  String get z0783 =>
      'Tester la rétrogradation automatique vers l\'essai après expiration de Zaine Smart';

  @override
  String get z0032 => 'Diagnostic de géocodage inverse';

  @override
  String get z0784 =>
      'Voir la source de l\'adresse (Amap/système) et le code d\'erreur';

  @override
  String get z0033 => 'Test Apple Watch';

  @override
  String get z0785 =>
      'Voir le signal de la Watch et déclencher un check-in silencieux';

  @override
  String get z0034 => 'Diagnostic HealthKit';

  @override
  String get z0786 =>
      'Voir l\'autorisation, les erreurs et la dernière lecture, et lancer une lecture en un geste';

  @override
  String get z0787 => 'Exporter la mémoire de travail / Changer de compte';

  @override
  String get z0788 =>
      'Exporter les données de débogage de cet appareil (sans token) et se déconnecter';

  @override
  String z0789(Object? p1) {
    return 'Source : $p1';
  }

  @override
  String z0790(Object? p1) {
    return 'Heure : $p1';
  }

  @override
  String z0791(Object? p1) {
    return 'Adresse : $p1';
  }

  @override
  String z0792(Object? p1) {
    return 'Info Amap : $p1';
  }

  @override
  String z0793(Object? p1) {
    return 'Code info Amap : $p1';
  }

  @override
  String get z0794 => 'Informations de diagnostic copiées';

  @override
  String z0795(Object? p1) {
    return 'Dernière action Watch : $p1';
  }

  @override
  String z0796(Object? p1) {
    return 'Dernière heure Watch : $p1';
  }

  @override
  String get z0797 =>
      'Astuce : la lecture des données de santé ne dépend pas de l\'app Watch ; les données de port de l\'Apple Watch sont automatiquement écrites dans Santé sur l\'iPhone.';

  @override
  String get z0798 =>
      'Signal de check-in Watch écrit (pending_watch_checkin=true)';

  @override
  String get z0799 => 'Simuler un signal';

  @override
  String get z0800 => 'Déclencher un check-in silencieux';

  @override
  String z0801(Object? p1) {
    return 'Dernière autorisation : $p1';
  }

  @override
  String z0802(Object? p1) {
    return 'Heure d\'autorisation : $p1';
  }

  @override
  String z0803(Object? p1) {
    return 'Erreur d\'autorisation : $p1';
  }

  @override
  String z0804(Object? p1) {
    return 'Nombre de données lues récemment : $p1';
  }

  @override
  String z0805(Object? p1) {
    return 'Heure de lecture : $p1';
  }

  @override
  String z0806(Object? p1) {
    return 'Erreur de lecture : $p1';
  }

  @override
  String z0807(Object? p1) {
    return 'Nombre par type : $p1';
  }

  @override
  String z0808(Object? p1) {
    return 'Erreurs par type : $p1';
  }

  @override
  String get z0809 => 'Réautoriser';

  @override
  String get z0810 => 'Lancer la lecture';

  @override
  String get z0811 => 'Exporter la mémoire de travail';

  @override
  String get z0812 => 'Mémoire de travail copiée (sans token)';

  @override
  String get z0813 => 'Jour 1';

  @override
  String get z0814 => 'Jour 6';

  @override
  String get z0815 => 'Jour 7';

  @override
  String get z0816 => 'Jour 29';

  @override
  String get z0817 => 'Jour 30';

  @override
  String get z0818 => 'Jour 99';

  @override
  String get z0819 => 'Jour 100';

  @override
  String get z0820 => 'Jour 364';

  @override
  String get z0821 => 'Jour 365';

  @override
  String get z0822 => 'Jour 1825';

  @override
  String get z0823 =>
      'Définissez le nombre de jours de check-in consécutifs, puis touchez « Simuler un check-in ».';

  @override
  String get z0824 => 'Jours de check-in consécutifs';

  @override
  String get z0825 => 'Saisissez un nombre de jours entre 1 et 1825';

  @override
  String get z0826 => 'Sélection rapide :';

  @override
  String get z0827 =>
      'Veuillez saisir un nombre de jours valide entre 1 et 1825';

  @override
  String get z0828 => 'Simuler un check-in';

  @override
  String z0829(Object? p1) {
    return 'Simulation de $p1 jours de check-in consécutifs ✓';
  }

  @override
  String z0830(Object? p1) {
    return 'Échec de l\'affichage de la fenêtre : $p1';
  }

  @override
  String get z0831 => 'Réinitialiser le check-in';

  @override
  String get z0832 =>
      'Cela effacera le check-in d\'aujourd\'hui et vous pourrez le refaire.';

  @override
  String get z0833 => 'La série de jours consécutifs ne sera pas affectée.';

  @override
  String get z0834 => 'Check-in du jour réinitialisé ✓';

  @override
  String get z0835 =>
      'Cela réinitialisera les cartes de protection à leur état initial :';

  @override
  String get z0836 =>
      '• Quota backend réinitialisé à 3 cartes (validité 30 jours)';

  @override
  String get z0837 =>
      '• Effacement de toutes les données de cartes de protection en cache local';

  @override
  String get z0838 => '• Réinitialisation de la date du premier envoi';

  @override
  String get z0839 =>
      'Les cartes déjà émises côté backend ne sont pas affectées et restent activables';

  @override
  String get z0840 =>
      'Cartes de protection réinitialisées ✓ (3 cartes, valables 30 jours)';

  @override
  String get z0841 =>
      'Cartes de protection locales réinitialisées ✓ (backend non connecté, non réinitialisé)';

  @override
  String get z0842 =>
      'Veuillez d\'abord passer à Zaine Smart, puis tester la rétrogradation';

  @override
  String get z0843 => 'Simuler l\'expiration de l\'abonnement';

  @override
  String get z0844 =>
      'Simuler la rétrogradation automatique vers l\'essai après expiration de Zaine Smart :';

  @override
  String get z0845 => '• Limite d\'appel d\'urgence rapide : 3 → 1';

  @override
  String get z0846 => '• Limite de contacts : 10 → 5';

  @override
  String get z0847 =>
      '• Les contacts au-delà de la limite affichent une icône de verrou';

  @override
  String get z0848 => '• Les données des contacts déjà ajoutés sont conservées';

  @override
  String get z0035 =>
      '⚠️ Réservé aux tests de développement, n\'affecte pas les données backend';

  @override
  String get z0849 => 'Rétrogradation simulée → Essai ✓';

  @override
  String get z0850 => 'Simuler l\'expiration';

  @override
  String get z0851 => 'Essai (gratuit)';

  @override
  String get z0852 => 'Zaine Smart (9 ¥/mois)';

  @override
  String get z0853 =>
      'Appel d\'urgence rapide : 1 contact · jusqu\'à 5 contacts';

  @override
  String get z0854 =>
      'Appel d\'urgence rapide : 3 contacts · jusqu\'à 10 contacts';

  @override
  String z0855(Object? p1) {
    return 'Actuel : $p1';
  }

  @override
  String z0856(Object? p1) {
    return 'Passer à : $p1';
  }

  @override
  String z0857(Object? p1) {
    return 'Passé à $p1 ✓';
  }

  @override
  String get z0858 => 'Confirmer le changement';

  @override
  String get z0326 => 'Dans la zone sécurisée';

  @override
  String get z0327 => 'Sorti(e)';

  @override
  String get z0328 => 'Non vérifié';

  @override
  String get z0329 => 'Alerte de zone sécurisée';

  @override
  String get z0330 => 'Alerte à la sortie de la zone sécurisée';

  @override
  String z0331(Object? p1) {
    return 'Vous avez quitté la zone sécurisée $p1';
  }

  @override
  String z0332(Object? p1) {
    return 'Vous avez quitté la zone sécurisée « $p1 »';
  }

  @override
  String get z0279 =>
      'Vos parents attendent tard votre message rassurant, votre moitié s\'inquiète de vos trajets en solitaire, votre enfant espère vous voir rentrer tôt.';

  @override
  String get z0280 =>
      'Zaine, ce n\'est pas qu\'une app : c\'est un fil de protection toujours actif entre vous et ceux qui tiennent à vous.';

  @override
  String get z0281 => '• Nom de l\'abonnement : Zaine Smart\n';

  @override
  String z0282(Object? p1) {
    return '• Durée de l\'abonnement : $p1\n';
  }

  @override
  String z0283(Object? p1) {
    return '• Prix de l\'abonnement : $p1\n';
  }

  @override
  String get z0284 =>
      '• Renouvellement automatique : prélèvement automatique 24 heures avant la fin du cycle de facturation en cours\n';

  @override
  String get z0285 =>
      '• Résiliation : possible à tout moment dans les réglages de l\'identifiant Apple ; la période en cours reste active après résiliation';

  @override
  String z0765(Object? p1) {
    return 'Aucune donnée $p1';
  }

  @override
  String get z0766 =>
      'Consultable après avoir porté une Apple Watch et activé l\'accès à la santé';

  @override
  String z0767(Object? p1) {
    return 'Tendance des $p1 derniers jours';
  }

  @override
  String get z0768 => 'Actuel';

  @override
  String get z0769 => 'Moyenne';

  @override
  String get z0770 => 'Maximum';

  @override
  String get z0295 =>
      '\n      CREATE TABLE checkin_records (\n        id INTEGER PRIMARY KEY AUTOINCREMENT,\n        checkin_date TEXT NOT NULL,      -- date de check-in (YYYY-MM-DD)\n        checkin_time TEXT NOT NULL,      -- heure de check-in (HH:MM:SS)\n        timestamp INTEGER NOT NULL,       -- horodatage Unix (millisecondes)\n        created_at TEXT DEFAULT CURRENT_TIMESTAMP\n      )\n    ';

  @override
  String get z0296 =>
      '\n      CREATE TABLE contacts (\n        id INTEGER PRIMARY KEY AUTOINCREMENT,\n        server_id TEXT,                   -- ID renvoyé par le serveur (peut être vide, contact local)\n        name TEXT NOT NULL,\n        phone TEXT NOT NULL,\n        relation TEXT,                    -- lien : famille/ami/collègue, etc.\n        avatar_path TEXT,                 -- chemin local de l\'avatar\n        is_local INTEGER DEFAULT 0,       -- 1=contact local, 0=synchronisé serveur\n        is_emergency INTEGER DEFAULT 0,   -- 1=contact d\'urgence\n        sort_order INTEGER DEFAULT 0,     -- poids de tri\n        created_at TEXT DEFAULT CURRENT_TIMESTAMP,\n        updated_at TEXT DEFAULT CURRENT_TIMESTAMP\n      )\n    ';

  @override
  String get z0297 =>
      '\n      CREATE TABLE health_cache (\n        id INTEGER PRIMARY KEY AUTOINCREMENT,\n        data_type TEXT NOT NULL,          -- type de données : steps/heart_rate/distance\n        value REAL NOT NULL,              -- valeur\n        unit TEXT,                        -- unité\n        date TEXT NOT NULL,               -- date (YYYY-MM-DD)\n        timestamp INTEGER NOT NULL,       -- horodatage d\'enregistrement\n        source TEXT,                      -- source : HealthKit/manuel\n        UNIQUE(data_type, date) ON CONFLICT REPLACE\n      )\n    ';

  @override
  String get z0298 =>
      '\n      CREATE TABLE notification_history (\n        id INTEGER PRIMARY KEY AUTOINCREMENT,\n        type TEXT NOT NULL,               -- type : sos/checkin/reminder\n        recipient TEXT,                   -- destinataire\n        content TEXT,                     -- résumé du contenu\n        status TEXT,                      -- état : sent/failed/pending\n        sent_at TEXT DEFAULT CURRENT_TIMESTAMP\n      )\n    ';

  @override
  String get z0299 =>
      '\n      CREATE TABLE location_history (\n        id INTEGER PRIMARY KEY AUTOINCREMENT,\n        latitude REAL NOT NULL,\n        longitude REAL NOT NULL,\n        address TEXT,                     -- adresse géocodée inversée\n        accuracy REAL,                    -- précision (mètres)\n        trigger_reason TEXT,              -- motif : sos/checkin/manual\n        created_at TEXT DEFAULT CURRENT_TIMESTAMP\n      )\n    ';

  @override
  String get z0036 => 'Accueil';

  @override
  String get z0037 => 'Cercle';

  @override
  String get z0038 => 'Moi';

  @override
  String get z0461 => 'Obtention de la position...';

  @override
  String get z0462 => 'Position actuelle';

  @override
  String get z0463 => 'Échec de l\'obtention de la position';

  @override
  String get z0464 => 'Touchez pour actualiser et réessayer';

  @override
  String get z0745 => 'Série de check-ins';

  @override
  String z0746(Object? p1) {
    return '$p1 jours';
  }

  @override
  String z0747(Object? p1) {
    return '$p1 jours';
  }

  @override
  String get z0748 => 'Progression de la semaine';

  @override
  String z0898(Object? p1) {
    return 'Protection prête · $p1 jours de protection continue';
  }

  @override
  String get z0899 =>
      'Veuillez compléter votre profil de santé pour activer la protection';

  @override
  String z0900(Object? p1) {
    return ' · $p1 membres du cercle';
  }

  @override
  String z0901(Object? p1) {
    return ' · $p1 gardiens';
  }

  @override
  String get z0625 => 'Terminé ✓';

  @override
  String get z0626 => '🔒 Veuillez d\'abord terminer l\'étape précédente';

  @override
  String get z0286 => 'Vraiment en attente de déblocage';

  @override
  String z0287(
      Object? p1, Object? p2, Object? p3, Object? p4, Object? p5, Object? p6) {
    return '  Carte[$p1] id=$p2 status=$p3 (type:$p4) receiver=$p5 code=$p6...';
  }

  @override
  String z0288(Object? p1, Object? p2) {
    return '  ⚠️ Carte écartée par le filtre après envoi : status=$p1 is_free=$p2';
  }

  @override
  String z0289(Object? p1) {
    return '$p1, je t\'ai envoyé une carte de protection sur « Zaine », pas encore activée ~\n\n';
  }

  @override
  String get z0290 =>
      'Après avoir téléchargé l\'app et créé un compte, nous pourrons nous signaler mutuellement que tout va bien et nous joindre immédiatement en cas de souci.\n\n';

  @override
  String z0291(Object? p1) {
    return 'Touche le lien ci-dessous pour activer la relation de protection :\n$p1';
  }

  @override
  String get z0300 =>
      'L\'autorisation de localisation n\'est pas activée. Veuillez d\'abord l\'activer depuis la page d\'aide';

  @override
  String get z0301 =>
      'Le service de localisation n\'est pas activé. Veuillez l\'activer dans les réglages du système';

  @override
  String get z0302 =>
      'Échec de l\'obtention de la position. Veuillez indiquer votre position manuellement';

  @override
  String get z0323 =>
      'Confirmation automatique par délai dépassé — gardien prévenu';

  @override
  String get z0324 =>
      'L\'utilisateur a confirmé qu\'il s\'agissait d\'une fausse alerte';

  @override
  String get z0325 =>
      'L\'utilisateur a confirmé avoir besoin d\'aide — gardien prévenu';

  @override
  String get z0522 => 'Protection réussie 🎉';

  @override
  String get z0523 => 'Ouvrez votre cadeau de protection';

  @override
  String get z0524 => 'est devenu votre gardien';

  @override
  String z0762(Object? p1) {
    return '$p1 souhaite vérifier que tout va bien pour vous';
  }

  @override
  String get z0763 => 'Touchez le bouton ci-dessous pour le/la rassurer';

  @override
  String get z0764 => 'Tout va bien';

  @override
  String get z0880 => 'Aucun contact d\'urgence';

  @override
  String get z0881 =>
      'Ajoutez au moins un contact d\'urgence\npour garantir le déclenchement de l\'aide';

  @override
  String get z0882 =>
      'Vos contacts d\'urgence recevront votre position et vos informations de santé en cas d\'appel à l\'aide\nFaites glisser pour ajuster l\'ordre de priorité';

  @override
  String get z0039 => 'Copié : allez le coller dans WeChat pour l\'envoyer 💬';

  @override
  String get z0040 => 'Ouvrir WeChat';

  @override
  String z0321(Object? p1) {
    return '($p1)';
  }

  @override
  String get z0322 => 'Non enregistré';

  @override
  String get z0520 => 'Touchez pour envoyer l\'appel d\'urgence';

  @override
  String get z0521 => 'Veuillez d\'abord compléter votre profil de santé';

  @override
  String get z0664 => 'Proches et amis';

  @override
  String get z0665 => 'Modifier';

  @override
  String get z0760 => 'Votre attention, enfin partagée.';

  @override
  String get z0761 =>
      'Quand vous rentrez chez vous en sécurité, ceux qui comptent le plus pour vous le savent immédiatement.';

  @override
  String get z0278 => 'Zaine';

  @override
  String z0292(Object? p1, Object? p2) {
    return 'Ancienne relation=$p1, nouvelle relation=$p2';
  }

  @override
  String get z0293 => 'Touche sans réaction';

  @override
  String z0294(Object? p1, Object? p2, Object? p3) {
    return '$p1 @ $p2:$p3';
  }

  @override
  String z0459(Object? p1) {
    return 'Échec de la connexion Apple : $p1';
  }

  @override
  String get z0460 => 'Zone sécurisée';

  @override
  String get z0749 => '· Zaine · Carte de protection ·';

  @override
  String z0750(Object? p1) {
    return 'À $p1';
  }

  @override
  String get z0751 => 'Comme si je vous voyais en personne';

  @override
  String get z0752 => 'Scannez pour recevoir votre protection';

  @override
  String get z0753 => 'Zaine · Vous avez reçu un tendre message';

  @override
  String get z0754 =>
      'Échec du scan ? Saisissez ce code dans l\'app pour l\'associer';

  @override
  String z0755(Object? p1) {
    return '$p1 personnes ont rejoint le cercle de gardiens';
  }

  @override
  String get z0756 => '· Zaine · Protection établie ·';

  @override
  String z0757(Object? p1) {
    return '$p1 souhaite veiller sur vous';
  }

  @override
  String get z0758 =>
      'À partir d\'aujourd\'hui, vous recevrez mutuellement des rappels de check-in quotidiens';

  @override
  String get z0759 =>
      'Pour que ceux qui tiennent à vous sachent que tout va bien 💌';

  @override
  String z0701(Object? p1) {
    return 'Envoyer à $p1';
  }

  @override
  String get z0702 => 'Émotion';

  @override
  String get z0703 => 'Nature';

  @override
  String get z0704 => 'Action';

  @override
  String get z0705 => 'Social';

  @override
  String z0706(Object? p1) {
    return '$p1 vous l\'offre';
  }

  @override
  String get z0041 => 'Printemps';

  @override
  String get z0042 => 'Été';

  @override
  String get z0043 => 'Automne';

  @override
  String get z0044 => 'Hiver';

  @override
  String get z0045 => 'Bonjour';

  @override
  String get z0046 => 'Bon après-midi';

  @override
  String get z0047 => 'Bonne nuit';

  @override
  String z0048(Object? p1) {
    return '$p1, le printemps est en fleurs';
  }

  @override
  String z0049(Object? p1) {
    return '$p1, un été tout en fraîcheur';
  }

  @override
  String z0050(Object? p1) {
    return '$p1, un air d\'automne limpide';
  }

  @override
  String z0051(Object? p1) {
    return '$p1, un hiver tout en chaleur';
  }

  @override
  String get z0902 => 'Je vais bien';

  @override
  String get z0903 => 'Faire mon check-in';

  @override
  String get z0904 => 'Besoin d\'aide';

  @override
  String get z0905 =>
      'Confirmer l\'envoi d\'une alerte d\'aide à vos gardiens ? Ils vous contacteront dès que possible.';

  @override
  String get z0906 => 'Prévenir les gardiens';

  @override
  String get z0907 => 'Gardiens prévenus';

  @override
  String get z0908 => 'Confirmation de sécurité en cours';

  @override
  String get z0909 => 'Sécurité confirmée';

  @override
  String get z0910 => 'Contacté';

  @override
  String get z0911 => 'Aucune demande à traiter';

  @override
  String get z0912 => 'Marqué comme traité';

  @override
  String get z0913 => 'Échec du marquage, veuillez réessayer';

  @override
  String get z0914 => 'L\'autre personne verra votre statut dès votre réponse';

  @override
  String get z0915 => 'Dites quelque chose… (facultatif, 100 caractères max)';

  @override
  String get z0916 => 'Le message n\'est envoyé qu\'à vos gardiens';

  @override
  String get z0925 => 'Ajouter un mot (10 caractères max)';

  @override
  String z0926(Object? p1, Object? p2) {
    return '$p1（$p2）';
  }

  @override
  String get z0917 => 'Message';

  @override
  String get z0918 => 'Signaler que tout va bien';

  @override
  String get z0919 => 'Je viens de rentrer';

  @override
  String get z0920 => 'Je viens de finir le travail';

  @override
  String get z0921 => 'Je viens de manger';

  @override
  String get z0922 => 'Je vais me coucher';

  @override
  String get z0923 => 'Choisir un statut (facultatif)';

  @override
  String get z0924 => 'Statut';

  @override
  String get z1000 => 'Développer';

  @override
  String get z1001 => 'Réduire';

  @override
  String get homeArrivalTitle => 'Rappel d\'arrivée à la maison';

  @override
  String get homeArrivalDesc =>
      'Dès votre retour, rassurez ceux qui tiennent à vous';

  @override
  String get homeArrivalEnable => 'Activer le rappel d\'arrivée';

  @override
  String get homeArrivalModeBNotify => 'Prévenir aussi vos gardiens';

  @override
  String get homeArrivalModeBDetail =>
      'Activé : vos gardiens reçoivent une notification « bien arrivé(e) » dès votre retour ; désactivé : seul un rappel local vous invite à faire votre check-in.';

  @override
  String get homeArrivalSetHome => 'Définir la position du domicile';

  @override
  String get homeArrivalUseCurrent =>
      'Utiliser la position actuelle comme domicile';

  @override
  String get homeArrivalHomeSet => 'Domicile défini';

  @override
  String get homeArrivalHomeNotSet => 'Position du domicile non définie';

  @override
  String get homeArrivalNeedLocationPerm =>
      'L\'arrivée à la maison nécessite l\'accès « Toujours » à la localisation pour détecter votre arrivée en arrière-plan';

  @override
  String get homeArrivalSetHomeHint =>
      'Pensez à définir d\'abord la position du domicile (un geste avec la position actuelle)';

  @override
  String get homeArrivalSetHomeFailed => 'Échec de la définition du domicile';

  @override
  String get homeArrivalLocalTitle => 'Vous êtes arrivé(e) 🏠';

  @override
  String get homeArrivalLocalBody =>
      'Pensez à faire votre check-in pour rassurer ceux qui veillent sur vous.';

  @override
  String get homeArrivalNewUserTitle => 'Activer le rappel d\'arrivée ?';

  @override
  String get homeArrivalNewUserBody =>
      'À votre retour, recevez automatiquement un rappel de check-in, ou faites savoir à vos gardiens que vous êtes bien arrivé(e).';

  @override
  String get homeArrivalNewUserEnable => 'Activer';

  @override
  String get homeArrivalNewUserLater => 'Plus tard';

  @override
  String get homeArrivalLocationFailed =>
      'Échec de l\'obtention de la position, vérifiez l\'autorisation de localisation et réessayez';

  @override
  String get homeArrivalPickOnMap => 'Choisir le domicile sur la carte';

  @override
  String get homeArrivalNeedAlways =>
      'L\'arrivée à la maison nécessite l\'accès « Toujours » à la localisation pour prévenir vos proches en arrière-plan. Touchez « Activer » ci-dessous et choisissez « Toujours » dans la fenêtre système. Zaine ne suit jamais votre position en continu : elle n\'est lue qu\'une fois pour le SOS et une fois à votre arrivée.';

  @override
  String get homeArrivalGoSettings => 'Activer';

  @override
  String get homeArrivalAlwaysPrompt =>
      'Choisissez « Toujours » dans la fenêtre pour que vos proches soient prévenus à votre arrivée. Zaine ne suit jamais votre position en continu : elle n\'est lue qu\'une fois pour le SOS et une fois à votre arrivée.';

  @override
  String get homeArrivalAlwaysGranted =>
      '« Toujours » activé — arrivée à la maison active 🏠';

  @override
  String get s1196 =>
      'Échec de la génération du code de gardien, veuillez réessayer plus tard';

  @override
  String get s1197 => 'Erreur réseau, veuillez réessayer plus tard';

  @override
  String get s1198 => 'Code de gardien copié';

  @override
  String get s1199 => 'Échec du partage, veuillez réessayer';

  @override
  String get s1200 => 'Réessayer';

  @override
  String get s1201 => 'Copier le code de gardien';

  @override
  String get s1202 =>
      'Montrez ce code de gardien au proche que vous souhaitez protéger. Une fois qu\'il l\'a saisi et confirmé dans la page « Saisir le code de gardien » de l\'app, la relation de protection est établie.';

  @override
  String get s1203 =>
      'Une fois la relation établie, vous ne pourrez obtenir sa position que s\'il déclenche lui-même un appel à l\'aide ; vous pouvez mettre fin à la relation à tout moment depuis la liste des gardiens.';

  @override
  String get s1204 =>
      'Vous avez refusé : aucune relation de protection n\'a été établie';

  @override
  String get s1205 => 'Scanner le code de gardien de l\'autre personne';

  @override
  String s1206(Object senderName) {
    return '$senderName est désormais votre gardien';
  }

  @override
  String get s1207 =>
      'Impossible de lire un code de gardien dans l\'image. Veuillez le saisir manuellement ou choisir une autre image';

  @override
  String get s1208 => 'Scanner le code de gardien';

  @override
  String get s1209 =>
      'Placez le code de gardien / QR code présenté dans le cadre';

  @override
  String get s1215 => 'Sommeil';

  @override
  String get s1216 => 'Apnée du sommeil';

  @override
  String s1217(Object p1) {
    return '$p1 fois ces 30 derniers jours';
  }

  @override
  String s1218(Object t) {
    return '· Réponse de $t';
  }

  @override
  String get s1219 => 'Diagnostic géofence (débogage)';

  @override
  String get s1220 =>
      'Voir l\'autorisation de localisation / l\'enregistrement géofence / les déclenchements récents';

  @override
  String get s1221 => 'Informations sur la position';

  @override
  String get s1222 =>
      'Dans Zaine, vos informations de position sont utilisées selon les principes suivants :';

  @override
  String get s1223 =>
      '• Votre position n\'est envoyée à vos gardiens / contacts d\'urgence désignés que lorsque vous déclenchez activement un SOS ;';

  @override
  String get s1224 =>
      '• Nous n\'accédons à votre position qu\'au moment où vous demandez de l\'aide, puis arrêtons immédiatement — aucun suivi en arrière-plan ni consultation permanente ;';

  @override
  String get s1225 =>
      '• Nous ne collectons ni n\'accédons à votre position lorsque l\'application n\'est pas utilisée ;';

  @override
  String get s1226 =>
      '• Un lien de gardiennage n\'est établi qu\'avec votre consentement séparé ;';

  @override
  String get s1227 =>
      '• Vous pouvez retirer un gardien à tout moment ; l\'accès à la position s\'arrête immédiatement, sans consentement de l\'autre partie.';

  @override
  String get s1228 => 'Compris';

  @override
  String get s1229 =>
      'Votre position n\'est accessible que lorsque vous demandez activement de l\'aide';

  @override
  String get s1230 => 'Faites savoir à vos proches que vous allez bien';

  @override
  String get s1231 => 'Zaine';

  @override
  String get s1232 => 'Confirmer le lien de gardiennage';

  @override
  String s1233(Object p1) {
    return '$p1 souhaite devenir votre gardien.\n\nAprès que vous ayez demandé de l\'aide activement, il pourra voir votre position actuelle.\n\nVeuillez confirmer que vous comprenez et acceptez ce partage d\'informations.';
  }

  @override
  String get s1234 => 'Refuser';

  @override
  String get s1235 => 'Accepter et lier';

  @override
  String get s1236 => 'Impossible de lier le code de gardiennage';

  @override
  String get s1237 =>
      'Le code de gardiennage est invalide ou expiré. Vous pouvez le saisir à nouveau dans Moi → Saisir le code de gardiennage.';

  @override
  String get s1238 => 'OK';

  @override
  String get s1239 => 'Cartes de gardiennage';

  @override
  String get s1240 =>
      'Les cartes de gardiennage ne sont pas disponibles dans votre région.\nPour établir un lien avec un proche, montrez votre code de gardiennage dans Moi et demandez-lui de le saisir dans Saisir le code.';

  @override
  String s1241(Object p1) {
    return 'Se terminant par $p1';
  }

  @override
  String get s1242 => 'Inconnu';

  @override
  String get s1243 => 'Non défini';

  @override
  String s1244(Object p1) {
    return '$p1 ans';
  }

  @override
  String get s1245 => 'l\'autre partie';

  @override
  String get s1246 => 'Vérifiez votre connexion et réessayez';

  @override
  String get s1247 => 'Veuillez réessayer plus tard';

  @override
  String get s1248 => '✓ Enregistré';

  @override
  String get s1249 => 'Pas encore enregistré';

  @override
  String get s1250 => 'Nouvelle tentative dans 5 s';

  @override
  String get s1251 => 'Toujours non associé après nouvel essai';

  @override
  String get s1252 => 'Zone sûre';

  @override
  String get s1253 => 'Erreur inconnue';

  @override
  String s1254(Object p1) {
    return ', $p1 restant(s)';
  }

  @override
  String get s1255 =>
      'Vous avez refusé ; aucun lien de gardiennage n\'a été créé';

  @override
  String get s1256 => 'id=3 (rappel système)';

  @override
  String get s1257 => '(rappel système désactivé)';

  @override
  String get s1258 =>
      'Vous êtes déjà membre Smart — inutile de racheter. Merci pour votre soutien !';

  @override
  String get z1002 => 'Une année entière de sérénité, enfin assurée.';

  @override
  String get z1003 =>
      '365 jours — chaque fois que vous rentrez en sécurité, ceux qui comptent le plus pour vous le savent.';

  @override
  String get z1004 => 'Enregistrer la carte';

  @override
  String get z1005 => 'Carte enregistrée dans Photos';

  @override
  String get z1006 => 'Zaine Smart · Membre mensuel';

  @override
  String get z1007 => 'Zaine Smart · Membre annuel';

  @override
  String get z1008 => 'Rechercher un lieu';

  @override
  String get z1009 => 'Saisissez un lieu, ex. : Domicile, Bureau, Central Park';

  @override
  String get z1010 => 'Rechercher';

  @override
  String get z1011 => 'Aucun lieu trouvé. Essayez un autre nom.';

  @override
  String get z1012 => 'Lieu sélectionné';

  @override
  String get z1013 =>
      'Une fois le partage de position activé, leur carte d\'activité s\'affiche ici';
}

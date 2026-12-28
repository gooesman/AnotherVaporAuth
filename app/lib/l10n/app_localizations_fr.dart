// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get steamSwitchTitle => 'Changer de compte Steam';

  @override
  String get steamSwitchUnifiedHelp =>
      'Select an account and switch to open Steam and sign in. Imported accounts use remembered Steam sign-in details first, then automatically approve the new local login QR code when an online session is available. Accounts not imported here can use their remembered Steam sign-in. Please exit running games first.';

  @override
  String get steamSwitchHelp =>
      'Passez d’un compte Steam à l’autre parmi ceux déjà utilisés sur ce PC avec leurs informations de connexion mémorisées. Importer un authentificateur dans GooeSteamKit ne connecte pas ce compte au client Steam.';

  @override
  String get steamSwitchPath => 'Dossier d’installation de Steam';

  @override
  String get steamSwitchNotFound =>
      'Steam est introuvable. Choisissez steam.exe pour indiquer son emplacement.';

  @override
  String get steamSwitchBrowse => 'Choisir steam.exe';

  @override
  String get steamSwitchNoAccounts =>
      'Aucun compte Steam enregistré n’a été trouvé sur ce PC. Connectez-vous à Steam, activez la mémorisation des informations de connexion, puis actualisez la liste.';

  @override
  String get steamSwitchNoMatch =>
      'Le compte sélectionné n’a pas encore de connexion enregistrée sur cet ordinateur. Utilisez la connexion en un clic ci-dessus. Une fois les informations de connexion mémorisées par Steam, actualisez la liste pour changer de compte depuis celle-ci.';

  @override
  String get steamSwitchNeedsLogin =>
      'Connectez-vous à ce compte dans Steam, activez la mémorisation des informations de connexion, puis actualisez la liste.';

  @override
  String get steamSwitchButton => 'Changer de compte';

  @override
  String steamSwitchConfirm(String account) {
    return 'Steam va se fermer puis redémarrer pour connecter $account. Fermez d’abord vos jeux et attendez la fin de la synchronisation des sauvegardes Steam Cloud. Continuer ?';
  }

  @override
  String get steamSwitchStopping => 'En attente de la fermeture de Steam…';

  @override
  String get steamSwitchBackingUp => 'Sauvegarde des paramètres Steam…';

  @override
  String get steamSwitchConfiguring => 'Sélection du compte Steam…';

  @override
  String get steamSwitchStarting => 'Démarrage de Steam…';

  @override
  String get steamSwitchRestoring => 'Restauration des paramètres Steam…';

  @override
  String get steamSwitchLaunched =>
      'Steam a démarré. Vérifiez dans le client quel compte est connecté. Reconnectez-vous si cela vous est demandé.';

  @override
  String get steamSwitchBackup => 'Emplacement de la sauvegarde des paramètres';

  @override
  String get steamSwitchInvalidPath =>
      'Impossible de lire cette installation Steam ou ses paramètres. Choisissez le bon fichier steam.exe et réessayez.';

  @override
  String get steamSwitchCloseFailed =>
      'Steam n’a pas pu se fermer normalement. Fermez Steam manuellement, puis réessayez.';

  @override
  String get steamSwitchBusy =>
      'Un autre changement de compte est en cours. Réessayez dans un instant.';

  @override
  String get steamSwitchChanged =>
      'Les paramètres Steam ont changé pendant l’opération. Fermez Steam, actualisez la liste, puis réessayez.';

  @override
  String get steamSwitchFailed =>
      'Le changement de compte n’a pas pu être terminé. Vérifiez Steam et réessayez.';

  @override
  String get steamSwitchRecoveryNeeded =>
      'Le changement de compte a échoué et certains paramètres n’ont pas pu être restaurés. Conservez la sauvegarde indiquée ci-dessous et restaurez les paramètres avant de réessayer.';

  @override
  String get appTitle => 'GooeSteamKit';

  @override
  String get navAccounts => 'Comptes';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get unlockTitle => 'Déverrouiller';

  @override
  String get unlockPrompt => 'Saisissez votre phrase secrète de chiffrement';

  @override
  String get unlockButton => 'Déverrouiller';

  @override
  String get unlockInvalid => 'Cette phrase secrète est invalide.';

  @override
  String get unlockWithBiometric =>
      'Déverrouiller par biométrie / code de l\'appareil';

  @override
  String get unlockLoading => 'Déchiffrement…';

  @override
  String get unlockCantUnlock => 'Impossible de déverrouiller ?';

  @override
  String get resetVaultTitle => 'Réinitialiser les données chiffrées';

  @override
  String get resetVaultBody =>
      'Supprime toutes les entrées de compte et toutes les clés de chiffrement stockées sur cet appareil ; vous devrez ensuite réimporter vos sauvegardes maFile. Vos comptes Steam et leurs authentificateurs ne sont pas affectés.\n\nÀ utiliser lorsque le bon code PIN est systématiquement refusé — typiquement après une restauration de sauvegarde ou un changement de téléphone : la clé matérielle ne quitte jamais l\'appareil d\'origine, les données restaurées ne pourront donc jamais être déchiffrées.\n\nCette action est irréversible.';

  @override
  String get resetVaultConfirm => 'Supprimer et réinitialiser';

  @override
  String get storeErrorTitle => 'Données locales illisibles';

  @override
  String get storeErrorBody =>
      'La base de comptes locale de GooeSteamKit (manifest.json) est absente ou corrompue. Cela peut arriver après une écriture interrompue ou une restauration partielle. Réessayez d\'abord ; si l\'échec persiste, réinitialisez puis réimportez vos sauvegardes maFile.';

  @override
  String get storeRepair => 'Tenter une réparation';

  @override
  String storeActionFailed(String error) {
    return 'Échec de l\'opération : $error';
  }

  @override
  String get pinSetupTitle => 'Définir le PIN de déverrouillage';

  @override
  String get pinSetupPrompt =>
      'Protégez GooeSteamKit avec un PIN à 6 chiffres. Vous le saisirez (ou utiliserez votre empreinte) pour déverrouiller.';

  @override
  String get pinLabel => 'PIN à 6 chiffres';

  @override
  String get pinConfirmLabel => 'Confirmer le PIN';

  @override
  String get pinSetButton => 'Définir le PIN';

  @override
  String get settingsSet => 'Définir';

  @override
  String get pinChangeTitle => 'Modifier le PIN';

  @override
  String get pinCurrentLabel => 'PIN actuel';

  @override
  String get pinNewLabel => 'Nouveau PIN';

  @override
  String get pinSixDigits => 'Saisissez un PIN à 6 chiffres.';

  @override
  String get pinMismatch => 'Les deux PIN ne correspondent pas.';

  @override
  String get unlockBiometricReason => 'Déverrouiller GooeSteamKit';

  @override
  String get settingsBiometric => 'Utiliser le déverrouillage de l’appareil';

  @override
  String get settingsBiometricDesc =>
      'Lorsque la vérification au démarrage est activée, utilisez une empreinte, Windows Hello ou le code de l’appareil à la place du PIN GooeSteamKit. Désactiver la vérification désactive aussi cette option ; réactivez-la ensuite séparément.';

  @override
  String get settingsBiometricNeedPasskey =>
      'Définissez d\'abord une phrase secrète de chiffrement.';

  @override
  String get settingsBiometricUnavailable =>
      'Aucune biométrie ni verrouillage d\'écran configuré sur cet appareil.';

  @override
  String get settingsBiometricEnabled => 'Déverrouillage de l’appareil activé';

  @override
  String get settingsHoldConfirm => 'Appui long pour confirmer';

  @override
  String get settingsHoldConfirmDesc =>
      'Les acceptations irréversibles (échanges, confirmations) exigent un appui prolongé. Désactivé, un simple appui agit immédiatement ; les actions groupées demandent toujours confirmation.';

  @override
  String get settingsDeleteHold => 'Suppression par appui prolongé';

  @override
  String get settingsDeleteHoldDesc =>
      'Le bouton Supprimer du dialogue de confirmation doit être maintenu jusqu\'à se charger — un appui accidentel ne supprime aucun compte.';

  @override
  String get accountSessionInvalid =>
      'Connexion invalide — touchez pour vous reconnecter';

  @override
  String get settingsHaptics => 'Retour haptique';

  @override
  String get settingsHapticsDesc =>
      'Vibrations pendant l\'appui long et une fois l\'action terminée.';

  @override
  String get settingsBlockScreenshots => 'Bloquer les captures d\'écran';

  @override
  String get settingsBlockScreenshotsDesc =>
      'Masque GooeSteamKit dans les captures d\'écran, l\'enregistrement d\'écran et l\'aperçu des applications récentes. La fenêtre devient aussi noire pendant un partage d\'écran, et vous ne pouvez plus joindre de capture à vos commentaires.';

  @override
  String get passkeyLabel => 'Phrase secrète';

  @override
  String get accountsEmpty =>
      'Aucun compte pour l\'instant. Importez un maFile ou connectez-vous pour en ajouter un.';

  @override
  String get emptyAddAccount => 'Ajouter un compte';

  @override
  String get accountReady => 'Prêt';

  @override
  String get tutCodeTitle => 'Code en direct';

  @override
  String get tutCodeBody =>
      'Touchez le grand code pour le copier. Touchez le nom du compte pour alterner entre nom de compte, pseudo et SteamID.';

  @override
  String get tutSwipeRightTitle => 'Glisser à droite → confirmations';

  @override
  String get tutSwipeRightBody =>
      'Faites glisser un compte vers la droite pour ouvrir ses confirmations d\'échange.';

  @override
  String get tutSwipeLeftTitle => 'Glisser à gauche → plus d\'actions';

  @override
  String get tutSwipeLeftBody =>
      'Glissez vers la gauche pour actualiser la session, exporter le maFile ou supprimer le compte.';

  @override
  String get tutLongPressTitle => 'Appui long → inventaire et marché';

  @override
  String get tutLongPressBody =>
      'Appuyez longuement sur un compte pour parcourir son inventaire et mettre des objets en vente sur le Marché de la communauté.';

  @override
  String get tutPullTitle => 'Tirer pour actualiser';

  @override
  String get tutPullBody =>
      'Tirez la liste des comptes vers le bas pour actualiser les avatars et vérifier les demandes de connexion en attente.';

  @override
  String get tutSkip => 'Passer';

  @override
  String get tutNext => 'Suivant';

  @override
  String get tutDone => 'Compris';

  @override
  String get settingsTutorial => 'Tutoriel des gestes';

  @override
  String get settingsTutorialDesc =>
      'Rejouer la présentation de l\'écran d\'accueil (glissements, appui long, tirer pour actualiser).';

  @override
  String get settingsTutorialReplay => 'Rejouer';

  @override
  String get welcomeTitle => 'Bienvenue dans GooeSteamKit';

  @override
  String get welcomeSubtitle =>
      'Votre authentificateur est stocké chiffré sur cet appareil. Choisissez par où commencer.';

  @override
  String get welcomeLoginCta => 'Se connecter à Steam';

  @override
  String get welcomeLoginSub => 'Configurer un nouvel authentificateur';

  @override
  String get welcomeImportCta => 'Importer un .maFile';

  @override
  String get welcomeImportSub => 'Migrer un compte existant';

  @override
  String get welcomeSyncCta => 'Restaurer depuis la synchronisation';

  @override
  String get welcomeSyncSub =>
      'Récupérer vos comptes depuis une bibliothèque de synchronisation existante';

  @override
  String get copyCode => 'Copier le code';

  @override
  String get codeCopied => 'Code de connexion copié dans le presse-papiers';

  @override
  String get copied => 'Copié dans le presse-papiers';

  @override
  String get copySteamId => 'Copier le SteamID';

  @override
  String get pendingTitle => 'En attente';

  @override
  String get pendingTabConfirmations => 'Confirmations';

  @override
  String get pendingTabOffers => 'Offres';

  @override
  String get confirmationsTitle => 'Confirmations';

  @override
  String get confirmationsEmpty => 'Aucune confirmation en attente.';

  @override
  String get confirmationsRefresh => 'Actualiser';

  @override
  String get confAccept => 'Accepter';

  @override
  String get confDecline => 'Refuser';

  @override
  String get confSelectAll => 'Tout sélectionner';

  @override
  String get confAcceptSelected => 'Accepter la sélection';

  @override
  String get confDeclineSelected => 'Refuser la sélection';

  @override
  String get confAcceptAll => 'Tout accepter';

  @override
  String get confRejectAll => 'Tout refuser';

  @override
  String confAcceptAllConfirm(int count) {
    return 'Accepter les $count confirmations ?';
  }

  @override
  String confRejectAllConfirm(int count) {
    return 'Refuser les $count confirmations ?';
  }

  @override
  String get confAcceptAllWarn =>
      'Cela approuve d\'un seul coup tous les échanges et toutes les mises en vente en attente. Assurez-vous de les reconnaître tous.';

  @override
  String get confRejectAllWarn =>
      'Cela annule d\'un seul coup toutes les confirmations en attente.';

  @override
  String confPending(int count) {
    return '$count en attente';
  }

  @override
  String get confAllProcessed => 'Tout est traité';

  @override
  String get confTypeTrade => 'Échange';

  @override
  String get confTypeMarket => 'Mise en vente';

  @override
  String get confTypeOther => 'Confirmation';

  @override
  String get confTypeFamilyJoin => 'Invitation famille';

  @override
  String get confTypeApiKey => 'Clé API';

  @override
  String get confTypePhoneChange => 'Changement de numéro';

  @override
  String get confTypeAccountRecovery => 'Récupération de compte';

  @override
  String get confTypeFeatureOptOut => 'Désactivation d\'une fonction';

  @override
  String confProcessing(int count) {
    return 'Traitement de $count confirmation(s)…';
  }

  @override
  String confResult(int ok, int fail) {
    return '$ok réussie(s), $fail échouée(s)';
  }

  @override
  String get confNeedsLogin =>
      'Session expirée — reconnectez-vous pour actualiser ce compte.';

  @override
  String get confRejected =>
      'Steam a refusé la demande de confirmation. Cela signifie généralement que le maFile ne correspond pas à l\'authentificateur actuellement lié au compte (fréquent avec les comptes achetés) — supprimez l\'authentificateur puis liez-le à nouveau, ou importez le bon maFile. Un décalage d\'horloge important peut aussi en être la cause.';

  @override
  String get offersSegReceived => 'Reçues';

  @override
  String get offersSegSent => 'Envoyées';

  @override
  String get offersSegHistory => 'Historique';

  @override
  String get offersEmpty => 'Aucune offre d\'échange.';

  @override
  String get offerGift => 'Cadeau — vous ne donnez rien';

  @override
  String get offerOneSided => 'Vous donnez des objets et ne recevez rien';

  @override
  String get offerEscrow =>
      'Les objets seront retenus par Steam avant leur livraison';

  @override
  String get offerAcceptHold => 'Accepter (maintenir)';

  @override
  String get offerDecline => 'Refuser';

  @override
  String get offerCancel => 'Annuler l\'offre';

  @override
  String get offerReceiveLabel => 'Vous recevez';

  @override
  String get offerGiveLabel => 'Vous donnez';

  @override
  String get offerAccepted =>
      'Offre acceptée — confirmez-la dans l\'onglet Confirmations';

  @override
  String get offerAcceptedNoConf => 'Offre acceptée.';

  @override
  String offerActionFailed(String msg) {
    return 'Échec de l\'opération : $msg';
  }

  @override
  String get offerDeclined => 'Offre refusée.';

  @override
  String get offerCanceled => 'Offre annulée.';

  @override
  String get pendingTabInvites => 'Invitations';

  @override
  String famInviteTitle(String groupName) {
    return '« $groupName » vous invite à le rejoindre';
  }

  @override
  String get famInviteTitleGeneric => 'Invitation à un groupe familial';

  @override
  String famInviteFrom(String inviter) {
    return 'Invitation de $inviter';
  }

  @override
  String famInviteRole(String role) {
    return 'Rôle : $role';
  }

  @override
  String famInviteSlots(int used, int total) {
    return 'Membres $used/$total';
  }

  @override
  String get famRoleAdult => 'Adulte';

  @override
  String get famRoleChild => 'Enfant';

  @override
  String famRoleUnknown(int n) {
    return 'Rôle n° $n';
  }

  @override
  String get famPreflightTitle => 'Vérifications préalables';

  @override
  String get famCheckWalletMatch => 'Région du portefeuille identique';

  @override
  String get famCheckWalletMismatch =>
      'Région du portefeuille différente — Steam limite l\'adhésion';

  @override
  String get famCheckIpMatch => 'IP habituelle concordante';

  @override
  String get famCheckIpMismatch =>
      'L\'IP ne correspond pas à votre localisation habituelle';

  @override
  String get famCheckCooldown =>
      'Rejoindre bloque tout changement de groupe familial pendant 1 an (délai imposé par Steam)';

  @override
  String famJoinRestricted(int code) {
    return 'Steam a bloqué cette adhésion (restriction $code)';
  }

  @override
  String get famInviteJoinHold => 'Rejoindre (maintenir)';

  @override
  String get famInviteAwaiting2fa =>
      'En attente de confirmation — voir l\'onglet Confirmations';

  @override
  String get famInviteJoined => 'Rejoint ✓';

  @override
  String get famInviteViewGroup => 'Voir le groupe familial ›';

  @override
  String get famJoinSent =>
      'Adhésion demandée — confirmez-la dans l\'onglet Confirmations';

  @override
  String get famJoinDone => 'Vous avez rejoint le groupe familial.';

  @override
  String famJoinFailed(String msg) {
    return 'Échec de l\'adhésion : $msg';
  }

  @override
  String get famInvitesEmpty => 'Aucune invitation familiale en attente.';

  @override
  String get famAccountAction => 'Groupe familial';

  @override
  String get famNotInGroup =>
      'Ce compte n\'appartient à aucun groupe familial.';

  @override
  String famSummaryMembers(int used, int total) {
    return 'Membres $used/$total';
  }

  @override
  String famSummaryCooldown(int days) {
    return 'Attente $days j';
  }

  @override
  String get famInvitesSection => 'Invitations';

  @override
  String get famSectionMembers => 'Membres';

  @override
  String get famMemberYou => '(vous)';

  @override
  String get famSectionPending => 'En attente';

  @override
  String get famPendingComingSoon =>
      'L\'approbation des achats arrivera dans une prochaine mise à jour.';

  @override
  String get deviceSessionsAction => 'Appareils';

  @override
  String get deviceSessionsTitle => 'Appareils connectés';

  @override
  String get deviceSessionsEmpty => 'Aucun appareil actif pour ce compte.';

  @override
  String get deviceRevokeAction => 'Déconnecter';

  @override
  String deviceRevokeConfirm(String name) {
    return 'Déconnecter « $name » de votre compte Steam ? Cet appareil devra se reconnecter.';
  }

  @override
  String deviceRevokeDone(String name) {
    return '« $name » déconnecté.';
  }

  @override
  String deviceRevokeFailed(String error) {
    return 'Impossible de déconnecter l\'appareil : $error';
  }

  @override
  String get deviceCurrent => '(cet appareil)';

  @override
  String get deviceSignedOut => 'déconnecté';

  @override
  String get deviceUnnamed => 'Appareil inconnu';

  @override
  String deviceLastSeen(String age) {
    return 'actif il y a $age';
  }

  @override
  String get devicePlatformSteam => 'Client Steam';

  @override
  String get devicePlatformWeb => 'Navigateur web';

  @override
  String get devicePlatformMobile => 'Application mobile';

  @override
  String get devicePlatformUnknown => 'Inconnu';

  @override
  String deviceAgeDays(int n) {
    return '$n j';
  }

  @override
  String deviceAgeHours(int n) {
    return '$n h';
  }

  @override
  String deviceAgeMinutes(int n) {
    return '$n min';
  }

  @override
  String get deviceAgeNow => 'à l\'instant';

  @override
  String get keyRedeemAction => 'Activer une clé';

  @override
  String get keyRedeemTitle => 'Activer une clé Steam';

  @override
  String keyRedeemFor(String account) {
    return 'Activation sur $account';
  }

  @override
  String get keyRedeemHint => 'XXXXX-XXXXX-XXXXX';

  @override
  String get keyRedeemPaste => 'Coller';

  @override
  String get keyRedeemSubmit => 'Activer';

  @override
  String get keyRedeemNote =>
      'L\'activation est définitive et ajoute le produit à ce compte. Après quelques clés refusées, Steam bloque les activations pendant environ une heure : vérifiez le code avant de l\'envoyer.';

  @override
  String keyRedeemConfirm(String account) {
    return 'Activer cette clé sur $account ? C\'est irréversible, et le produit ne pourra pas être transféré vers un autre compte.';
  }

  @override
  String get keyRedeemDone => 'Clé activée.';

  @override
  String get keyRedeemGranted => 'Ajouté à la bibliothèque :';

  @override
  String get keyRedeemNoProducts =>
      'Steam a accepté la clé mais n\'a pas indiqué le produit. Vérifiez la bibliothèque du compte.';

  @override
  String get keyRedeemNetworkError =>
      'Impossible de joindre Steam. Si la requête a expiré, Steam l\'a peut-être quand même traitée — vérifiez la bibliothèque du compte avant de réessayer cette clé.';

  @override
  String get keyErrInvalid =>
      'Steam ne reconnaît pas ce code. Vérifiez les fautes de frappe — les lettres et chiffres comme 0/O et 1/I se confondent facilement.';

  @override
  String get keyErrAlreadyOwned => 'Ce compte possède déjà ce produit.';

  @override
  String get keyErrAlreadyActivated =>
      'Cette clé a déjà été utilisée — sur ce compte ou sur un autre.';

  @override
  String get keyErrRegionLocked =>
      'Ce produit ne peut pas être activé dans le pays du compte.';

  @override
  String get keyErrNeedsBaseProduct =>
      'Il s\'agit d\'un DLC ou d\'une extension ; le compte doit d\'abord posséder le jeu de base.';

  @override
  String get keyErrNeedsPs3Login =>
      'Ce produit doit avoir été lancé sur une console PlayStation®3 avant de pouvoir être activé.';

  @override
  String get keyErrRateLimited =>
      'Trop de clés refusées récemment. Steam bloque les activations pendant environ une heure — réessayez plus tard.';

  @override
  String keyErrUnknown(int code) {
    return 'Steam a refusé la clé (code $code).';
  }

  @override
  String get loginOrApprove =>
      '…ou touchez simplement « Autoriser » dans l\'application mobile Steam.';

  @override
  String get addErrPresent => 'Ce compte possède déjà un authentificateur.';

  @override
  String get addErrConfirmEmail =>
      'Confirmez l\'e-mail envoyé par Steam, puis réessayez.';

  @override
  String get addErrLocked =>
      'Ce compte est verrouillé ou restreint par Steam — récupérez-le sur help.steampowered.com avant d\'ajouter un authentificateur.';

  @override
  String get addErrRateLimited =>
      'Trop de tentatives. Patientez un moment et réessayez.';

  @override
  String get addErrFailed => 'Échec de l\'ajout de l\'authentificateur.';

  @override
  String addErrSaveFailed(String code) {
    return 'Impossible d\'enregistrer l\'authentificateur sur cet appareil ; la configuration a été interrompue avant de prendre effet. Notez ce code de révocation, supprimez de votre compte l\'authentificateur en attente, puis réessayez : $code';
  }

  @override
  String get addErrBadSms => 'Code SMS incorrect, réessayez.';

  @override
  String get debugLog => 'Journal de débogage';

  @override
  String get debugLogDesc =>
      'Trace réseau pour diagnostiquer la connexion et les confirmations';

  @override
  String get feedbackTitle => 'Commentaires';

  @override
  String get feedbackDesc =>
      'Un bug ou une idée ? Écrivez directement au développeur, ou ouvrez un ticket GitHub pour en discuter publiquement.';

  @override
  String get feedbackSend => 'Envoyer';

  @override
  String get feedbackMessageLabel => 'Votre message';

  @override
  String get feedbackMessageHint =>
      'Qu\'est-ce qui ne marche pas / que souhaitez-vous ?';

  @override
  String get feedbackContactLabel => 'Contact (facultatif)';

  @override
  String get feedbackContactHint =>
      'E-mail ou pseudo — seulement si vous voulez une réponse';

  @override
  String feedbackAttachNote(String meta) {
    return 'Envoyé avec votre message : $meta';
  }

  @override
  String get feedbackSent => 'Message envoyé — merci !';

  @override
  String get feedbackFailed =>
      'Envoi impossible. Vérifiez votre connexion et réessayez.';

  @override
  String feedbackRefused(String reason) {
    return 'Le relais a refusé ce rapport : $reason';
  }

  @override
  String feedbackRelayDown(String reason) {
    return 'Le service de commentaires rencontre un problème de son côté ($reason). Votre connexion n\'est pas en cause — réessayez plus tard.';
  }

  @override
  String get feedbackAttachLog => 'Joindre le journal de débogage';

  @override
  String get feedbackAttachLogHint =>
      'Trace réseau récente ; peut contenir des noms de compte / SteamID';

  @override
  String get feedbackLogConsentBody =>
      'Le journal de débogage contient les lignes de trace réseau récentes de cette session. Il peut contenir vos noms de compte et vos SteamID — jamais vos secrets, jetons ou mots de passe. Il n\'est envoyé qu\'avec ce rapport, comme décrit dans la politique de confidentialité.';

  @override
  String get feedbackLogConsentAgree => 'Accepter';

  @override
  String get backupReminderTitle => 'Sauvegardez vos secrets';

  @override
  String get backupReminderBody =>
      'GooeSteamKit conserve les données de votre authentificateur uniquement sur cet appareil. Sauvegardez vos maFiles en lieu sûr. Votre code de révocation (code R) ne s\'affiche qu\'une seule fois, lors du premier ajout d\'un authentificateur — notez-le et conservez-le à ce moment-là : c\'est votre dernier recours pour supprimer l\'authentificateur si vous perdez un jour cet appareil.';

  @override
  String get backupReminderOk => 'Compris';

  @override
  String get debugCopyAll => 'Tout copier';

  @override
  String get debugCopied => 'Journal copié';

  @override
  String get debugEmpty => 'Aucun journal pour l\'instant.';

  @override
  String get commonOpen => 'Ouvrir';

  @override
  String get commonClear => 'Effacer';

  @override
  String addErrFinalize(String detail) {
    return 'Échec de la finalisation : $detail';
  }

  @override
  String get loginTitle => 'Se connecter à Steam';

  @override
  String get loginUsername => 'Nom de compte';

  @override
  String get loginPassword => 'Mot de passe';

  @override
  String get loginShowPassword => 'Afficher le mot de passe';

  @override
  String get loginHidePassword => 'Masquer le mot de passe';

  @override
  String get loginSavePassword => 'Enregistrer le mot de passe';

  @override
  String get loginSavePasswordHint =>
      'Conservé dans le maFile de ce compte pour actualiser la session automatiquement ; un export non chiffré le contiendra.';

  @override
  String get loginButton => 'Se connecter';

  @override
  String get loginErrInvalidPassword =>
      'Nom de compte ou mot de passe incorrect.';

  @override
  String get loginErrRateLimited =>
      'Trop de tentatives — patientez un moment et réessayez.';

  @override
  String get loginErrCodeMismatch =>
      'Ce code ne correspond pas — vérifiez-le et réessayez.';

  @override
  String get loginViaQr => 'Se connecter par QR code';

  @override
  String get loginViaCredentials => 'Se connecter par mot de passe';

  @override
  String get loginScanWithApp =>
      'Scannez ce code avec l\'application mobile Steam';

  @override
  String get loginNeedGuardCode => 'Saisissez le code Steam Guard';

  @override
  String get loginNeedEmailCode => 'Saisissez le code envoyé par e-mail';

  @override
  String get loginSubmitCode => 'Valider';

  @override
  String get loginWaiting => 'En attente de confirmation…';

  @override
  String get loginStepCredentials => 'Identifiants';

  @override
  String get loginStepConfirm => 'Confirmer';

  @override
  String get loginStepDone => 'Terminé';

  @override
  String get loginWaitingDesc =>
      'Approuvez cette connexion dans l\'application mobile Steam. Vous pouvez aussi utiliser un code envoyé par e-mail ou la connexion par QR code.';

  @override
  String loginFailed(String error) {
    return 'Échec de la connexion : $error';
  }

  @override
  String get approveTitle => 'Approuver la connexion';

  @override
  String get approveScanPrompt =>
      'Scannez le QR code affiché sur l\'appareil que vous voulez connecter.';

  @override
  String get approvePastePrompt => 'Ou collez ici le lien du QR code';

  @override
  String get approveButton => 'Approuver';

  @override
  String get approveReject => 'Refuser';

  @override
  String get approveSuccess => 'Connexion approuvée.';

  @override
  String get approveRejected => 'Connexion refusée.';

  @override
  String get approveBadCode => 'Ce n\'est pas un QR code de connexion Steam.';

  @override
  String get approveLocation => 'Lieu';

  @override
  String get approveDevice => 'Appareil';

  @override
  String get approveWarnStranger =>
      'Ce n\'est pas vous qui avez lancé cette connexion ? Refusez-la.';

  @override
  String get importTitle => 'Importer un compte';

  @override
  String get importPickFile => 'Choisir un .maFile';

  @override
  String get importSuccess => 'Compte importé.';

  @override
  String importFailed(String error) {
    return 'Échec de l\'import : $error';
  }

  @override
  String get importDuplicateTitle => 'Ce compte existe déjà';

  @override
  String importDuplicateBody(String name) {
    return 'Ce maFile correspond à $name, déjà présent sur cet appareil. Remplacer le compte enregistré par le fichier importé ? L\'avatar en cache, le mot de passe enregistré et la session existante sont conservés si le fichier ne les contient pas.';
  }

  @override
  String importDuplicateBodyUnreadable(String name) {
    return 'Ce maFile correspond à $name, présent sur cet appareil mais dont les données locales ne sont plus lisibles. L\'import le remplacera entièrement.';
  }

  @override
  String get importDuplicateOverwrite => 'Remplacer';

  @override
  String get importSessionDeadTitle => 'Activer ce compte ?';

  @override
  String get importSessionDeadBody =>
      'La session Steam contenue dans ce maFile a expiré. Connectez-vous maintenant pour activer les confirmations et les approbations de connexion — le code Steam Guard sera saisi automatiquement.';

  @override
  String get importSessionLater => 'Plus tard';

  @override
  String get sdaImportAction => 'Importer un dossier SDA';

  @override
  String get sdaImportHint =>
      'Sélectionnez plusieurs fichiers .maFile à importer. manifest.json est facultatif pour les fichiers non chiffrés. Pour les fichiers SDA chiffrés, sélectionnez aussi manifest.json : il contient les paramètres de déchiffrement.';

  @override
  String get sdaImportNoManifest =>
      'Pas de manifest.json dans cette sélection. Sélectionnez-le avec les fichiers .maFile.';

  @override
  String sdaImportBadManifest(String error) {
    return 'Ce manifest.json est illisible : $error';
  }

  @override
  String get sdaImportPassTitle => 'Phrase secrète de chiffrement SDA';

  @override
  String get sdaImportPassBody =>
      'Ces maFiles sont chiffrés. Saisissez la phrase secrète que vous aviez définie dans Steam Desktop Authenticator.';

  @override
  String get sdaImportWrongPass =>
      'Cette phrase secrète n\'a déchiffré aucun des fichiers.';

  @override
  String sdaImportDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comptes importés.',
      one: '1 compte importé.',
    );
    return '$_temp0';
  }

  @override
  String sdaImportSkipped(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comptes ignorés : $names',
      one: '1 compte ignoré : $names',
    );
    return '$_temp0';
  }

  @override
  String get sdaImportNothing => 'Rien n\'a été importé.';

  @override
  String updateAvailable(String version) {
    return 'La version $version est disponible';
  }

  @override
  String get updateView => 'Voir';

  @override
  String get updateDismiss => 'Ignorer';

  @override
  String get settingsUpdateCheck => 'Vérifier les mises à jour au lancement';

  @override
  String get settingsUpdateCheckDesc =>
      'Une requête au point de version par lancement. Aucune donnée de compte ; aucun journal côté serveur.';

  @override
  String get importSessionLoginNow => 'Se connecter';

  @override
  String get actionExport => 'Exporter le maFile';

  @override
  String get actionLoginRequests => 'Demandes de connexion';

  @override
  String get loginRequestTitle => 'Approuver la connexion ?';

  @override
  String loginRequestBody(String device, String location) {
    return '$device se connecte à votre compte Steam depuis $location.';
  }

  @override
  String get loginRequestApprove => 'Autoriser';

  @override
  String get loginRequestDeny => 'Refuser';

  @override
  String get loginNoPending => 'Aucune demande de connexion en attente.';

  @override
  String get loginNeedSession =>
      'Connectez-vous d\'abord pour actualiser la session de ce compte.';

  @override
  String get loginApproved => 'Connexion autorisée.';

  @override
  String get loginDenied => 'Connexion refusée.';

  @override
  String exportFailed(String error) {
    return 'Échec de l\'export : $error';
  }

  @override
  String get exportWarnTitle => 'Exporter un maFile non chiffré ?';

  @override
  String get exportWarnBody =>
      'Le .maFile exporté n\'est PAS chiffré. Il contient les secrets Steam Guard et le code de révocation de ce compte — quiconque obtient ce fichier peut prendre le contrôle de votre authentificateur. Conservez-le en lieu sûr et supprimez-le dès que vous n\'en avez plus besoin.';

  @override
  String get exportIncludePassword =>
      'Inclure aussi le mot de passe Steam enregistré (déconseillé)';

  @override
  String get addAuthTitle => 'Ajouter un authentificateur';

  @override
  String get addAuthPhonePrompt =>
      'Saisissez votre numéro de téléphone (avec l\'indicatif du pays)';

  @override
  String get addAuthSmsPrompt =>
      'Saisissez le code SMS reçu sur votre téléphone';

  @override
  String get addAuthEmailPrompt =>
      'Saisissez le code d\'activation que Steam vous a envoyé par e-mail';

  @override
  String addAuthRevocationWarn(String code) {
    return 'Notez votre code de révocation : $code';
  }

  @override
  String get addAuthConfirmRevocation =>
      'Ressaisissez votre code de révocation pour confirmer que vous l\'avez noté';

  @override
  String get addAuthLinked => 'Authentificateur lié avec succès.';

  @override
  String get addAuthStepPhone => 'Téléphone';

  @override
  String get addAuthStepSms => 'Activer';

  @override
  String get addAuthStepRevocation => 'Révocation';

  @override
  String get addPresentTitle => 'Ce compte possède déjà un authentificateur';

  @override
  String get addPresentIntro =>
      'Steam n\'autorise qu\'un seul authentificateur mobile par compte. Supprimez l\'existant, puis touchez Réessayer.';

  @override
  String get addPresentStep1 =>
      'Vous avez encore l\'ancien téléphone ou l\'application Steam ? Ouvrez-la → Steam Guard → Supprimer l\'authentificateur.';

  @override
  String get addPresentStep2 =>
      'Vous avez votre code de révocation (Rxxxxx) ? Ouvrez la page ci-dessous et choisissez « Supprimer l\'authentificateur ».';

  @override
  String get addPresentStep3 =>
      'Vous n\'avez accès ni à l\'un ni à l\'autre ? Passez par Assistance Steam → Aide → Authentificateur mobile Steam Guard.';

  @override
  String get addPresentManageUrl => 'store.steampowered.com/twofactor/manage';

  @override
  String get addPresentCopiedUrl => 'Lien copié';

  @override
  String get addPresentFallbackTitle => 'Vous ne recevez pas l\'e-mail ?';

  @override
  String get addMoveInButton =>
      'Transférer l\'authentificateur sur cet appareil';

  @override
  String get addMoveInBlurb =>
      'Steam enverra un code par e-mail à ce compte. Aucun blocage des échanges de 15 jours.';

  @override
  String get addMoveInSending => 'Envoi du code…';

  @override
  String get addMoveInCodePrompt =>
      'Saisissez le code que Steam vous a envoyé par e-mail';

  @override
  String get addMoveInWarn =>
      'Dès que vous confirmez : l\'authentificateur de votre ancien téléphone cesse immédiatement de fonctionner, et votre ancien code de révocation (Rxxxxx) est remplacé par un nouveau. Cette action est irréversible.';

  @override
  String get addMoveInConfirm => 'Transférer ici';

  @override
  String get addMoveInDone => 'Authentificateur transféré sur cet appareil.';

  @override
  String get addMoveInPopBlocked =>
      'Transfert de l\'authentificateur en cours — patientez.';

  @override
  String get addErrBadChallengeCode =>
      'Ce code n\'est pas correct. Vérifiez l\'e-mail et réessayez.';

  @override
  String addMoveInSaveFailed(String code, String secret) {
    return 'L\'authentificateur a bien été transféré sur ce compte, mais GooeSteamKit n\'a PAS pu l\'enregistrer sur cet appareil. Votre ancien authentificateur est déjà hors service : voici les seules copies existantes — notez-les MAINTENANT, avant de fermer cet écran.\n\nCode de révocation : $code\n\nSecret : $secret';
  }

  @override
  String get addMoveInCopySecrets => 'Copier';

  @override
  String get addMoveInCopied => 'Copié';

  @override
  String get moveInRescueDismiss => 'C\'est noté — fermer';

  @override
  String get moveInRescueDismissTitle => 'Abandonner ces secrets ?';

  @override
  String get moveInRescueDismissBody =>
      'GooeSteamKit n\'en conserve aucune autre copie. Si vous n\'avez pas noté le code de révocation et le secret, vous perdrez définitivement l\'accès à cet authentificateur.';

  @override
  String get moveInRescueDismissConfirm => 'Je les ai notés';

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get commonCopy => 'Copier le lien';

  @override
  String get commonRefresh => 'Actualiser';

  @override
  String get commonExport => 'Exporter';

  @override
  String get commonDelete => 'Supprimer';

  @override
  String get settingsEncryption => 'Chiffrement';

  @override
  String get settingsEncryptionDesc =>
      'Vos maFiles locaux sont chiffrés par une clé aléatoire de 256 bits (AES-256-GCM) conservée dans le Keystore de l\'appareil ; votre PIN à 6 chiffres la déverrouille.';

  @override
  String get settingsThemeDesc => 'Change le style de toute l\'interface.';

  @override
  String get settingsAppearance => 'Apparence';

  @override
  String get settingsAppearanceDesc =>
      'Clair ou sombre pour le style standard. Un skin actif a la priorité.';

  @override
  String get settingsTextSize => 'Taille du texte';

  @override
  String get settingsTextSizeDesc =>
      'S\'applique en plus de la taille de police du système.';

  @override
  String get textSizeSmall => 'Petite';

  @override
  String get textSizeMedium => 'Moyenne';

  @override
  String get textSizeLarge => 'Grande';

  @override
  String get settingsSkin => 'Skins';

  @override
  String get settingsSkinDesc =>
      'Des styles complets, avec leurs propres polices et effets.';

  @override
  String get themeSystem => 'Système';

  @override
  String get skinNone => 'Aucun';

  @override
  String get settingsChange => 'Modifier';

  @override
  String get settingsSetPasskey => 'Définir / modifier la phrase secrète';

  @override
  String get settingsAutoConfirmMarket =>
      'Confirmer automatiquement les ventes';

  @override
  String get settingsAutoConfirmMarketDesc =>
      'Coche à l\'avance la case de confirmation quand vous mettez un objet en vente, pour qu\'une nouvelle annonce soit confirmée juste après sa création. Rien n\'est jamais confirmé en arrière-plan.';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageSystem => 'Langue du système';

  @override
  String get settingsTheme => 'Thème';

  @override
  String get themeNeon => 'Neon';

  @override
  String get themePixel => 'Pixel';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeLight => 'Clair';

  @override
  String get settingsAbout => 'À propos';

  @override
  String get aboutTagline =>
      'Un authentificateur Steam Guard open source, développé avec Flutter.';

  @override
  String get aboutSourceCode => 'Code source';

  @override
  String get aboutAuthor => 'Auteur';

  @override
  String get aboutLicense => 'Licence';

  @override
  String get aboutPrivacy => 'Politique de confidentialité';

  @override
  String get privacyConsentTitle => 'Votre vie privée';

  @override
  String get privacyConsentBody =>
      'AVA garde vos comptes Steam et vos secrets sur cet appareil — rien n\'est jamais envoyé, sauf si vous configurez la synchronisation optionnelle vers un serveur de votre choix, et même alors tout est d\'abord chiffré sur cet appareil. Aucun compte à créer. Les requêtes Steam vont directement chez Valve. Deux services du développeur ne sont contactés qu\'en cas de besoin : la vérification Pro, et les commentaires (seulement quand vous appuyez sur envoyer). La version Play affiche aussi des publicités en offre gratuite. Aucun pistage ni statistique. Tout est détaillé dans la politique de confidentialité — continuer vaut acceptation.';

  @override
  String get privacyUpdateTitle => 'Politique de confidentialité mise à jour';

  @override
  String get privacyUpdateBody =>
      'L\'avis de confidentialité a changé depuis votre accord. Nouveau : GooeSteamKit peut désormais synchroniser votre bibliothèque de comptes entre vos appareils, via un serveur de votre choix — désactivé par défaut, tout est chiffré sur cet appareil avant l\'envoi, et le développeur n\'exploite aucun serveur de synchronisation. Merci de lire l\'avis actuel ci-dessous.';

  @override
  String get privacyConsentScrollHint =>
      'Faites défiler jusqu\'en bas pour continuer';

  @override
  String get privacyConsentRead =>
      'Lire la politique de confidentialité complète';

  @override
  String get privacyConsentAgree => 'Accepter et continuer';

  @override
  String get privacyConsentExit => 'Quitter';

  @override
  String get actionMarket => 'Inventaire / Marché';

  @override
  String get marketTabInventory => 'Inventaire';

  @override
  String get marketTabListings => 'Mes ventes';

  @override
  String get marketSelectGame => 'Choisir un jeu';

  @override
  String get marketNoItems => 'Aucun objet dans cet inventaire.';

  @override
  String get marketNotMarketable => 'Non vendable';

  @override
  String get marketSellTitle => 'Mettre en vente';

  @override
  String get marketYouReceive => 'Vous recevez';

  @override
  String get marketBuyerPays => 'L\'acheteur paie';

  @override
  String get marketLowest => 'Plus bas';

  @override
  String get marketMedian => 'Médian';

  @override
  String get marketHigh => 'Haut';

  @override
  String get marketLow => 'Bas';

  @override
  String get marketPriceUnavailable => 'Prix du marché indisponible';

  @override
  String get marketListButton => 'Mettre en vente';

  @override
  String get marketListed => 'Mis en vente — confirmez pour finaliser.';

  @override
  String get marketListedDone => 'Mis en vente et confirmé.';

  @override
  String marketListedPartial(int listed, int total) {
    return '$listed sur $total mis en vente — le reste a échoué ; confirmez ce qui reste en attente dans Confirmations.';
  }

  @override
  String marketListedSessionExpired(int listed, int total) {
    return '$listed sur $total mis en vente, puis la session a expiré — reconnectez-vous et confirmez-les.';
  }

  @override
  String marketConfirmPartial(int ok, int total) {
    return 'Mis en vente — $ok sur $total confirmés ; terminez le reste dans Confirmations.';
  }

  @override
  String get marketAutoConfirm => 'Confirmer automatiquement la mise en vente';

  @override
  String get marketQuantity => 'Quantité';

  @override
  String get marketMax => 'Max';

  @override
  String marketListFailed(String error) {
    return 'Échec de la mise en vente : $error';
  }

  @override
  String get marketInvalidPrice => 'Saisissez un prix valide.';

  @override
  String get marketCancel => 'Retirer la vente';

  @override
  String get marketCancelled => 'Vente retirée.';

  @override
  String get marketNoListings => 'Aucune vente en cours.';

  @override
  String get marketListingsIncomplete =>
      'Steam limite les requêtes. Seules les offres déjà chargées sont affichées. Vous pourrez les gérer après la mise à jour de la liste.';

  @override
  String marketListingsRetryIn(int seconds) {
    return 'Réessayer dans $seconds s';
  }

  @override
  String get marketFeeNote =>
      'Les frais Steam + jeu s\'ajoutent au montant que vous recevez.';

  @override
  String get aboutLicenses => 'Licences open source';

  @override
  String get aboutCredits => 'Remerciements';

  @override
  String get aboutCreditsBody =>
      'Inspiré de Steam Desktop Authenticator et compatible avec son format maFile. Développé indépendamment avec Flutter, Riverpod, Dio, PointyCastle, mobile_scanner, image et d\'autres bibliothèques open source.';

  @override
  String get actionLogin => 'Se connecter / actualiser la session';

  @override
  String get actionConfirmations => 'En attente';

  @override
  String get actionRemove => 'Supprimer le compte';

  @override
  String get actionImport => 'Importer';

  @override
  String get actionAddAuthenticator => 'Ajouter un authentificateur';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonOk => 'OK';

  @override
  String get commonConfirm => 'Confirmer';

  @override
  String get commonClose => 'Fermer';

  @override
  String get commonError => 'Erreur';

  @override
  String get sessionExpired =>
      'Votre session Steam a expiré. Reconnectez-vous.';

  @override
  String get removeConfirm =>
      'Supprimer ce compte de cet appareil ? Assurez-vous d\'avoir sauvegardé son maFile.';

  @override
  String get settingsPro => 'AVA Pro';

  @override
  String get proOpen => 'Voir AVA Pro';

  @override
  String get proStatusFree => 'Version gratuite';

  @override
  String proStatusPro(Object date) {
    return 'Pro · jusqu\'au $date';
  }

  @override
  String proStatusVip(Object date) {
    return 'VIP · jusqu\'au $date';
  }

  @override
  String get proStatusLifetime => 'Pro · à vie';

  @override
  String proStatusActivations(Object classes) {
    return 'Actif sur : $classes';
  }

  @override
  String proStatusClassThisDevice(Object name) {
    return '$name (cet appareil)';
  }

  @override
  String get proDeviceClassAndroid => 'Android';

  @override
  String get proDeviceClassWindows => 'Windows';

  @override
  String get proDeviceClassLinux => 'Linux';

  @override
  String get proDeviceClassMacos => 'macOS';

  @override
  String get paywallTitle => 'AVA Pro';

  @override
  String get paywallPerksTitle =>
      'Avantages Pro — les fonctions de sécurité essentielles restent gratuites pour toujours.';

  @override
  String get paywallPerkSkins => 'Packs de thèmes : skins Neon et Pixel';

  @override
  String get paywallPerkNoAds => 'Aucune bannière publicitaire';

  @override
  String get paywallPerkFuture =>
      'Plus tard : synchronisation cloud, notifications d\'échange';

  @override
  String get paywallPlayTitle => 'Débloquer via Google Play';

  @override
  String get paywallSubscribe => 'S\'abonner · 0,99 \$/mois';

  @override
  String get paywallWatchAd => 'Voir une pub · VIP 3 jours';

  @override
  String get paywallRestore => 'Restaurer l\'achat';

  @override
  String get paywallCnTitle => 'Débloquer via Afdian';

  @override
  String get paywallAfdianIntro =>
      'Soutenez à hauteur de 5 ¥/mois sur Afdian, puis saisissez ici le numéro de commande pour débloquer.';

  @override
  String get paywallOpenAfdian => 'Ouvrir Afdian';

  @override
  String get paywallOrderHint => 'Numéro de commande Afdian';

  @override
  String get paywallRedeem => 'Débloquer';

  @override
  String get paywallBetaTitle => 'Merci aux bêta-testeurs';

  @override
  String get paywallBetaIntro =>
      'Les bêta-testeurs reçoivent Pro à vie — saisissez votre code.';

  @override
  String get paywallBetaHint => 'Code à vie';

  @override
  String get paywallBetaRedeem => 'Valider';

  @override
  String get proResultSuccess => 'Débloqué — merci !';

  @override
  String get proErrCanceled => 'Annulé.';

  @override
  String get proErrNetwork => 'Erreur réseau — réessayez plus tard.';

  @override
  String get proErrNotConfigured => 'Pas encore disponible dans cette version.';

  @override
  String get proErrNoSubscription =>
      'Aucun abonnement actif sur le compte actuel du Play Store. Abonné avec un autre compte Google ? Basculez vers ce compte dans le Play Store (avatar en haut à droite), puis réessayez.';

  @override
  String get proErrAlreadyOwned =>
      'Le compte actuel du Play Store possède déjà cet abonnement — utilisez plutôt « Restaurer l\'achat ».';

  @override
  String get proErrOrderBound =>
      'Cette commande est déjà liée à un autre utilisateur.';

  @override
  String get proErrOrderNotFound =>
      'Commande introuvable ou formule incorrecte.';

  @override
  String get proErrDeviceRevoked =>
      'L\'emplacement de cet appareil a été pris par une activation plus récente.';

  @override
  String get proErrNoVip =>
      'Récompense pas encore confirmée — réessayez dans une minute.';

  @override
  String get proErrPurchaseBound =>
      'Cet abonnement est lié à un autre compte Google. Réessayez et choisissez, dans le sélecteur, le compte utilisé par votre Play Store.';

  @override
  String proErrPurchaseBoundKnown(String account) {
    return 'Cet abonnement est lié à $account. Réessayez et choisissez ce compte.';
  }

  @override
  String proErrGeneric(Object code) {
    return 'Échec : $code';
  }

  @override
  String get proErrCodeInvalid =>
      'Code non reconnu — vérifiez les fautes de frappe.';

  @override
  String get proErrCodeRedeemed =>
      'Ce code est déjà actif sur un autre appareil. Pour le transférer ici, écrivez à hi@dotslash.pro.';

  @override
  String get proErrCodeActivationLimit =>
      'Ce code a changé d\'appareil trop souvent ces derniers temps. Réessayez plus tard, ou écrivez à hi@dotslash.pro.';

  @override
  String get proErrRateLimited =>
      'Trop de tentatives. Attendez une minute et réessayez.';

  @override
  String proErrSlotOccupied(Object slots) {
    return 'Utilisé : $slots';
  }

  @override
  String proSlotEntry(Object name, Object time) {
    return '$name ($time)';
  }

  @override
  String get proSlotToday => 'aujourd\'hui';

  @override
  String proSlotDaysAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'il y a $n jours',
      one: 'il y a 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get proErrRevoked =>
      'Ce droit d\'accès n\'est plus actif. Si vous pensez qu\'il s\'agit d\'une erreur, écrivez à hi@dotslash.pro.';

  @override
  String get privacyOptions => 'Options de confidentialité';

  @override
  String get skinProNotice =>
      'Les skins Neon et Pixel font désormais partie des avantages Pro. Votre choix est conservé et revient avec Pro.';

  @override
  String get skinProNoticeDismiss => 'Compris';

  @override
  String get syncTitle => 'Synchronisation';

  @override
  String get syncSetupTitle => 'Configurer la synchronisation';

  @override
  String get syncSettingsDesc =>
      'Gardez vos comptes synchronisés entre vos appareils via un serveur que vous contrôlez. Tout est chiffré avant de quitter cet appareil.';

  @override
  String get syncSetUp => 'Configurer la synchronisation…';

  @override
  String get syncStatusOk => 'Connecté';

  @override
  String get syncStatusSyncing => 'Synchronisation…';

  @override
  String get syncStatusErrorShort =>
      'Échec de la dernière synchronisation — ouvrez pour les détails.';

  @override
  String syncStatusConflicts(int count) {
    return '$count conflit(s) attendent votre décision';
  }

  @override
  String syncLastSync(String time) {
    return 'Dernière synchronisation : $time';
  }

  @override
  String get syncNever => 'jamais';

  @override
  String get syncBackendTitle => 'Où stocker les données ?';

  @override
  String get syncBackendWebdav => 'WebDAV';

  @override
  String get syncBackendWebdavDesc =>
      'Nextcloud, Jianguoyun (坚果云), un NAS — n\'importe quel dossier WebDAV que vous contrôlez.';

  @override
  String get syncBackendGdrive => 'Google Drive';

  @override
  String get syncBackendGdriveSoon => 'Pro · à venir';

  @override
  String get syncServerTitle => 'Serveur';

  @override
  String get syncServerHint =>
      'Jianguoyun exige un mot de passe d\'application (安全选项 → 添加应用密码), pas votre mot de passe de connexion. Une URL de dossier Nextcloud ressemble à https://cloud.example.com/remote.php/dav/files/UTILISATEUR/ava/.';

  @override
  String get syncServerUrlLabel => 'URL du dossier WebDAV';

  @override
  String get syncServerFolderLabel => 'Dossier (facultatif)';

  @override
  String get syncServerFolderHint =>
      'Laissez vide pour utiliser l\'URL telle quelle ; un nom place la bibliothèque dans ce sous-dossier, créé s\'il n\'existe pas.';

  @override
  String get syncServerUserLabel => 'Nom d\'utilisateur';

  @override
  String get syncServerPasswordLabel =>
      'Mot de passe / mot de passe d\'application';

  @override
  String get syncTestConnection => 'Tester la connexion';

  @override
  String get syncErrUrl => 'Saisissez une URL de dossier http(s) valide.';

  @override
  String get syncErrAuth =>
      'Le serveur a refusé le nom d\'utilisateur ou le mot de passe.';

  @override
  String syncErrNetwork(String detail) {
    return 'Impossible de joindre le serveur : $detail';
  }

  @override
  String syncErrServer(String detail) {
    return 'Le serveur a répondu par une erreur : $detail';
  }

  @override
  String get syncErrTls => 'Le certificat du serveur n\'est pas approuvé.';

  @override
  String get syncTlsTitle => 'Certificat de serveur inconnu';

  @override
  String syncTlsBody(String fp) {
    return 'Le système n\'approuve pas le certificat de ce serveur. S\'il s\'agit de votre propre serveur avec un certificat auto-signé, comparez cette empreinte avec celle affichée sur le serveur, et ne l\'approuvez que si elles correspondent exactement.\n\nSHA-256\n$fp';
  }

  @override
  String get syncTlsTrust => 'Approuver ce certificat';

  @override
  String get syncHttpPrivateTitle => 'Connexion non chiffrée';

  @override
  String get syncHttpPrivateBody =>
      'Cette adresse est en HTTP simple sur un réseau privé. Vos données de compte restent chiffrées de bout en bout, mais le mot de passe du serveur circule en clair sur votre réseau.';

  @override
  String get syncHttpPublicTitle => 'HTTP en clair sur Internet';

  @override
  String get syncHttpPublicBody =>
      'Cette adresse est publique et la connexion ne serait pas chiffrée : n\'importe qui entre vous et le serveur peut lire le mot de passe du serveur et se connecter à votre serveur. Les données de compte restent chiffrées. Utilisez plutôt HTTPS ou une adresse de réseau local — ne continuez que si vous acceptez ce risque.';

  @override
  String get syncHttpPublicHold => 'Appui long pour autoriser quand même';

  @override
  String get syncContinue => 'Continuer';

  @override
  String get syncPassphraseNewTitle =>
      'Définir une phrase secrète de synchronisation';

  @override
  String get syncPassphraseNewBody =>
      'Tout est chiffré avec cette phrase secrète avant l\'envoi ; la phrase elle-même ne quitte jamais vos appareils.\n\nSi vous la perdez, personne ne pourra récupérer les données synchronisées — il n\'existe aucune réinitialisation. Au moins 8 caractères ; la longueur compte plus que les symboles.';

  @override
  String get syncPassphraseExistingTitle =>
      'Saisissez la phrase secrète de synchronisation';

  @override
  String syncPassphraseExistingBody(int count) {
    return 'Ce dossier contient déjà une bibliothèque de synchronisation avec $count compte(s). Saisissez la phrase secrète utilisée à sa création.';
  }

  @override
  String get syncPassphraseLabel => 'Phrase secrète de synchronisation';

  @override
  String get syncPassphraseConfirmLabel => 'Confirmer la phrase secrète';

  @override
  String get syncPassphraseTooShort => 'Au moins 8 caractères.';

  @override
  String get syncPassphraseMismatch =>
      'Les phrases secrètes ne correspondent pas.';

  @override
  String get syncPassphraseWrong =>
      'Cette phrase secrète n\'ouvre pas cette bibliothèque.';

  @override
  String get syncPreviewTitle => 'Connecter la bibliothèque de synchronisation';

  @override
  String get syncPreviewEmpty =>
      'Après la connexion, choisissez l’envoi ou le téléchargement sur la page de synchronisation. Sélectionnez séparément les éléments dans les paramètres avancés.';

  @override
  String syncPreviewPull(int count) {
    return 'À télécharger vers cet appareil : $count compte(s)';
  }

  @override
  String syncPreviewPush(int count) {
    return 'À envoyer depuis cet appareil : $count compte(s)';
  }

  @override
  String syncPreviewConflict(int count) {
    return 'Présents des deux côtés avec un contenu différent : $count — vous choisirez compte par compte après la connexion';
  }

  @override
  String get syncStart => 'Connecter';

  @override
  String get syncDoneTitle => 'Bibliothèque de synchronisation connectée';

  @override
  String get syncDoneBody =>
      'Choisissez l’envoi ou le téléchargement sur la page de synchronisation. Le téléchargement fusionne les données distantes et conserve les comptes et favoris propres à cet appareil.';

  @override
  String get syncDone => 'Terminé';

  @override
  String get syncNeedsPassphrase =>
      'La phrase secrète enregistrée ne correspond plus à la bibliothèque distante — saisissez-la à nouveau.';

  @override
  String get syncEnterPassphrase => 'Saisir la phrase secrète';

  @override
  String get syncConditionalWarn =>
      'Ce serveur ignore les écritures conditionnelles : deux appareils qui synchronisent au même moment peuvent s\'écraser mutuellement. La synchronisation fonctionne quand même ; évitez les modifications simultanées sur deux appareils.';

  @override
  String get syncConflictsTitle => 'Conflits';

  @override
  String get syncConflictTrashNote =>
      'La version que vous écartez est conservée 30 jours dans la corbeille de synchronisation.';

  @override
  String get syncConflictEditEdit => 'Modifié sur les deux appareils';

  @override
  String get syncConflictEditDelete =>
      'Modifié ici, supprimé sur un autre appareil';

  @override
  String get syncConflictDeleteEdit =>
      'Supprimé ici, modifié sur un autre appareil';

  @override
  String get syncConflictKeepLocal => 'Garder la version locale';

  @override
  String get syncConflictKeepRemote => 'Garder la version distante';

  @override
  String get syncConflictLocalSide => 'Cet appareil';

  @override
  String get syncConflictRemoteSide => 'Autre appareil';

  @override
  String get syncDeleted => 'Supprimé';

  @override
  String get syncConflictHasPassword => 'Mot de passe enregistré';

  @override
  String get syncConflictNoPassword => 'Aucun mot de passe enregistré';

  @override
  String get syncAutoTitle => 'Envoi automatique';

  @override
  String get syncAutoDesc =>
      'Envoie les éléments sélectionnés au démarrage et après chaque modification. Le téléchargement reste manuel.';

  @override
  String get syncPasswordsTitle => 'Inclure les mots de passe des comptes';

  @override
  String get syncPasswordsDesc =>
      'Concerne l’envoi des comptes. Les modifications prennent effet au prochain envoi de comptes.';

  @override
  String get syncAppSettingsTitle =>
      'Synchroniser les réglages de l’application';

  @override
  String get syncAppSettingsDesc =>
      'Préférences d’apparence et de comportement uniquement. Les favoris et abonnements se sélectionnent séparément. La langue, la taille du texte et le démarrage automatique de l’accélération restent propres à chaque appareil.';

  @override
  String get syncNowButton => 'Synchroniser maintenant';

  @override
  String get syncViewRemote => 'Voir la bibliothèque distante';

  @override
  String get syncRemoteEmpty => 'La bibliothèque distante est vide.';

  @override
  String get syncRemoteDevices => 'Appareils';

  @override
  String get syncTrashTitle => 'Corbeille de synchronisation';

  @override
  String get syncTrashEmpty =>
      'Vide. Tout ce que la synchronisation supprime ou remplace est conservé ici pendant 30 jours.';

  @override
  String get syncTrashRestore => 'Restaurer';

  @override
  String get syncTrashRestored => 'Compte restauré.';

  @override
  String get syncTrashRestoreFailed =>
      'Impossible de déchiffrer cette entrée avec la phrase secrète actuelle.';

  @override
  String get syncTrashReasonRemoteDelete => 'supprimé par un autre appareil';

  @override
  String get syncTrashReasonConflict => 'remplacé lors d\'un conflit';

  @override
  String get syncChangePassphrase =>
      'Modifier la phrase secrète de synchronisation';

  @override
  String get syncPassphraseChanged =>
      'Phrase secrète modifiée ; tout a été rechiffré. Les autres appareils demanderont la nouvelle phrase secrète.';

  @override
  String syncPassphraseChangeFailed(String reason) {
    return 'Phrase secrète non modifiée : $reason';
  }

  @override
  String get syncDisconnect => 'Déconnecter la synchronisation';

  @override
  String get syncDisconnectBody =>
      'Cet appareil cesse de synchroniser. La bibliothèque distante peut rester pour vos autres appareils — ou être entièrement supprimée du serveur.';

  @override
  String get syncDisconnectKeep => 'Conserver les données distantes';

  @override
  String get syncDisconnectDeleteHold =>
      'Appui long pour supprimer les données distantes';

  @override
  String get netErrTls =>
      'Impossible d\'ouvrir une connexion sécurisée vers Steam. La connexion a été coupée pendant la négociation TLS, ce qui indique en général un réseau qui la filtre ou qui est instable. Essayez un autre réseau — ou un proxy.';

  @override
  String get netErrUnreachable =>
      'Steam est injoignable. Vérifiez votre connexion, puis réessayez.';

  @override
  String get netErrTimeout =>
      'Steam n\'a pas répondu à temps. Le réseau est peut-être lent ou filtré.';

  @override
  String get netErrCert =>
      'Le certificat de Steam n\'a pas été reconnu, GooeSteamKit a donc fermé la connexion. Quelque chose sur ce réseau inspecte peut-être le trafic.';

  @override
  String netErrServer(int code) {
    return 'Steam a renvoyé une erreur ($code). C\'est généralement temporaire — réessayez dans un instant.';
  }

  @override
  String exportSaved(String path) {
    return 'Enregistré dans $path';
  }

  @override
  String get accountSearchHint => 'Rechercher un compte';

  @override
  String get accountSearchEmpty => 'Aucun compte correspondant';

  @override
  String get accountSearchClear => 'Effacer la recherche';

  @override
  String get portableMode => 'Mode portable';

  @override
  String get portableEnable => 'Activer le mode portable';

  @override
  String get portableDisable => 'Désactiver le mode portable';

  @override
  String get portableOnHelp =>
      'Les nouveaux comptes vont dans maFiles à côté de l’application. Les deux bibliothèques sont lues ; la copie portable est prioritaire en cas de doublon.';

  @override
  String get portableOffHelp =>
      'Les nouveaux comptes vont dans AppData. Les deux bibliothèques déverrouillées sont lues ; la copie locale est prioritaire en cas de doublon.';

  @override
  String get portableCopyToUsb =>
      'Copier aussi les comptes locaux dans maFiles à côté de l’application ?';

  @override
  String get portableCopyToLocal =>
      'Recopier aussi les comptes portables dans AppData ?';

  @override
  String get portableCopyHelp =>
      'Les copies sont vérifiées et la source conservée comme sauvegarde. Les comptes déjà présents à destination sont ignorés. Les comptes portables sont exclus de la synchronisation WebDAV de cet ordinateur.';

  @override
  String get portableNoCopy => 'Changer seulement';

  @override
  String get portableCopy => 'Copier et changer';

  @override
  String get portableSetPassword => 'Définir le mot de passe portable';

  @override
  String get portableUnlock => 'Déverrouiller maFiles';

  @override
  String get portablePasswordHelp =>
      'Utilisez un mot de passe distinct d’au moins 12 caractères. Conservez-le : il est nécessaire sur les autres ordinateurs et ne peut pas être réinitialisé.';

  @override
  String get portableUnlockHelp =>
      'Saisissez le mot de passe de cette bibliothèque. Pour un dossier SDA chiffré, utilisez son mot de passe SDA.';

  @override
  String get portableConfirmPassword => 'Confirmer le mot de passe';

  @override
  String get portablePasswordMismatch =>
      'Les mots de passe ne correspondent pas.';

  @override
  String get portableWrongPassword =>
      'Mot de passe incorrect ou bibliothèque impossible à déverrouiller.';

  @override
  String get portableFailed =>
      'L’opération n’a pas abouti. La bibliothèque source a été conservée.';

  @override
  String get portableDone =>
      'Mode modifié. Les comptes source ont été conservés.';

  @override
  String get portableSkipped => 'Comptes existants ignorés';

  @override
  String get portableUnreadable =>
      'Cette bibliothèque est endommagée ou dépend de la clé de l’ancienne installation Windows. Restaurez un export maFile ; les fichiers source sont inchangés.';

  @override
  String get friendsTitle => 'Amis et échanges';

  @override
  String get friendsSearch => 'Rechercher un nom ou SteamID';

  @override
  String get friendsEmpty => 'Aucun ami à afficher';

  @override
  String get friendsProfile => 'Voir le profil Steam';

  @override
  String get friendsTrade => 'Créer une offre d’échange';

  @override
  String get friendsOnline => 'En ligne';

  @override
  String get friendsOffline => 'Hors ligne';

  @override
  String get friendsPlaying => 'En jeu';

  @override
  String get tradeNewTitle => 'Nouvelle offre d’échange';

  @override
  String get tradeYourItems => 'Objets que vous donnez';

  @override
  String get tradeTheirItems => 'Objets que vous recevez';

  @override
  String get tradeSelectItems => 'Sélectionner des objets';

  @override
  String get tradeNote => 'Message (facultatif)';

  @override
  String get tradeReview => 'Vérifier l’offre';

  @override
  String get tradeSend => 'Envoyer l’offre';

  @override
  String get tradeReviewBody =>
      'Vérifiez le SteamID du partenaire, les objets et les quantités des deux côtés. Steam peut demander une confirmation ou retenir les objets.';

  @override
  String get tradeGiftWarning =>
      'Vous donnez ces objets sans rien recevoir en échange.';

  @override
  String get tradeNoItems => 'Aucun objet échangeable disponible ici.';

  @override
  String get tradeMore => 'Charger plus';

  @override
  String get tradeSent => 'Offre envoyée.';

  @override
  String get tradeNeedsMobile =>
      'Offre créée. Effectuez la confirmation mobile dans « En attente ».';

  @override
  String get tradeNeedsEmail =>
      'Offre créée. Suivez les instructions de l’e-mail de Steam pour la confirmer.';

  @override
  String get tradeOpenPending => 'Voir les actions en attente et les offres';

  @override
  String get tradeUnknownResult =>
      'Le résultat de l’envoi est inconnu. Vérifiez vos offres envoyées avant de réessayer pour éviter les doublons.';

  @override
  String get tradeChooseGame => 'Choisir un inventaire';

  @override
  String get tradeQuantity => 'Quantité';

  @override
  String get tradeLoadFailed =>
      'Impossible de charger les amis ou l’inventaire Steam. Actualisez pour réessayer.';

  @override
  String get tradeSendFailed =>
      'Steam n’a pas confirmé l’envoi de l’offre. Vérifiez vos offres avant de réessayer.';

  @override
  String get marketListingActive => 'En vente';

  @override
  String get marketListingOnHold => 'Retenue';

  @override
  String get marketListingPending => 'En attente de confirmation';

  @override
  String get marketListingInactive => 'Inactive';

  @override
  String marketHoldUntil(String date) {
    return 'Retenue jusqu’au $date';
  }

  @override
  String get marketListingsAll => 'Toutes';

  @override
  String get marketCancelConfirm => 'Annuler cette annonce sur le marché ?';

  @override
  String get marketReprice => 'Modifier le prix';

  @override
  String get marketReceivePerUnit => 'Montant reçu par article';

  @override
  String get marketRepriceDecrease =>
      'Steam peut demander une confirmation en cas de baisse du prix.';

  @override
  String get marketRepriced => 'Prix de l’annonce mis à jour.';

  @override
  String get marketRepriceMobile =>
      'Confirmez le changement de prix dans Steam Guard.';

  @override
  String get marketRepriceEmail =>
      'Confirmez le changement de prix par e-mail.';

  @override
  String get marketRepriceCooldown =>
      'Steam limite les changements de prix. Réessayez plus tard.';

  @override
  String get marketRepriceUnconfirmed =>
      'Changement non confirmé. Vérifiez l’annonce avant de réessayer.';

  @override
  String get marketCancelAll => 'Annuler toutes les annonces';

  @override
  String marketCancelAllConfirm(int count) {
    return 'Annuler les $count annonces du marché de ce compte, y compris celles retenues ou en attente de confirmation ? Tous les filtres sont concernés.';
  }

  @override
  String marketCancelAllProgress(int done, int total) {
    return 'Annulation $done/$total';
  }

  @override
  String marketCancelAllResult(int count, int total) {
    return 'Annulations confirmées : $count/$total.';
  }

  @override
  String get marketCancelAllUnconfirmed => 'Non confirmés';

  @override
  String get settingsStartupVerification => 'Vérifier l’identité au démarrage';

  @override
  String get settingsStartupVerificationDesc =>
      'Si cette option est activée, l’ouverture de GooeSteamKit nécessite votre PIN ou l’authentification du système. Sinon, toute personne utilisant cet appareil peut ouvrir GooeSteamKit ; les fichiers locaux des comptes restent chiffrés.';

  @override
  String get settingsStartupVerificationError =>
      'Impossible d’enregistrer le réglage de vérification au démarrage. Vérifiez le stockage sécurisé de l’appareil et réessayez.';

  @override
  String get settingsLockNow => 'Verrouiller maintenant';

  @override
  String get settingsStartupVerificationPinChanged =>
      'Changer le PIN réactive la vérification au démarrage.';

  @override
  String get settingsStartupVerificationDisable =>
      'Désactiver la vérification au démarrage ?';

  @override
  String get dashboardTitle => 'Aperçu du compte';

  @override
  String get dashboardWallet => 'Solde du portemonnaie';

  @override
  String get dashboardPendingBalance => 'Fonds en attente';

  @override
  String get dashboardUnavailable => 'Indisponible';

  @override
  String get dashboardMarket => 'Inventaire et marché';

  @override
  String get dashboardTools => 'Outils du compte';

  @override
  String get dashboardCustomize => 'Disposition de l’aperçu';

  @override
  String get dashboardViewAll => 'Tout voir';

  @override
  String get dashboardNoListings => 'Aucune annonce sur le marché.';

  @override
  String get dashboardFetchFailed =>
      'Impossible de charger ces informations. Actualisez pour réessayer.';

  @override
  String get dashboardSaveFailed =>
      'Impossible d’enregistrer la préférence d’affichage.';

  @override
  String get backupCodesTitle => 'Codes de connexion de secours';

  @override
  String get backupCodesAccountCheck =>
      'Votre navigateur peut être connecté à un autre compte Steam. Avant de générer les codes, vérifiez que le nom du compte correspond à celui indiqué ci-dessus.';

  @override
  String get backupCodesHow => 'Obtenir des codes auprès de Steam';

  @override
  String get backupCodesSteps =>
      '1. Ouvrez les paramètres Steam Guard avec le bouton ci-dessous.\n2. Connectez-vous au compte indiqué ci-dessus.\n3. Choisissez l’option permettant d’obtenir des codes de secours Steam Guard.\n4. Effectuez la vérification demandée par Steam et conservez les codes générés en lieu sûr.';

  @override
  String get backupCodesExplanation =>
      'Ces codes de connexion à usage unique sont distincts du code de suppression de l’authentificateur. Steam les émet et les gère. GooeSteamKit ouvre la procédure officielle sans générer ni stocker ces codes.';

  @override
  String get backupCodesOpenSteam => 'Ouvrir Steam pour obtenir les codes';

  @override
  String get backupCodesCopyLink => 'Copier le lien officiel';

  @override
  String get backupCodesOpenFailed =>
      'Impossible d’ouvrir le navigateur. Copiez le lien et ouvrez-le manuellement.';

  @override
  String get loginAccountMismatch =>
      'Il s’agit d’un autre compte Steam. Connectez-vous au compte sélectionné ; le compte initial n’a pas été modifié.';

  @override
  String get tradeFromAccount => 'Compte expéditeur';

  @override
  String get tradeToAccount => 'Partenaire d’échange';

  @override
  String get tradeValidationFailed =>
      'L’offre n’a pas été envoyée. Vérifiez les objets et les quantités ; chaque côté est limité à 256 éléments.';

  @override
  String get friendsProfileOpenFailed =>
      'Impossible d’ouvrir le navigateur. Copiez le lien officiel Steam ci-dessous.';

  @override
  String get steamSwitchQrTitle => 'Se connecter avec un compte GooeSteamKit';

  @override
  String get steamSwitchQrHelp =>
      'Choisissez un compte GooeSteamKit, affichez le QR de connexion Steam, scannez-le et vérifiez la demande.';

  @override
  String get steamSwitchQrAccount => 'Compte GooeSteamKit';

  @override
  String get steamSwitchQrNeedsSession =>
      'Reconnectez-vous d’abord à ce compte dans GooeSteamKit. Un code Steam Guard hors ligne seul ne permet pas d’approuver une connexion par QR.';

  @override
  String get steamSwitchQrNoAccounts =>
      'Ajoutez un compte à GooeSteamKit pour utiliser la connexion par QR.';

  @override
  String get approveScreenSelect => 'Sélectionner un QR à l’écran';

  @override
  String get approveScreenHelp =>
      'GooeSteamKit se masquera brièvement. Encadrez le QR de connexion Steam, puis vérifiez le compte et l’appareil avant d’approuver.';

  @override
  String get approveScreenInstruction =>
      'Encadrez un QR de connexion Steam · Échap / clic droit pour annuler';

  @override
  String get approveScreenNoCode =>
      'Aucun QR détecté. Sélectionnez le code entier avec une petite marge et réessayez.';

  @override
  String get approveScreenFailed =>
      'Impossible de capturer l’écran. Réessayez ou collez le lien du QR.';

  @override
  String get approveSessionUnavailable =>
      'Ce QR a expiré ou ses informations de connexion n’ont pas pu être vérifiées. Actualisez-le dans Steam et réessayez.';

  @override
  String get itemMarketActions => 'Options du marché de l’objet';

  @override
  String get itemMarketViewPrice => 'Voir le prix du marché';

  @override
  String get itemMarketOpen => 'Ouvrir le marché Steam';

  @override
  String get itemMarketVolume => 'Volume récent';

  @override
  String get itemMarketReferenceNote =>
      'Prix indicatif par objet sur le marché Steam, et non le montant reçu par le vendeur. Les prix peuvent varier.';

  @override
  String itemMarketCurrency(String currency) {
    return 'Devise : $currency';
  }

  @override
  String get itemMarketNoIdentity => 'Cet objet n’a pas de nom sur le marché.';

  @override
  String get itemMarketOpenFailed =>
      'Impossible d’ouvrir la page du marché Steam.';

  @override
  String get steamClientRunning => 'Steam est lancé';

  @override
  String get steamClientStopped => 'Steam n’est pas lancé';

  @override
  String get steamClientStatusLoading => 'Lecture de l’état de Steam…';

  @override
  String get steamClientStatusUnavailable =>
      'L’état de Steam est temporairement indisponible';

  @override
  String steamClientCurrentAccount(String account) {
    return 'Compte connecté : $account';
  }

  @override
  String get steamClientAccountUnknown =>
      'Compte connecté pas encore identifié';

  @override
  String get steamClientCurrentBadge => 'Compte connecté';

  @override
  String get forkLocalFeaturesTitle => 'Fonctions locales déverrouillées';

  @override
  String get forkLocalFeaturesBody =>
      'Toutes les fonctions locales de cette version dérivée indépendante sont accessibles sans vérification Pro. Les services en ligne et abonnements de l’auteur d’origine ne sont pas inclus.';

  @override
  String get forkPrivacyConsentBody =>
      'Cette version indépendante d’AVA conserve vos comptes Steam et secrets d’authentification sur cet appareil. Les requêtes Steam vont directement à Valve. La synchronisation facultative ne s’active qu’après configuration de votre propre serveur ; les données sont chiffrées localement avant leur envoi. Les fonctions locales ne nécessitent aucune vérification Pro. Cette version n’utilise ni publicité, ni service de paiement, ni recherche de mises à jour du projet d’origine. Les retours ouvrent uniquement les issues GitHub de cette version ; aucun rapport ni journal n’est envoyé automatiquement. Aucun suivi ni analyse d’usage. Lisez la notice de confidentialité ci-dessous. Continuer vaut acceptation.';

  @override
  String get forkUpdateTitle => 'Mises à jour';

  @override
  String forkUpdateCurrentVersion(String version) {
    return 'Version actuelle $version';
  }

  @override
  String get forkUpdateCheck => 'Rechercher une mise à jour';

  @override
  String get forkUpdateChecking => 'Recherche de mises à jour…';

  @override
  String get forkUpdateNoRelease => 'Aucune version publiée disponible';

  @override
  String get forkUpdateUpToDate => 'Votre version est à jour';

  @override
  String forkUpdateAvailable(String version) {
    return 'Nouvelle version $version';
  }

  @override
  String get forkUpdateReleaseNotes => 'Notes de version';

  @override
  String get forkUpdateNoNotes => 'Aucune note de version fournie';

  @override
  String get forkUpdateDownload => 'Télécharger la mise à jour';

  @override
  String forkUpdateDownloading(String progress) {
    return 'Téléchargement : $progress';
  }

  @override
  String get forkUpdateCancelDownload => 'Annuler le téléchargement';

  @override
  String get forkUpdateReady => 'Fichier téléchargé et vérifié';

  @override
  String get forkUpdateInstall => 'Installer la mise à jour';

  @override
  String get forkUpdateInstallTitle => 'Installer cette mise à jour ?';

  @override
  String get forkUpdateInstallAndroid =>
      'Le programme d’installation du système va s’ouvrir. Autorisez GooeSteamKit à installer des applications si nécessaire, puis suivez les instructions.';

  @override
  String get forkUpdateInstallWindows =>
      'Le programme d’installation va s’ouvrir et GooeSteamKit va se fermer. Terminez votre travail en cours, puis suivez les instructions.';

  @override
  String get forkUpdateInstallConfirm => 'Continuer l’installation';

  @override
  String get forkUpdateInstallStarted =>
      'Programme d’installation ouvert ; suivez ses instructions';

  @override
  String get forkUpdateCheckFailed =>
      'Impossible de rechercher les mises à jour. Réessayez plus tard.';

  @override
  String get forkUpdateDownloadFailed => 'Échec du téléchargement. Réessayez.';

  @override
  String get forkUpdateHashFailed =>
      'Vérification échouée ; installation bloquée. Téléchargez à nouveau le fichier.';

  @override
  String get forkUpdateInstallFailed =>
      'Impossible d’ouvrir le programme d’installation.';

  @override
  String get forkUpdateNoCompatibleAsset =>
      'Aucun fichier d’installation compatible avec cet appareil';

  @override
  String get forkUpdateUnverifiable =>
      'Sans somme de contrôle fiable, le téléchargement et l’installation sont bloqués';

  @override
  String get forkUpdateInvalidMetadata =>
      'Informations de publication incomplètes ou invalides. Réessayez plus tard.';

  @override
  String get forkUpdateUnsupported =>
      'La mise à jour intégrée n’est pas prise en charge sur cet appareil';

  @override
  String get forkUpdateCancelled => 'Téléchargement annulé';

  @override
  String get forkUpdatePermissionRequired =>
      'Autorisez GooeSteamKit à installer des applications, puis revenez ici';

  @override
  String get forkUpdateOpenPermissionSettings =>
      'Autoriser l’installation d’applications';

  @override
  String get forkUpdateWrongPackage =>
      'Ce fichier appartient à une autre application ; installation bloquée';

  @override
  String get forkUpdateSignatureMismatch =>
      'La signature ne correspond pas à cette application ; installation bloquée';

  @override
  String get backupCodesNativeIntro =>
      'Générez ici des codes Steam à usage unique. Steam demande une vérification par SMS du téléphone associé au compte. Les nouveaux codes peuvent remplacer les anciens.';

  @override
  String get backupCodesSendSms => 'Envoyer le SMS de vérification';

  @override
  String get backupCodesSmsPrompt => 'Saisissez le code reçu par SMS de Steam.';

  @override
  String get backupCodesSmsLabel => 'Code de vérification SMS';

  @override
  String get backupCodesGenerate => 'Vérifier et générer les codes';

  @override
  String get backupCodesReady => 'Vos codes de connexion à usage unique';

  @override
  String get backupCodesKeepSafe =>
      'Chaque code est utilisable une fois. Conservez une copie imprimée en lieu sûr. GooeSteamKit ne les enregistre pas ; quitter cette page ou changer d’application efface leur affichage. Steam envoie un e-mail lors de leur génération ou utilisation.';

  @override
  String get backupCodesClear => 'Effacer les codes';

  @override
  String get backupCodesRequestFailed =>
      'Steam n’a pas pu terminer la demande. Aucun nouvel essai automatique. Vérifiez la connexion, puis réessayez manuellement.';

  @override
  String get backupCodesUnexpectedResponse =>
      'Réponse Steam inconnue. Le résultat n’a pas pu être confirmé ; la demande n’a pas été répétée.';

  @override
  String get backupCodesInvalidSms =>
      'Steam a refusé le code. Vérifiez le SMS et réessayez.';

  @override
  String get backupCodesRateLimited =>
      'Steam limite les demandes. Patientez avant de réessayer.';

  @override
  String get backupCodesPhoneRequired =>
      'Steam exige un numéro de téléphone vérifié pour ce compte.';

  @override
  String get backupCodesManualHelp => 'Page officielle Steam (facultatif)';

  @override
  String get steamAccelerationTitle => 'Accélération Steam';

  @override
  String get steamAccelerationDesc =>
      'Le proxy externe est prioritaire. À sa fermeture, la connexion intégrée prend le relais pour les requêtes Steam de GooeSteamKit.';

  @override
  String get steamAccelerationOff => 'Désactivée';

  @override
  String get steamAccelerationLoading => 'Synchronisation de l’abonnement…';

  @override
  String get steamAccelerationStarting => 'Démarrage…';

  @override
  String get steamAccelerationRunning => 'En cours';

  @override
  String get steamAccelerationPaused => 'Accélération intégrée en attente';

  @override
  String get steamAccelerationFailed => 'Accélération indisponible';

  @override
  String get steamAccelerationUnsupported =>
      'Actuellement pris en charge uniquement sous Windows et Android.';

  @override
  String get steamAccelerationConfigured =>
      'Abonnement enregistré sur cet appareil';

  @override
  String get steamAccelerationUnconfigured => 'Aucun abonnement configuré';

  @override
  String get steamAccelerationConfigure => 'Ajouter un abonnement';

  @override
  String get steamAccelerationReplace => 'Remplacer l’abonnement';

  @override
  String get steamAccelerationSubscription => 'URL d’abonnement';

  @override
  String get steamAccelerationSubscriptionHelp =>
      'Ce lien peut contenir des identifiants privés et est stocké de manière sécurisée. Dans Synchronisation → Paramètres avancés, sélectionnez les abonnements et nœuds à envoyer ou télécharger, chiffrés avec votre phrase secrète. Actualisez ensuite les nœuds.';

  @override
  String get steamAccelerationClear => 'Effacer l’abonnement';

  @override
  String get steamAccelerationClearConfirm =>
      'Arrêter l’accélération intégrée et supprimer l’abonnement et les nœuds enregistrés ? Si la synchronisation des réglages est activée, cette suppression sera aussi synchronisée avec vos autres appareils.';

  @override
  String get steamAccelerationSync => 'Actualiser les nœuds';

  @override
  String get steamAccelerationDownloadingCore =>
      'Téléchargement du composant d’accélération…';

  @override
  String get steamAccelerationCoreDownload =>
      'Le téléchargement depuis les miroirs et la source officielle a échoué. Réessayez plus tard.';

  @override
  String get steamAccelerationExternalActiveHelp =>
      'Connexion externe utilisée. Avec le basculement automatique activé, la connexion intégrée prend le relais à sa fermeture.';

  @override
  String get steamAccelerationNodes => 'Nœuds';

  @override
  String get steamAccelerationNoNodes =>
      'Synchronisez l’abonnement pour charger les nœuds disponibles.';

  @override
  String get steamAccelerationNode => 'Nœud sélectionné';

  @override
  String get steamAccelerationStart => 'Activer le basculement';

  @override
  String get steamAccelerationStop => 'Suspendre le basculement';

  @override
  String get steamAccelerationAuto => 'Activer au démarrage';

  @override
  String get steamAccelerationAutoDesc =>
      'Priorité au proxy ou VPN externe, puis à la connexion intégrée. Une pause manuelle dure jusqu’au prochain démarrage.';

  @override
  String get steamAccelerationEnvironment => 'Détection des proxys externes';

  @override
  String get steamAccelerationExternalProxy => 'Proxy système ou PAC détecté';

  @override
  String get steamAccelerationExternalVpn => 'VPN ou tunnel détecté';

  @override
  String get steamAccelerationNoExternal => 'Aucun proxy externe détecté';

  @override
  String get steamAccelerationDetectionUnavailable =>
      'L’état des proxys externes est inconnu ; la connexion intégrée ne démarrera pas. Vérifiez les paramètres du proxy système, puis relancez la vérification.';

  @override
  String get steamAccelerationEnvironmentHelp =>
      'Vérifie les paramètres locaux quand l’application est visible, sans modifier le proxy ou VPN du système.';

  @override
  String steamAccelerationSkipped(int count) {
    return '$count nœuds non pris en charge ont été ignorés.';
  }

  @override
  String get steamAccelerationInvalidSubscription =>
      'Saisissez une URL d’abonnement HTTP ou HTTPS valide.';

  @override
  String get steamAccelerationNetworkError =>
      'Impossible de récupérer l’abonnement. Vérifiez la connexion et réessayez.';

  @override
  String get steamAccelerationUnsupportedSubscription =>
      'L’abonnement ne contient aucun nœud pris en charge. Utilisez un abonnement Clash compatible.';

  @override
  String get steamAccelerationStorageError =>
      'Le stockage sécurisé est indisponible. Le réglage n’a pas pu être enregistré.';

  @override
  String get steamAccelerationCoreUnavailable =>
      'Le composant d’accélération est absent. Installez une version plus récente de l’application.';

  @override
  String get steamAccelerationCoreIntegrity =>
      'La vérification du composant d’accélération a échoué ; son lancement a été bloqué.';

  @override
  String get steamAccelerationStartFailed =>
      'Impossible de démarrer l’accélération. Actualisez la vérification de l’environnement et réessayez.';

  @override
  String get inventorySearch => 'Rechercher des objets';

  @override
  String get inventoryFilterType => 'Type';

  @override
  String get inventoryFilterRarity => 'Rareté / qualité';

  @override
  String get inventoryFilterOther => 'Autres / non classés';

  @override
  String get inventoryFilterNoMatches =>
      'Aucun objet ne correspond aux filtres';

  @override
  String get inventoryFilterLoaded =>
      'Les filtres portent sur les objets chargés. Chargez-en davantage pour inclure le reste.';

  @override
  String get steamConnectionTitle => 'Vérification de connexion';

  @override
  String get steamConnectionNotChecked => 'Non vérifiée';

  @override
  String get steamConnectionChecking => 'Vérification de la connexion…';

  @override
  String get steamConnectionAvailable => 'Connexion disponible';

  @override
  String get steamConnectionPartial =>
      'Certains services Steam sont indisponibles';

  @override
  String get steamConnectionUnavailable => 'Connexion à Steam indisponible';

  @override
  String get steamConnectionCheck => 'Vérifier la connexion';

  @override
  String get steamConnectionApi => 'API de connexion Steam';

  @override
  String get steamConnectionCommunity => 'Communauté et Marché Steam';

  @override
  String get steamConnectionReachable => 'Accessible';

  @override
  String get steamConnectionFailed => 'Échec de la connexion';

  @override
  String get steamConnectionInternal => 'Connexion intégrée';

  @override
  String get steamConnectionExternal => 'Proxy HTTP externe';

  @override
  String get steamConnectionSystem => 'VPN / tunnel externe';

  @override
  String get steamConnectionDirect => 'Connexion directe';

  @override
  String steamConnectionCheckedAt(String time) {
    return 'Dernière vérification : $time';
  }

  @override
  String get steamConnectionNoVpnIcon =>
      'Seules les requêtes Steam dans GooeSteamKit sont redirigées ; Android n’affiche donc pas d’icône VPN. L’application Steam et les autres applications ne sont pas accélérées.';

  @override
  String get steamConnectionScope =>
      'Vérifie l’API et la Communauté Steam via la connexion actuelle de GooeSteamKit, sans identifiants. Le résultat concerne cette vérification, sans surveillance continue.';

  @override
  String tradeSendNotSent(String reason) {
    return 'L’offre n’a pas été envoyée. $reason';
  }

  @override
  String get tradeCheckSendResult => 'Vérifier le résultat de l’envoi';

  @override
  String get tradeSendNotFound =>
      'Aucune nouvelle offre correspondante n’est encore visible. Steam peut mettre du temps à s’actualiser. Vérifiez les offres en attente et envoyées avant de renvoyer.';

  @override
  String tradeSendCheckFailed(String reason) {
    return 'Impossible de vérifier le résultat de l’envoi. $reason';
  }

  @override
  String get tradeSendRejected =>
      'Steam a refusé cette offre sans raison détaillée. Vérifiez les objets sélectionnés et les restrictions d’échange.';

  @override
  String get tradeSendUnreadableResponse =>
      'Steam n’a pas renvoyé de confirmation d’envoi complète.';

  @override
  String get steamConnectionPacHelp =>
      'Un proxy système a été détecté, mais aucun point HTTP ou VPN utilisable. Les scripts PAC ne sont pas évalués. Activez le proxy HTTP ou le VPN dans l’application externe.';

  @override
  String forkUpdateTransferSize(String received, String total) {
    return '$received / $total MiB';
  }

  @override
  String forkUpdateTransferSpeed(String speed, String unit) {
    return '$speed $unit/s';
  }

  @override
  String forkUpdateRemainingSeconds(int seconds) {
    return 'Encore env. $seconds s';
  }

  @override
  String forkUpdateRemainingMinutes(int minutes) {
    return 'Encore env. $minutes min';
  }

  @override
  String get forkUpdateWaitingForData => 'En attente de données…';

  @override
  String get forkUpdateVerifying => 'Vérification du fichier d’installation…';

  @override
  String get forkUpdateConnectionHint =>
      'Le mode automatique utilise GH-Proxy sans démarrer de proxy, puis revient à GitHub si nécessaire. Les fichiers sont vérifiés avec le SHA-256 fourni par GitHub.';

  @override
  String get forkUpdateSourceLabel => 'Source du téléchargement';

  @override
  String get forkUpdateSourceAutomatic => 'Accélération automatique';

  @override
  String get forkUpdateSourceOfficial => 'GitHub officiel';

  @override
  String forkUpdateSourceAccelerated(String provider) {
    return 'Accélération directe · $provider';
  }

  @override
  String get marketTabSearch => 'Marché';

  @override
  String get marketSearchHint => 'Rechercher un objet, par ex. AK-47';

  @override
  String get marketSearchEmpty =>
      'Choisissez un jeu et une devise, puis recherchez un objet. Les données ne sont chargées que lors de la recherche.';

  @override
  String get marketSearchButton => 'Rechercher sur le marché';

  @override
  String get marketSearchAllGames => 'Tous les jeux';

  @override
  String get marketSearchGame => 'Jeu';

  @override
  String get marketSearchCurrency => 'Devise';

  @override
  String get marketSearchNoResults =>
      'Aucun objet trouvé. Essayez une autre recherche.';

  @override
  String get marketSearchMore => 'Charger plus';

  @override
  String marketSearchListings(int count) {
    return 'Annonces : $count';
  }

  @override
  String get marketSearchPriceUnavailable => 'Prix indisponible';

  @override
  String get marketSearchPriceNote =>
      'Les prix indicatifs sont chargés dans la devise sélectionnée uniquement pour les objets visibles et peuvent changer.';

  @override
  String get marketSearchRefreshPrice => 'Actualiser le prix';

  @override
  String get marketSearchRateLimited =>
      'Trop de requêtes vers Steam. Réessayez plus tard.';

  @override
  String get marketSearchUnavailable =>
      'Les objets du marché sont indisponibles pour le moment. Réessayez plus tard.';

  @override
  String marketSearchRequestedCurrency(String currency) {
    return 'Devise demandée : $currency';
  }

  @override
  String get steamConnectionUnresolvedProxy => 'Proxy système indisponible';

  @override
  String get steamDesktopLoginButton => 'Ouvrir Steam et se connecter';

  @override
  String get steamDesktopLoginHelp =>
      'Ouvrez Steam avec le compte sélectionné ou passez à ce compte, puis approuvez automatiquement le code QR de la fenêtre de connexion Steam de cet ordinateur. Quittez d’abord les jeux en cours.';

  @override
  String get steamDesktopLoginPreparing => 'Préparation du compte sélectionné…';

  @override
  String get steamDesktopLoginWaitingQr =>
      'En attente du code QR de connexion Steam de cet ordinateur…';

  @override
  String get steamDesktopLoginApproving =>
      'Approbation de la connexion sur cet ordinateur…';

  @override
  String get steamDesktopLoginWaitingAccount =>
      'Vérification de la connexion à Steam…';

  @override
  String get steamDesktopLoginComplete =>
      'Le compte actuel du client Steam a été vérifié et correspond au compte sélectionné.';

  @override
  String get steamDesktopLoginManual =>
      'Steam est ouvert, mais son code QR de connexion local n’a pas pu être vérifié. Utilisez l’option de scan QR ci-dessous pour continuer.';

  @override
  String get steamDesktopLoginUnconfirmed =>
      'Une demande d’approbation de connexion a été envoyée, mais la connexion à Steam n’est pas encore confirmée. Vérifiez la fenêtre Steam, puis actualisez l’état.';

  @override
  String get steamDesktopLoginCancelled => 'Connexion automatique arrêtée';

  @override
  String get steamDesktopLoginCancel => 'Arrêter l’approbation automatique';

  @override
  String get steamDesktopLoginWrongAccount =>
      'Steam est connecté à un autre compte. L’approbation automatique a été arrêtée.';

  @override
  String get steamClientOpen => 'Ouvrir Steam';

  @override
  String get steamSwitchLaunchFailed =>
      'Impossible de démarrer Steam. Vérifiez le chemin d’installation et assurez-vous que Steam peut fonctionner normalement.';

  @override
  String get steamSwitchFileAccessFailed =>
      'Impossible de sauvegarder ou de modifier les paramètres de Steam. Vérifiez les droits de lecture et d’écriture du dossier d’installation.';

  @override
  String get steamDesktopLoginSession =>
      'Steam est ouvert. Connexion au compte sélectionné…';

  @override
  String get steamSwitchInspecting =>
      'Vérification de Steam sur cet ordinateur';

  @override
  String steamSwitchErrorDetails(
    String stage,
    String code,
    String systemError,
  ) {
    return 'Étape : $stage ; code d’erreur : $code ; Windows : $systemError.';
  }

  @override
  String get approveScreenBusy =>
      'Une autre capture d’écran est en cours. Terminez-la ou annulez-la d’abord.';

  @override
  String get approveScreenDisplayChanged =>
      'La disposition des écrans a changé. Sélectionnez à nouveau la zone du code QR.';

  @override
  String get approveScreenRegionTooLarge =>
      'La zone sélectionnée est trop grande. Sélectionnez uniquement la zone du code QR.';

  @override
  String approveScreenFailedDetail(String detail) {
    return 'Impossible de capturer l’écran. Réessayez. Détails de l’erreur : $detail.';
  }

  @override
  String get marketFavoriteTitle => 'Favorites';

  @override
  String get marketFavoriteAdd => 'Add to favorites';

  @override
  String get marketFavoriteRemove => 'Remove from favorites';

  @override
  String get marketFavoriteEmpty =>
      'Save items from market search to see their prices here without searching again.';

  @override
  String get marketFavoriteSaveFailed =>
      'Could not load or save market favorites. Please try again.';

  @override
  String get syncCompareTitle => 'Compare local and remote';

  @override
  String get syncCompareRefresh => 'Refresh comparison';

  @override
  String get syncCompareHelp =>
      'Compare each item before choosing a direction. Newer means changed since the last shared version; times below are last sync times, for reference. Pull or upload affects only the selected row.';

  @override
  String get syncComparePasswordChangePending =>
      'Les paramètres de synchronisation des mots de passe ont changé. Retournez à la page de synchronisation, sélectionnez les comptes et cliquez sur Synchroniser maintenant pour appliquer la modification. Vous pouvez toujours comparer les différences et télécharger les données.';

  @override
  String get syncCompareStale =>
      'Local or remote data changed. Refresh the comparison before trying again.';

  @override
  String get syncCompareFailed =>
      'Comparison or transfer failed. Check the connection and sync passphrase, then refresh. No successful transfer has been confirmed.';

  @override
  String get syncCompareSame => 'Same content';

  @override
  String get syncCompareLocalOnly => 'Only on this device';

  @override
  String get syncCompareRemoteOnly => 'Only on remote';

  @override
  String get syncCompareLocalNewer => 'Local has newer changes';

  @override
  String get syncCompareRemoteNewer => 'Remote has newer changes';

  @override
  String get syncCompareBothChanged =>
      'Different on both sides — choose a direction';

  @override
  String get syncCompareRemoteDeleted =>
      'Deleted on remote; upload restores this account';

  @override
  String get syncCompareSettings =>
      'Settings, favorites and acceleration subscription';

  @override
  String get syncCompareSettingsConflict =>
      'Settings changed on both devices. Compare before choosing upload or pull.';

  @override
  String get syncComparePull => 'Pull remote → local';

  @override
  String get syncCompareUpload => 'Upload local → remote';

  @override
  String get syncCompareHidden => 'Changed private value (hidden)';

  @override
  String get syncCompareCurrency => 'Market currency';

  @override
  String get syncCompareFavorites => 'Market favorites';

  @override
  String get syncCompareSubscription => 'Acceleration subscription URL';

  @override
  String get syncCompareNodes => 'Acceleration node configuration';

  @override
  String get syncCompareSelectedNode => 'Selected acceleration node';

  @override
  String get marketFavoriteSearch => 'Search';

  @override
  String get inventoryCooldownDetails => 'Trade and market restrictions';

  @override
  String inventoryCooldownUntil(String time) {
    return 'Cooldown until $time';
  }

  @override
  String get inventoryCooldownTradable => 'Tradable';

  @override
  String get inventoryCooldownNotTradable => 'Not tradable';

  @override
  String get inventoryCooldownMarketable => 'Marketable';

  @override
  String get inventoryCooldownLocalTime =>
      'Time shown in your device’s local time zone.';

  @override
  String get inventoryCooldownUnknown =>
      'Steam has not provided a readable unlock time. No date is estimated.';

  @override
  String get inventoryCooldownElapsed =>
      'This date has passed. Refresh the inventory to check Steam’s current restrictions.';

  @override
  String inventoryCooldownRemaining(int days, int hours, int minutes) {
    return 'Remaining: ${days}d ${hours}h ${minutes}m';
  }

  @override
  String get deviceRevokeOthersAction => 'Revoke other device authorizations';

  @override
  String deviceRevokeOthersConfirm(int count) {
    return 'Revoke the $count other device authorizations listed below? Keep the current GooeSteamKit session. Those devices will need to sign in again. This does not remove your Steam authenticator.';
  }

  @override
  String get deviceRevokeOthersCurrentUnknown =>
      'The current GooeSteamKit session could not be identified. Refresh before revoking device authorizations.';

  @override
  String get deviceRevokeOthersNone =>
      'No other device authorizations to revoke.';

  @override
  String get deviceRevokeOthersBusy => 'Revoking other device authorizations…';

  @override
  String deviceRevokeOthersDone(int count) {
    return 'Confirmed: $count other device authorizations revoked.';
  }

  @override
  String deviceRevokeOthersPartial(int done, int failed) {
    return 'Confirmed revoked: $done. Not completed or not confirmed: $failed. Check the details below and the refreshed device list before trying again.';
  }

  @override
  String get accountCopyInfoTitle => 'Copy account information';

  @override
  String get accountCopyPersonaName => 'Copy Steam nickname';

  @override
  String get accountCopyLoginName => 'Copy login name';

  @override
  String get accountCopyUnavailable => 'Unavailable';

  @override
  String get accountCopyFailed => 'Could not copy. Please try again.';

  @override
  String get notificationsTitle => 'Steam notifications';

  @override
  String get notificationsInboxTab => 'Notifications';

  @override
  String get notificationsRequestsTab => 'Friend requests';

  @override
  String get notificationsEmpty => 'No notifications.';

  @override
  String get notificationsRequestsEmpty => 'No pending friend requests.';

  @override
  String get notificationsMarkRead => 'Mark as read';

  @override
  String get notificationsMarkAllRead => 'Mark this list as read';

  @override
  String get notificationsHide => 'Ignore notification';

  @override
  String get notificationsItemTitle => 'Steam notification';

  @override
  String get notificationsItemFallback =>
      'No displayable details are available for this notification type.';

  @override
  String get notificationsOpenSteam => 'View in Steam';

  @override
  String get notificationsAcceptRequest => 'Accept';

  @override
  String get notificationsRejectRequest => 'Decline';

  @override
  String get notificationsActionUnconfirmed =>
      'The result could not be confirmed. Refresh to check before trying again.';

  @override
  String get notificationsActionDone => 'Updated.';

  @override
  String get notificationsLoadFailed =>
      'Could not load notifications. Please refresh or sign in again.';

  @override
  String get notificationsOpenFailed => 'Could not open Steam.';

  @override
  String get notificationsUnread => 'Unread';

  @override
  String get notificationsSessionChanged =>
      'The account session changed. Refresh this list before continuing.';

  @override
  String confirmationBadgeCount(int count) {
    return '$count pending confirmations';
  }

  @override
  String get confirmationBadgeUnknown =>
      'Pending confirmations have not been checked.';

  @override
  String confirmationBadgeStale(int count) {
    return 'Last checked: $count pending confirmations. Refresh to check again.';
  }

  @override
  String get notificationsTypeGift => 'Gift';

  @override
  String get notificationsTypeComment => 'Comment';

  @override
  String get notificationsTypeInventory => 'Inventory item';

  @override
  String get notificationsTypeFriend => 'Friend request';

  @override
  String get notificationsTypeSale => 'Promotion';

  @override
  String get notificationsTypeWishlist => 'Wishlist';

  @override
  String get notificationsTypeTrade => 'Trade offer';

  @override
  String get notificationsTypeAccount => 'Account notice';

  @override
  String get notificationsTypeSupport => 'Steam Support';

  @override
  String get notificationsTypeModeration => 'Moderation notice';

  @override
  String get notificationsTypeFamily => 'Family invitation';

  @override
  String get notificationsTypePlaytest => 'Playtest invitation';

  @override
  String get notificationsTypeTradeReversal => 'Trade reversal';

  @override
  String get notificationsTypeReport => 'Report result';

  @override
  String get notificationsNoUnread => 'No unread notifications.';

  @override
  String notificationsHistory(int count) {
    return 'Read notifications ($count)';
  }

  @override
  String get notificationsCollapseHistory => 'Hide read notifications';

  @override
  String notificationsInventoryReceived(String game) {
    return 'New inventory item in $game.';
  }

  @override
  String get notificationsItemLoading => 'Loading item details…';

  @override
  String get notificationsItemUnavailable =>
      'Item details are currently unavailable.';

  @override
  String get notificationsOpenInventory => 'View inventory';

  @override
  String get notificationsFriendSummary =>
      'Open friend requests to check and respond to current invitations.';

  @override
  String get notificationsTradeSummary =>
      'Open trade offers to view the items and current status.';

  @override
  String get deviceRevokeOthersVerifyPending =>
      'Removal could not be verified in the refreshed device list. Refresh and check before trying again.';

  @override
  String get dashboardFriends => 'Amis';

  @override
  String get dashboardInventory => 'Inventaire';

  @override
  String get dashboardFavorites => 'Favoris du marché';

  @override
  String get dashboardCardsDescription =>
      'Choisissez les cartes du résumé. Les cartes désactivées ne sont pas chargées. L’accueil mobile reste compact.';

  @override
  String dashboardFriendsSummary(int total, int online) {
    return '$total amis · $online en ligne';
  }

  @override
  String dashboardInventorySummary(int games, int items) {
    return '$games inventaires · $items objets';
  }

  @override
  String get dashboardFavoritesEmpty =>
      'Aucun favori du marché pour le moment.';

  @override
  String get dashboardInventoryEmpty => 'Aucun inventaire à afficher.';

  @override
  String get dashboardFriendsEmpty => 'Aucun ami pour le moment.';

  @override
  String get dashboardFavoritesMore => 'Voir tous les favoris';

  @override
  String dashboardFavoritesPriceNote(String currency) {
    return 'Devise : $currency · Offre la moins chère';
  }

  @override
  String dashboardCardsLimited(int count) {
    return 'Aperçu des $count premiers éléments';
  }

  @override
  String get dashboardEditLayout => 'Ajuster la position et la taille';

  @override
  String get dashboardFinishLayout => 'Terminer les ajustements';

  @override
  String get dashboardLayoutHelp =>
      'Faites glisser la poignée pour déplacer une carte, puis son coin inférieur droit pour régler sa largeur et sa hauteur. Terminez dans Disposition de l’aperçu.';

  @override
  String get dashboardLayoutHelpMobile =>
      'Faites glisser la poignée pour déplacer une carte vers le haut ou le bas, puis son coin inférieur droit pour régler sa hauteur. Terminez dans Disposition de l’aperçu.';

  @override
  String get dashboardResetLayout => 'Réinitialiser la disposition';

  @override
  String get dashboardDragCard => 'Déplacer la carte';

  @override
  String get dashboardResizeCard => 'Ajuster la taille';

  @override
  String get dashboardLayoutSettingsHint =>
      'Ouvrez Disposition de l’aperçu dans l’aperçu du compte pour déplacer ou redimensionner les cartes.';

  @override
  String get syncAdvancedOptions => 'Paramètres avancés';

  @override
  String get syncUploadItems => 'Éléments à synchroniser (envoi)';

  @override
  String get syncPullItems => 'Éléments à télécharger';

  @override
  String get syncItemAccounts => 'Comptes et authentificateurs';

  @override
  String get syncItemSettings => 'Paramètres de l’application';

  @override
  String get syncItemFavorites => 'Favoris du marché et devise';

  @override
  String get syncItemAcceleration => 'Abonnements d’accélération et nœuds';

  @override
  String get syncSelectionEmpty => 'Aucun élément sélectionné';

  @override
  String get syncSelectionHelp =>
      'La sélection est enregistrée automatiquement. La modifier ne lance aucun transfert.';

  @override
  String get syncUploadHelp =>
      'Envoie les éléments sélectionnés au serveur. Les données locales restent inchangées.';

  @override
  String get syncPullHelp =>
      'Télécharge et fusionne les éléments sélectionnés. Conserve les comptes et favoris présents uniquement sur cet appareil.';

  @override
  String get syncPullNow => 'Télécharger maintenant';

  @override
  String get syncPulling => 'Téléchargement…';

  @override
  String get syncOptionsSaveFailed =>
      'Impossible d’enregistrer les options. Réessayez.';

  @override
  String get syncUploaded => 'Éléments envoyés';

  @override
  String get syncPulled => 'Éléments téléchargés';

  @override
  String get syncPartialRetry =>
      'Les éléments terminés sont conservés. Vous pouvez réessayer les éléments restants.';

  @override
  String dashboardCachedAt(String time) {
    return 'Actualisation impossible. Données de $time.';
  }

  @override
  String get approveRememberPassword =>
      'Mémoriser mon mot de passe sur cet appareil';

  @override
  String get approvePickImage => 'Choisir un QR code dans la galerie';

  @override
  String get approveNoQrInImage => 'Aucun QR code trouvé dans cette image.';

  @override
  String get marketWatchImport => 'Importer depuis Steam';

  @override
  String get marketWatchImportEmpty => 'Aucun article Steam à importer.';

  @override
  String get marketDepth => 'Ordres et ventes';

  @override
  String get marketBid => 'Meilleure offre';

  @override
  String get marketContents => 'Contenu';

  @override
  String get marketOffers => '20 premières offres · Devise Steam';

  @override
  String get marketWear => 'Usure';

  @override
  String get marketBuyOrders => 'Ordres d’achat';

  @override
  String get marketNoOrders => 'Aucun ordre d’achat';

  @override
  String get marketTransactions => 'Historique du marché';

  @override
  String get marketDiscardChange => 'Annuler la modification du prix';

  @override
  String get marketDiscardHint =>
      'Annuler le changement de prix et conserver l’annonce ?';

  @override
  String get marketDiscarded => 'Modification annulée.';

  @override
  String get marketDifference => 'Écart avec le prix le plus bas';

  @override
  String get marketRepricePending => 'Modification en attente';

  @override
  String get marketFeesUnavailable =>
      'Les frais Steam sont indisponibles. Impossible de calculer le prix d’achat.';

  @override
  String get marketInexactPrice =>
      'Ce prix ne respecte pas les règles de Steam. Essayez un autre montant.';

  @override
  String get marketSteamFee => 'Frais Steam';

  @override
  String get marketPublisherFee => 'Frais du jeu';

  @override
  String get marketAutoConfirmInfo =>
      'Seules les offres dont l’identifiant correspond sont confirmées automatiquement. Confirmez les autres manuellement.';

  @override
  String get marketWatchSave => 'Enregistrer la recherche';

  @override
  String get marketWatchQueries => 'Recherches enregistrées';

  @override
  String get marketWatchEdit => 'Modifier le favori';

  @override
  String get marketWatchAlias => 'Nom affiché';

  @override
  String get marketWatchGroup => 'Groupe';

  @override
  String get marketWatchGroups => 'Tous les groupes';

  @override
  String get marketWatchUngrouped => 'Sans groupe';

  @override
  String get marketWatchReorder => 'Faire glisser pour réorganiser';

  @override
  String get marketWatchFilters => 'Filtrer et trier';

  @override
  String get marketWatchSort => 'Trier par';

  @override
  String get marketWatchDefault => 'Ordre de Steam';

  @override
  String get marketWatchMin => 'Prix minimal';

  @override
  String get marketWatchMax => 'Prix maximal';

  @override
  String get marketWatchPriceAsc => 'Prix croissant';

  @override
  String get marketWatchPriceDesc => 'Prix décroissant';

  @override
  String get marketWatchRangeError => 'Vérifiez la plage de prix.';

  @override
  String get marketWatchScope =>
      'Les filtres et le tri s’appliquent aux résultats chargés. Les prix sont vérifiés à l’affichage.';

  @override
  String get marketWatchTrendUp => 'Plus forte hausse';

  @override
  String get marketWatchTrendDown => 'Plus forte baisse';

  @override
  String get marketWatchTrendNote =>
      'Évolution par rapport au prix précédent dans la même devise sur cet écran. Les articles sans deux prix passent en dernier.';

  @override
  String get marketHistoryBought => 'Achat';

  @override
  String get marketHistorySold => 'Vente';

  @override
  String get marketHistoryListed => 'Mise en vente';

  @override
  String get marketHistoryRemoved => 'Retrait';

  @override
  String get marketHistoryOther => 'Activité du marché';

  @override
  String get marketHistoryEmpty => 'Aucune transaction sur cette page.';

  @override
  String get marketHistoryFailed =>
      'Impossible de charger l’historique du marché. Réessayez plus tard.';
}

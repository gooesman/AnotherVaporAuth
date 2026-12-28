// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get steamSwitchTitle => 'Cambiar de cuenta de Steam';

  @override
  String get steamSwitchUnifiedHelp =>
      'Select an account and switch to open Steam and sign in. Imported accounts use remembered Steam sign-in details first, then automatically approve the new local login QR code when an online session is available. Accounts not imported here can use their remembered Steam sign-in. Please exit running games first.';

  @override
  String get steamSwitchHelp =>
      'Cambia entre cuentas que ya hayan iniciado sesión en Steam en este PC y cuyos datos de acceso estén guardados. Importar un autenticador a GooeSteamKit no inicia sesión con esa cuenta en el cliente de Steam.';

  @override
  String get steamSwitchPath => 'Carpeta de instalación de Steam';

  @override
  String get steamSwitchNotFound =>
      'No se encontró Steam. Selecciona steam.exe para indicar dónde está instalado.';

  @override
  String get steamSwitchBrowse => 'Seleccionar steam.exe';

  @override
  String get steamSwitchNoAccounts =>
      'No se encontraron cuentas de Steam guardadas en este PC. Inicia sesión en Steam, activa la opción de recordar los datos de acceso y actualiza la lista.';

  @override
  String get steamSwitchNoMatch =>
      'La cuenta seleccionada aún no tiene un registro de inicio de sesión en este equipo. Usa el inicio de sesión con un clic de arriba. Cuando Steam recuerde los datos de acceso, actualiza la lista para cambiar de cuenta desde ella.';

  @override
  String get steamSwitchNeedsLogin =>
      'Inicia sesión con esta cuenta en Steam, activa la opción de recordar los datos de acceso y actualiza la lista.';

  @override
  String get steamSwitchButton => 'Cambiar de cuenta';

  @override
  String steamSwitchConfirm(String account) {
    return 'Steam se cerrará y se reiniciará para iniciar sesión como $account. Primero cierra tus juegos y espera a que termine la sincronización de las partidas guardadas en Steam Cloud. ¿Continuar?';
  }

  @override
  String get steamSwitchStopping => 'Esperando a que Steam se cierre…';

  @override
  String get steamSwitchBackingUp =>
      'Creando una copia de seguridad de los ajustes de Steam…';

  @override
  String get steamSwitchConfiguring => 'Seleccionando la cuenta de Steam…';

  @override
  String get steamSwitchStarting => 'Iniciando Steam…';

  @override
  String get steamSwitchRestoring => 'Restaurando los ajustes de Steam…';

  @override
  String get steamSwitchLaunched =>
      'Steam se ha iniciado. Comprueba en el cliente qué cuenta ha iniciado sesión. Vuelve a iniciar sesión si se te solicita.';

  @override
  String get steamSwitchBackup =>
      'Ubicación de la copia de seguridad de los ajustes';

  @override
  String get steamSwitchInvalidPath =>
      'No se pudo leer esta instalación de Steam o sus ajustes. Selecciona el archivo steam.exe correcto e inténtalo de nuevo.';

  @override
  String get steamSwitchCloseFailed =>
      'Steam no pudo cerrarse normalmente. Cierra Steam manualmente e inténtalo de nuevo.';

  @override
  String get steamSwitchBusy =>
      'Ya hay otro cambio de cuenta en curso. Inténtalo de nuevo en unos instantes.';

  @override
  String get steamSwitchChanged =>
      'Los ajustes de Steam cambiaron durante la operación. Cierra Steam, actualiza la lista e inténtalo de nuevo.';

  @override
  String get steamSwitchFailed =>
      'No se pudo completar el cambio de cuenta. Comprueba Steam e inténtalo de nuevo.';

  @override
  String get steamSwitchRecoveryNeeded =>
      'El cambio de cuenta falló y no se pudieron restaurar algunos ajustes. Conserva la copia de seguridad indicada abajo y restaura los ajustes antes de volver a intentarlo.';

  @override
  String get appTitle => 'GooeSteamKit';

  @override
  String get navAccounts => 'Cuentas';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get unlockTitle => 'Desbloquear';

  @override
  String get unlockPrompt => 'Introduce tu clave de cifrado';

  @override
  String get unlockButton => 'Desbloquear';

  @override
  String get unlockInvalid => 'Esa clave no es válida.';

  @override
  String get unlockWithBiometric =>
      'Desbloquear con biometría / PIN del dispositivo';

  @override
  String get unlockLoading => 'Descifrando…';

  @override
  String get unlockCantUnlock => '¿No puedes desbloquear?';

  @override
  String get resetVaultTitle => 'Restablecer los datos cifrados';

  @override
  String get resetVaultBody =>
      'Esto borra todas las cuentas y la clave de cifrado guardadas en este dispositivo; después tendrás que volver a importar tus copias de los maFiles. Tus cuentas de Steam y sus autenticadores no se ven afectados.\n\nÚsalo cuando el PIN correcto se rechaza una y otra vez, algo típico tras restaurar una copia de seguridad o cambiar de teléfono: como la clave del hardware nunca sale del dispositivo original, los datos restaurados no se pueden descifrar nunca.\n\nEsto no se puede deshacer.';

  @override
  String get resetVaultConfirm => 'Borrar y restablecer';

  @override
  String get storeErrorTitle => 'No se pueden leer los datos guardados';

  @override
  String get storeErrorBody =>
      'La base de datos local de cuentas de GooeSteamKit (manifest.json) falta o está dañada. Puede ocurrir tras una escritura interrumpida o una restauración incompleta. Reintenta primero; si sigue fallando, restablece y vuelve a importar tus copias de los maFiles.';

  @override
  String get storeRepair => 'Intentar reparar';

  @override
  String storeActionFailed(String error) {
    return 'Error en la operación: $error';
  }

  @override
  String get pinSetupTitle => 'Definir PIN de desbloqueo';

  @override
  String get pinSetupPrompt =>
      'Protege GooeSteamKit con un PIN de 6 dígitos. Lo usarás (o tu huella) para desbloquear.';

  @override
  String get pinLabel => 'PIN de 6 dígitos';

  @override
  String get pinConfirmLabel => 'Confirmar PIN';

  @override
  String get pinSetButton => 'Definir PIN';

  @override
  String get settingsSet => 'Definir';

  @override
  String get pinChangeTitle => 'Cambiar PIN';

  @override
  String get pinCurrentLabel => 'PIN actual';

  @override
  String get pinNewLabel => 'PIN nuevo';

  @override
  String get pinSixDigits => 'Introduce un PIN de 6 dígitos.';

  @override
  String get pinMismatch => 'Los PIN no coinciden.';

  @override
  String get unlockBiometricReason => 'Desbloquear GooeSteamKit';

  @override
  String get settingsBiometric => 'Usar desbloqueo del dispositivo';

  @override
  String get settingsBiometricDesc =>
      'Con la verificación al iniciar activada, usa la huella, Windows Hello o la clave del dispositivo en lugar del PIN de GooeSteamKit. Al desactivar la verificación, esta opción también se desactiva; vuelve a habilitarla por separado.';

  @override
  String get settingsBiometricNeedPasskey =>
      'Define primero una clave de cifrado.';

  @override
  String get settingsBiometricUnavailable =>
      'Este dispositivo no tiene biometría ni bloqueo de pantalla configurados.';

  @override
  String get settingsBiometricEnabled => 'Desbloqueo del dispositivo activado';

  @override
  String get settingsHoldConfirm => 'Mantener para confirmar';

  @override
  String get settingsHoldConfirmDesc =>
      'Las aceptaciones irreversibles (intercambios, confirmaciones) exigen mantener pulsado. Si lo desactivas, un solo toque actúa al instante; las acciones en lote siguen preguntando antes.';

  @override
  String get settingsDeleteHold => 'Mantener pulsado para eliminar';

  @override
  String get settingsDeleteHoldDesc =>
      'El botón Eliminar del diálogo de confirmación debe mantenerse pulsado hasta cargarse; un toque accidental no elimina ninguna cuenta.';

  @override
  String get accountSessionInvalid =>
      'Sesión no válida: toca para volver a iniciar sesión';

  @override
  String get settingsHaptics => 'Respuesta háptica';

  @override
  String get settingsHapticsDesc =>
      'Vibra mientras mantienes pulsado para confirmar y al terminar.';

  @override
  String get settingsBlockScreenshots => 'Bloquear capturas';

  @override
  String get settingsBlockScreenshotsDesc =>
      'Oculta GooeSteamKit en las capturas, la grabación de pantalla y la vista de apps recientes. También deja la ventana en negro al compartir pantalla y te impide adjuntar capturas a los comentarios.';

  @override
  String get passkeyLabel => 'Clave de cifrado';

  @override
  String get accountsEmpty =>
      'Aún no hay cuentas. Importa un maFile o inicia sesión para añadir una.';

  @override
  String get emptyAddAccount => 'Añadir cuenta';

  @override
  String get accountReady => 'Lista';

  @override
  String get tutCodeTitle => 'Código en vivo';

  @override
  String get tutCodeBody =>
      'Toca el código grande para copiarlo. Toca el nombre de la cuenta para alternar entre usuario / apodo / SteamID.';

  @override
  String get tutSwipeRightTitle => 'Desliza a la derecha → confirmaciones';

  @override
  String get tutSwipeRightBody =>
      'Desliza una cuenta hacia la derecha para abrir sus confirmaciones de intercambio.';

  @override
  String get tutSwipeLeftTitle => 'Desliza a la izquierda → más acciones';

  @override
  String get tutSwipeLeftBody =>
      'Desliza a la izquierda para actualizar la sesión, exportar el maFile o quitar la cuenta.';

  @override
  String get tutLongPressTitle => 'Mantén pulsado → inventario y mercado';

  @override
  String get tutLongPressBody =>
      'Mantén pulsada una cuenta para ver su inventario y poner objetos a la venta en el Mercado de la Comunidad.';

  @override
  String get tutPullTitle => 'Desliza para actualizar';

  @override
  String get tutPullBody =>
      'Desliza la lista de cuentas hacia abajo para actualizar los avatares y ver si hay inicios de sesión pendientes.';

  @override
  String get tutSkip => 'Saltar';

  @override
  String get tutNext => 'Siguiente';

  @override
  String get tutDone => 'Entendido';

  @override
  String get settingsTutorial => 'Tutorial de gestos';

  @override
  String get settingsTutorialDesc =>
      'Vuelve a ver la guía de la pantalla principal (deslizar, mantener pulsado, deslizar para actualizar).';

  @override
  String get settingsTutorialReplay => 'Repetir';

  @override
  String get welcomeTitle => 'Te damos la bienvenida a GooeSteamKit';

  @override
  String get welcomeSubtitle =>
      'Tu autenticador se guarda cifrado en este dispositivo. Elige cómo empezar.';

  @override
  String get welcomeLoginCta => 'Iniciar sesión en Steam';

  @override
  String get welcomeLoginSub => 'Configurar un autenticador nuevo';

  @override
  String get welcomeImportCta => 'Importar .maFile';

  @override
  String get welcomeImportSub => 'Migrar una cuenta existente';

  @override
  String get welcomeSyncCta => 'Restaurar desde sincronización';

  @override
  String get welcomeSyncSub =>
      'Recupera tus cuentas desde una biblioteca de sincronización existente';

  @override
  String get copyCode => 'Copiar código';

  @override
  String get codeCopied => 'Código de inicio de sesión copiado al portapapeles';

  @override
  String get copied => 'Copiado al portapapeles';

  @override
  String get copySteamId => 'Copiar SteamID';

  @override
  String get pendingTitle => 'Pendientes';

  @override
  String get pendingTabConfirmations => 'Confirmaciones';

  @override
  String get pendingTabOffers => 'Ofertas';

  @override
  String get confirmationsTitle => 'Confirmaciones';

  @override
  String get confirmationsEmpty => 'No hay confirmaciones pendientes.';

  @override
  String get confirmationsRefresh => 'Actualizar';

  @override
  String get confAccept => 'Aceptar';

  @override
  String get confDecline => 'Rechazar';

  @override
  String get confSelectAll => 'Seleccionar todo';

  @override
  String get confAcceptSelected => 'Aceptar selección';

  @override
  String get confDeclineSelected => 'Rechazar selección';

  @override
  String get confAcceptAll => 'Aceptar todo';

  @override
  String get confRejectAll => 'Rechazar todo';

  @override
  String confAcceptAllConfirm(int count) {
    return '¿Aceptar las $count confirmaciones?';
  }

  @override
  String confRejectAllConfirm(int count) {
    return '¿Rechazar las $count confirmaciones?';
  }

  @override
  String get confAcceptAllWarn =>
      'Esto aprueba de golpe todos los intercambios y anuncios del Mercado pendientes. Asegúrate de reconocerlos todos.';

  @override
  String get confRejectAllWarn =>
      'Esto cancela de golpe todas las confirmaciones pendientes.';

  @override
  String confPending(int count) {
    return 'Pendientes: $count';
  }

  @override
  String get confAllProcessed => 'Todo procesado';

  @override
  String get confTypeTrade => 'Intercambio';

  @override
  String get confTypeMarket => 'Mercado';

  @override
  String get confTypeOther => 'Confirmación';

  @override
  String get confTypeFamilyJoin => 'Grupo familiar';

  @override
  String get confTypeApiKey => 'Clave de API';

  @override
  String get confTypePhoneChange => 'Cambio de teléfono';

  @override
  String get confTypeAccountRecovery => 'Recuperación de cuenta';

  @override
  String get confTypeFeatureOptOut => 'Exclusión de función';

  @override
  String confProcessing(int count) {
    return 'Procesando $count confirmación(es)…';
  }

  @override
  String confResult(int ok, int fail) {
    return '$ok con éxito, $fail con error';
  }

  @override
  String get confNeedsLogin =>
      'La sesión ha caducado: vuelve a iniciar sesión para actualizar esta cuenta.';

  @override
  String get confRejected =>
      'Steam rechazó la solicitud de confirmación. Suele significar que el maFile no coincide con el autenticador que tiene ahora la cuenta (habitual en cuentas compradas): elimina el autenticador y vuelve a vincularlo, o importa el maFile correcto. Un desfase grande del reloj también puede causarlo.';

  @override
  String get offersSegReceived => 'Recibidas';

  @override
  String get offersSegSent => 'Enviadas';

  @override
  String get offersSegHistory => 'Historial';

  @override
  String get offersEmpty => 'No hay ofertas de intercambio.';

  @override
  String get offerGift => 'Regalo: no entregas nada';

  @override
  String get offerOneSided => 'Entregas objetos y no recibes nada';

  @override
  String get offerEscrow => 'Steam retendrá los objetos antes de entregarlos';

  @override
  String get offerAcceptHold => 'Mantén para aceptar';

  @override
  String get offerDecline => 'Rechazar';

  @override
  String get offerCancel => 'Cancelar oferta';

  @override
  String get offerReceiveLabel => 'Recibes';

  @override
  String get offerGiveLabel => 'Entregas';

  @override
  String get offerAccepted =>
      'Oferta aceptada: confírmala en la pestaña Confirmaciones';

  @override
  String get offerAcceptedNoConf => 'Oferta aceptada.';

  @override
  String offerActionFailed(String msg) {
    return 'Error en la operación: $msg';
  }

  @override
  String get offerDeclined => 'Oferta rechazada.';

  @override
  String get offerCanceled => 'Oferta cancelada.';

  @override
  String get pendingTabInvites => 'Invitaciones';

  @override
  String famInviteTitle(String groupName) {
    return '«$groupName» te invita a unirte';
  }

  @override
  String get famInviteTitleGeneric => 'Invitación a un grupo familiar';

  @override
  String famInviteFrom(String inviter) {
    return 'Invitación de $inviter';
  }

  @override
  String famInviteRole(String role) {
    return 'Rol: $role';
  }

  @override
  String famInviteSlots(int used, int total) {
    return 'Miembros $used/$total';
  }

  @override
  String get famRoleAdult => 'Adulto';

  @override
  String get famRoleChild => 'Menor';

  @override
  String famRoleUnknown(int n) {
    return 'Rol n.º $n';
  }

  @override
  String get famPreflightTitle => 'Verificaciones previas';

  @override
  String get famCheckWalletMatch => 'La región del monedero coincide';

  @override
  String get famCheckWalletMismatch =>
      'La región del monedero no coincide: Steam restringe la unión';

  @override
  String get famCheckIpMatch => 'La IP habitual coincide';

  @override
  String get famCheckIpMismatch =>
      'La IP no coincide con tu ubicación habitual';

  @override
  String get famCheckCooldown =>
      'Al unirte no podrás cambiar de grupo familiar durante 1 año (espera de Steam)';

  @override
  String famJoinRestricted(int code) {
    return 'Steam bloqueó esta unión (restricción $code)';
  }

  @override
  String get famInviteJoinHold => 'Mantén para unirte';

  @override
  String get famInviteAwaiting2fa =>
      'Esperando confirmación: revisa la pestaña Confirmaciones';

  @override
  String get famInviteJoined => 'Te has unido ✓';

  @override
  String get famInviteViewGroup => 'Ver grupo familiar ›';

  @override
  String get famJoinSent =>
      'Solicitud de unión enviada: confírmala en la pestaña Confirmaciones';

  @override
  String get famJoinDone => 'Te has unido al grupo familiar.';

  @override
  String famJoinFailed(String msg) {
    return 'Error al unirse: $msg';
  }

  @override
  String get famInvitesEmpty => 'No hay invitaciones familiares pendientes.';

  @override
  String get famAccountAction => 'Grupo familiar';

  @override
  String get famNotInGroup => 'Esta cuenta no está en ningún grupo familiar.';

  @override
  String famSummaryMembers(int used, int total) {
    return 'Miembros $used/$total';
  }

  @override
  String famSummaryCooldown(int days) {
    return 'Espera $days d';
  }

  @override
  String get famInvitesSection => 'Invitaciones';

  @override
  String get famSectionMembers => 'Miembros';

  @override
  String get famMemberYou => '(tú)';

  @override
  String get famSectionPending => 'Pendientes';

  @override
  String get famPendingComingSoon =>
      'La aprobación de compras llegará en una actualización futura.';

  @override
  String get deviceSessionsAction => 'Dispositivos';

  @override
  String get deviceSessionsTitle => 'Dispositivos con sesión iniciada';

  @override
  String get deviceSessionsEmpty =>
      'No hay dispositivos activos en esta cuenta.';

  @override
  String get deviceRevokeAction => 'Cerrar sesión';

  @override
  String deviceRevokeConfirm(String name) {
    return '¿Cerrar la sesión de «$name» en tu cuenta de Steam? Ese dispositivo tendrá que iniciar sesión de nuevo.';
  }

  @override
  String deviceRevokeDone(String name) {
    return 'Sesión de «$name» cerrada.';
  }

  @override
  String deviceRevokeFailed(String error) {
    return 'No se pudo cerrar la sesión del dispositivo: $error';
  }

  @override
  String get deviceCurrent => '(este dispositivo)';

  @override
  String get deviceSignedOut => 'sesión cerrada';

  @override
  String get deviceUnnamed => 'Dispositivo desconocido';

  @override
  String deviceLastSeen(String age) {
    return 'activo hace $age';
  }

  @override
  String get devicePlatformSteam => 'Cliente de Steam';

  @override
  String get devicePlatformWeb => 'Navegador web';

  @override
  String get devicePlatformMobile => 'App móvil';

  @override
  String get devicePlatformUnknown => 'Desconocido';

  @override
  String deviceAgeDays(int n) {
    return '$n d';
  }

  @override
  String deviceAgeHours(int n) {
    return '$n h';
  }

  @override
  String deviceAgeMinutes(int n) {
    return '$n min';
  }

  @override
  String get deviceAgeNow => 'ahora mismo';

  @override
  String get keyRedeemAction => 'Canjear clave';

  @override
  String get keyRedeemTitle => 'Canjear una clave de Steam';

  @override
  String keyRedeemFor(String account) {
    return 'Se activará en $account';
  }

  @override
  String get keyRedeemHint => 'XXXXX-XXXXX-XXXXX';

  @override
  String get keyRedeemPaste => 'Pegar';

  @override
  String get keyRedeemSubmit => 'Canjear';

  @override
  String get keyRedeemNote =>
      'La activación es permanente y añade el producto a esta cuenta. Tras varias claves rechazadas, Steam bloquea las activaciones durante una hora aproximadamente, así que revisa el código antes de enviarlo.';

  @override
  String keyRedeemConfirm(String account) {
    return '¿Activar esta clave en $account? Después no se puede deshacer ni pasar a otra cuenta.';
  }

  @override
  String get keyRedeemDone => 'Clave activada.';

  @override
  String get keyRedeemGranted => 'Añadido a la biblioteca:';

  @override
  String get keyRedeemNoProducts =>
      'Steam aceptó la clave, pero no indicó el producto. Revisa la biblioteca de la cuenta.';

  @override
  String get keyRedeemNetworkError =>
      'No se pudo conectar con Steam. Si la solicitud agotó el tiempo de espera, puede que Steam ya la haya procesado: revisa la biblioteca de la cuenta antes de volver a probar la clave.';

  @override
  String get keyErrInvalid =>
      'Steam no reconoce este código. Revísalo por si hay erratas: letras y números como 0/O o 1/I se confunden con facilidad.';

  @override
  String get keyErrAlreadyOwned => 'Esta cuenta ya tiene el producto.';

  @override
  String get keyErrAlreadyActivated =>
      'Esta clave ya se ha usado, en esta cuenta o en otra.';

  @override
  String get keyErrRegionLocked =>
      'Este producto no se puede activar en el país de la cuenta.';

  @override
  String get keyErrNeedsBaseProduct =>
      'Esto es un DLC o una expansión; la cuenta necesita antes el juego base.';

  @override
  String get keyErrNeedsPs3Login =>
      'Este producto hay que jugarlo en una consola PlayStation®3 antes de poder activarlo.';

  @override
  String get keyErrRateLimited =>
      'Demasiadas claves rechazadas hace poco. Steam bloquea las activaciones durante una hora aproximadamente; inténtalo más tarde.';

  @override
  String keyErrUnknown(int code) {
    return 'Steam rechazó la clave (código $code).';
  }

  @override
  String get loginOrApprove =>
      '…o simplemente toca «Permitir» en la app móvil de Steam.';

  @override
  String get addErrPresent => 'Esta cuenta ya tiene un autenticador.';

  @override
  String get addErrConfirmEmail =>
      'Confirma el correo que te ha enviado Steam y vuelve a intentarlo.';

  @override
  String get addErrLocked =>
      'Steam ha bloqueado o restringido esta cuenta: recupérala en help.steampowered.com antes de añadir un autenticador.';

  @override
  String get addErrRateLimited =>
      'Demasiados intentos. Espera un rato y vuelve a intentarlo.';

  @override
  String get addErrFailed => 'No se pudo añadir el autenticador.';

  @override
  String addErrSaveFailed(String code) {
    return 'No se pudo guardar el autenticador en este dispositivo, así que la configuración se detuvo antes de aplicarse. Apunta este código de revocación y elimina de tu cuenta el autenticador pendiente; después vuelve a intentarlo: $code';
  }

  @override
  String get addErrBadSms =>
      'El código SMS no es correcto, inténtalo de nuevo.';

  @override
  String get debugLog => 'Registro de depuración';

  @override
  String get debugLogDesc =>
      'Traza de red para diagnosticar inicios de sesión / confirmaciones';

  @override
  String get feedbackTitle => 'Comentarios';

  @override
  String get feedbackDesc =>
      '¿Has encontrado un fallo o tienes una idea? Cuéntaselo directamente al desarrollador o abre una incidencia en GitHub para debatirlo en público.';

  @override
  String get feedbackSend => 'Enviar comentarios';

  @override
  String get feedbackMessageLabel => 'Tus comentarios';

  @override
  String get feedbackMessageHint => '¿Qué ha fallado? ¿Qué te gustaría?';

  @override
  String get feedbackContactLabel => 'Contacto (opcional)';

  @override
  String get feedbackContactHint =>
      'Correo o nombre de usuario, solo si quieres respuesta';

  @override
  String feedbackAttachNote(String meta) {
    return 'Se envía junto con tu mensaje: $meta';
  }

  @override
  String get feedbackSent => 'Comentarios enviados. ¡Gracias!';

  @override
  String get feedbackFailed =>
      'No se pudo enviar. Revisa tu conexión y vuelve a intentarlo.';

  @override
  String feedbackRefused(String reason) {
    return 'El servicio de reenvío rechazó este informe: $reason';
  }

  @override
  String feedbackRelayDown(String reason) {
    return 'El servicio de comentarios tiene un problema por su parte ($reason). Tu conexión está bien; inténtalo más tarde.';
  }

  @override
  String get feedbackAttachLog => 'Adjuntar registro de depuración';

  @override
  String get feedbackAttachLogHint =>
      'Traza de red reciente; puede incluir nombres de cuenta / SteamID';

  @override
  String get feedbackLogConsentBody =>
      'El registro de depuración contiene las líneas recientes de la traza de red de esta sesión. Puede incluir tus nombres de cuenta y tus SteamID, nunca tus secretos, tokens ni contraseñas. Solo se envía junto con este informe, tal como describe la Política de Privacidad.';

  @override
  String get feedbackLogConsentAgree => 'Aceptar';

  @override
  String get backupReminderTitle => 'Haz una copia de tus secretos';

  @override
  String get backupReminderBody =>
      'GooeSteamKit guarda los datos de tu autenticador solo en este dispositivo. Copia tus maFiles en un lugar seguro. El código de revocación (código R) se muestra una sola vez, al añadir el autenticador por primera vez: apúntalo y guárdalo en ese momento; es tu último recurso para eliminar el autenticador si algún día pierdes este dispositivo.';

  @override
  String get backupReminderOk => 'Entendido';

  @override
  String get debugCopyAll => 'Copiar todo';

  @override
  String get debugCopied => 'Registro copiado';

  @override
  String get debugEmpty => 'Aún no hay registro.';

  @override
  String get commonOpen => 'Abrir';

  @override
  String get commonClear => 'Vaciar';

  @override
  String addErrFinalize(String detail) {
    return 'Error al finalizar: $detail';
  }

  @override
  String get loginTitle => 'Iniciar sesión en Steam';

  @override
  String get loginUsername => 'Nombre de usuario';

  @override
  String get loginPassword => 'Contraseña';

  @override
  String get loginShowPassword => 'Mostrar contraseña';

  @override
  String get loginHidePassword => 'Ocultar contraseña';

  @override
  String get loginSavePassword => 'Guardar contraseña';

  @override
  String get loginSavePasswordHint =>
      'Se guarda en el maFile de esta cuenta para renovar la sesión automáticamente; una exportación sin cifrar la incluirá.';

  @override
  String get loginButton => 'Iniciar sesión';

  @override
  String get loginErrInvalidPassword =>
      'Nombre de cuenta o contraseña incorrectos.';

  @override
  String get loginErrRateLimited =>
      'Demasiados intentos: espera un rato y vuelve a intentarlo.';

  @override
  String get loginErrCodeMismatch =>
      'Ese código no coincide; revísalo e inténtalo de nuevo.';

  @override
  String get loginViaQr => 'Iniciar sesión con código QR';

  @override
  String get loginViaCredentials => 'Iniciar sesión con contraseña';

  @override
  String get loginScanWithApp =>
      'Escanea este código con la app móvil de Steam';

  @override
  String get loginNeedGuardCode => 'Introduce el código de Steam Guard';

  @override
  String get loginNeedEmailCode => 'Introduce el código enviado a tu correo';

  @override
  String get loginSubmitCode => 'Enviar';

  @override
  String get loginWaiting => 'Esperando confirmación…';

  @override
  String get loginStepCredentials => 'Credenciales';

  @override
  String get loginStepConfirm => 'Confirmar';

  @override
  String get loginStepDone => 'Listo';

  @override
  String get loginWaitingDesc =>
      'Aprueba este inicio de sesión en la app móvil de Steam. También puedes usar un código por correo o iniciar sesión con QR.';

  @override
  String loginFailed(String error) {
    return 'Error al iniciar sesión: $error';
  }

  @override
  String get approveTitle => 'Aprobar inicio de sesión';

  @override
  String get approveScanPrompt =>
      'Escanea el código QR que aparece en el dispositivo donde quieres iniciar sesión.';

  @override
  String get approvePastePrompt => 'O pega aquí el enlace del código QR';

  @override
  String get approveButton => 'Aprobar';

  @override
  String get approveReject => 'Rechazar';

  @override
  String get approveSuccess => 'Inicio de sesión aprobado.';

  @override
  String get approveRejected => 'Inicio de sesión rechazado.';

  @override
  String get approveBadCode =>
      'Ese no es un código QR de inicio de sesión de Steam.';

  @override
  String get approveLocation => 'Ubicación';

  @override
  String get approveDevice => 'Dispositivo';

  @override
  String get approveWarnStranger =>
      '¿No has iniciado tú este acceso? Recházalo.';

  @override
  String get importTitle => 'Importar cuenta';

  @override
  String get importPickFile => 'Elegir un .maFile';

  @override
  String get importSuccess => 'Cuenta importada.';

  @override
  String importFailed(String error) {
    return 'Error al importar: $error';
  }

  @override
  String get importDuplicateTitle => 'La cuenta ya existe';

  @override
  String importDuplicateBody(String name) {
    return 'Este maFile es de $name, que ya está en este dispositivo. ¿Quieres sobrescribir la cuenta guardada con el archivo importado? Su avatar en caché, la contraseña guardada y la sesión actual se conservan cuando el archivo no los incluye.';
  }

  @override
  String importDuplicateBodyUnreadable(String name) {
    return 'Este maFile es de $name, que existe en este dispositivo pero cuyos datos guardados ya no se pueden leer. Al importar se reemplazará por completo.';
  }

  @override
  String get importDuplicateOverwrite => 'Sobrescribir';

  @override
  String get importSessionDeadTitle => '¿Activar esta cuenta?';

  @override
  String get importSessionDeadBody =>
      'La sesión de Steam de este maFile ha caducado. Inicia sesión ahora para poder usar las confirmaciones y aprobar accesos: el código de Steam Guard se completará automáticamente.';

  @override
  String get importSessionLater => 'Más tarde';

  @override
  String get sdaImportAction => 'Importar una carpeta de SDA';

  @override
  String get sdaImportHint =>
      'Selecciona varios archivos .maFile para importarlos. manifest.json es opcional para archivos sin cifrar. Para archivos SDA cifrados, selecciona también manifest.json: contiene los parámetros de descifrado.';

  @override
  String get sdaImportNoManifest =>
      'No hay ningún manifest.json en esa selección. Selecciónalo junto con los archivos .maFile.';

  @override
  String sdaImportBadManifest(String error) {
    return 'Ese manifest.json no se puede leer: $error';
  }

  @override
  String get sdaImportPassTitle => 'Clave de cifrado de SDA';

  @override
  String get sdaImportPassBody =>
      'Estos maFiles están cifrados. Introduce la clave que pusiste en Steam Desktop Authenticator.';

  @override
  String get sdaImportWrongPass =>
      'Esa clave no descifró ninguno de los archivos.';

  @override
  String sdaImportDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cuentas importadas.',
      one: '1 cuenta importada.',
    );
    return '$_temp0';
  }

  @override
  String sdaImportSkipped(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cuentas omitidas: $names',
      one: '1 cuenta omitida: $names',
    );
    return '$_temp0';
  }

  @override
  String get sdaImportNothing => 'No se importó nada.';

  @override
  String updateAvailable(String version) {
    return 'La versión $version está disponible';
  }

  @override
  String get updateView => 'Ver';

  @override
  String get updateDismiss => 'Omitir';

  @override
  String get settingsUpdateCheck => 'Buscar actualizaciones al iniciar';

  @override
  String get settingsUpdateCheckDesc =>
      'Una petición al punto de versiones por inicio. Sin datos de cuenta; el punto no guarda registros.';

  @override
  String get importSessionLoginNow => 'Iniciar sesión';

  @override
  String get actionExport => 'Exportar maFile';

  @override
  String get actionLoginRequests => 'Solicitudes de acceso';

  @override
  String get loginRequestTitle => '¿Aprobar el inicio de sesión?';

  @override
  String loginRequestBody(String device, String location) {
    return '$device está iniciando sesión en tu cuenta de Steam desde $location.';
  }

  @override
  String get loginRequestApprove => 'Permitir';

  @override
  String get loginRequestDeny => 'Denegar';

  @override
  String get loginNoPending => 'No hay solicitudes de acceso pendientes.';

  @override
  String get loginNeedSession =>
      'Inicia sesión primero para renovar la sesión de esta cuenta.';

  @override
  String get loginApproved => 'Acceso permitido.';

  @override
  String get loginDenied => 'Acceso denegado.';

  @override
  String exportFailed(String error) {
    return 'Error al exportar: $error';
  }

  @override
  String get exportWarnTitle => '¿Exportar el maFile sin cifrar?';

  @override
  String get exportWarnBody =>
      'El .maFile exportado NO está cifrado. Contiene los secretos de Steam Guard de esta cuenta y su código de revocación: cualquiera que tenga el archivo puede apoderarse de tu autenticador. Guárdalo en un lugar seguro y bórralo cuando termines.';

  @override
  String get exportIncludePassword =>
      'Incluir también la contraseña de Steam guardada (no recomendado)';

  @override
  String get addAuthTitle => 'Añadir autenticador';

  @override
  String get addAuthPhonePrompt =>
      'Introduce tu número de teléfono (con prefijo del país)';

  @override
  String get addAuthSmsPrompt =>
      'Introduce el código SMS enviado a tu teléfono';

  @override
  String get addAuthEmailPrompt =>
      'Introduce el código de activación que Steam te envió por correo';

  @override
  String addAuthRevocationWarn(String code) {
    return 'Apunta tu código de revocación: $code';
  }

  @override
  String get addAuthConfirmRevocation =>
      'Vuelve a escribir tu código de revocación para confirmar que lo has guardado';

  @override
  String get addAuthLinked => 'Autenticador vinculado correctamente.';

  @override
  String get addAuthStepPhone => 'Teléfono';

  @override
  String get addAuthStepSms => 'Activar';

  @override
  String get addAuthStepRevocation => 'Revocación';

  @override
  String get addPresentTitle => 'Esta cuenta ya tiene un autenticador';

  @override
  String get addPresentIntro =>
      'Steam solo permite un autenticador móvil por cuenta. Elimina el actual y luego toca Reintentar.';

  @override
  String get addPresentStep1 =>
      '¿Aún tienes el teléfono antiguo o la app de Steam? Ábrela → Steam Guard → Eliminar autenticador.';

  @override
  String get addPresentStep2 =>
      '¿Tienes tu código de revocación (Rxxxxx)? Abre la página de abajo y elige «Eliminar autenticador».';

  @override
  String get addPresentStep3 =>
      '¿Has perdido el acceso a ambos? Ve a Soporte de Steam → Ayuda → Autenticador móvil de Steam Guard.';

  @override
  String get addPresentManageUrl => 'store.steampowered.com/twofactor/manage';

  @override
  String get addPresentCopiedUrl => 'Enlace copiado';

  @override
  String get addPresentFallbackTitle => '¿No recibes el correo?';

  @override
  String get addMoveInButton => 'Mover el autenticador a este dispositivo';

  @override
  String get addMoveInBlurb =>
      'Steam enviará un código al correo de esta cuenta. Sin retención de intercambios de 15 días.';

  @override
  String get addMoveInSending => 'Enviando el código…';

  @override
  String get addMoveInCodePrompt =>
      'Introduce el código que Steam te envió por correo';

  @override
  String get addMoveInWarn =>
      'En cuanto confirmes: el autenticador de tu teléfono antiguo dejará de funcionar de inmediato y tu código de revocación anterior (Rxxxxx) se sustituirá por uno nuevo. Esto no se puede deshacer.';

  @override
  String get addMoveInConfirm => 'Moverlo aquí';

  @override
  String get addMoveInDone => 'Autenticador movido a este dispositivo.';

  @override
  String get addMoveInPopBlocked =>
      'Moviendo el autenticador; espera un momento.';

  @override
  String get addErrBadChallengeCode =>
      'Ese código no es correcto. Revisa el correo e inténtalo de nuevo.';

  @override
  String addMoveInSaveFailed(String code, String secret) {
    return 'El autenticador se movió a esta cuenta, pero GooeSteamKit NO pudo guardarlo en este dispositivo. Tu autenticador anterior ya no funciona, así que estas son las únicas copias: apúntalas AHORA, antes de cerrar esta pantalla.\n\nCódigo de revocación: $code\n\nSecreto: $secret';
  }

  @override
  String get addMoveInCopySecrets => 'Copiar';

  @override
  String get addMoveInCopied => 'Copiado';

  @override
  String get moveInRescueDismiss => 'Ya los he guardado: cerrar';

  @override
  String get moveInRescueDismissTitle => '¿Descartar estos secretos?';

  @override
  String get moveInRescueDismissBody =>
      'GooeSteamKit no conserva ninguna otra copia. Si no has apuntado el código de revocación y el secreto, perderás para siempre el acceso a este autenticador.';

  @override
  String get moveInRescueDismissConfirm => 'Ya los he guardado';

  @override
  String get commonRetry => 'Reintentar';

  @override
  String get commonCopy => 'Copiar enlace';

  @override
  String get commonRefresh => 'Actualizar';

  @override
  String get commonExport => 'Exportar';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get settingsEncryption => 'Cifrado';

  @override
  String get settingsEncryptionDesc =>
      'Tus maFiles locales se cifran con una clave aleatoria de 256 bits (AES-256-GCM) guardada en el Keystore del dispositivo; tu PIN de 6 dígitos la desbloquea.';

  @override
  String get settingsThemeDesc => 'Cambia el estilo de toda la interfaz.';

  @override
  String get settingsAppearance => 'Apariencia';

  @override
  String get settingsAppearanceDesc =>
      'Claro u oscuro para el aspecto estándar. Una skin lo sustituye mientras esté activa.';

  @override
  String get settingsTextSize => 'Tamaño del texto';

  @override
  String get settingsTextSizeDesc =>
      'Se aplica sobre el tamaño de fuente del sistema.';

  @override
  String get textSizeSmall => 'Pequeño';

  @override
  String get textSizeMedium => 'Mediano';

  @override
  String get textSizeLarge => 'Grande';

  @override
  String get settingsSkin => 'Skins';

  @override
  String get settingsSkinDesc =>
      'Aspectos completos con tipografía y efectos propios.';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get skinNone => 'Ninguna';

  @override
  String get settingsChange => 'Cambiar';

  @override
  String get settingsSetPasskey => 'Definir / cambiar la clave de cifrado';

  @override
  String get settingsAutoConfirmMarket => 'Autoconfirmar ventas del Mercado';

  @override
  String get settingsAutoConfirmMarketDesc =>
      'Marca de antemano la casilla de confirmación al poner un objeto a la venta, para que el anuncio nuevo se confirme justo después de crearlo. Nunca confirma nada en segundo plano.';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Predeterminado del sistema';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get themeNeon => 'Neon';

  @override
  String get themePixel => 'Pixel';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeLight => 'Claro';

  @override
  String get settingsAbout => 'Acerca de';

  @override
  String get aboutTagline =>
      'Un autenticador de Steam Guard de código abierto, hecho con Flutter.';

  @override
  String get aboutSourceCode => 'Código fuente';

  @override
  String get aboutAuthor => 'Autor';

  @override
  String get aboutLicense => 'Licencia';

  @override
  String get aboutPrivacy => 'Política de Privacidad';

  @override
  String get privacyConsentTitle => 'Tu privacidad';

  @override
  String get privacyConsentBody =>
      'AVA guarda tus cuentas de Steam y tus secretos en este dispositivo: nunca se sube nada, salvo que actives la sincronización opcional hacia un servidor que tú elijas, y aun entonces todo se cifra primero en este dispositivo. No hay que crear ninguna cuenta. Las peticiones a Steam van directas a Valve. Dos servicios del desarrollador solo se contactan cuando hacen falta: la comprobación de Pro y los comentarios (solo al pulsar enviar). La versión de Play también muestra anuncios en el plan gratuito. Sin rastreo ni analíticas. Todo está detallado en la política de privacidad; continuar implica aceptarla.';

  @override
  String get privacyUpdateTitle => 'Política de Privacidad actualizada';

  @override
  String get privacyUpdateBody =>
      'El aviso de privacidad ha cambiado desde que lo aceptaste. Novedad: GooeSteamKit ahora puede sincronizar tu biblioteca de cuentas entre tus dispositivos, a través de un servidor que tú elijas — desactivado por defecto, todo se cifra en este dispositivo antes de subirse y el desarrollador no opera ningún servidor de sincronización. Lee el aviso actual más abajo.';

  @override
  String get privacyConsentScrollHint =>
      'Desplázate hasta el final para continuar';

  @override
  String get privacyConsentRead => 'Leer la Política de Privacidad completa';

  @override
  String get privacyConsentAgree => 'Aceptar y continuar';

  @override
  String get privacyConsentExit => 'Salir';

  @override
  String get actionMarket => 'Inventario / Mercado';

  @override
  String get marketTabInventory => 'Inventario';

  @override
  String get marketTabListings => 'Mis anuncios';

  @override
  String get marketSelectGame => 'Elige un juego';

  @override
  String get marketNoItems => 'No hay objetos en este inventario.';

  @override
  String get marketNotMarketable => 'No se puede vender';

  @override
  String get marketSellTitle => 'Poner a la venta';

  @override
  String get marketYouReceive => 'Recibes';

  @override
  String get marketBuyerPays => 'Paga el comprador';

  @override
  String get marketLowest => 'Mínimo';

  @override
  String get marketMedian => 'Mediana';

  @override
  String get marketHigh => 'Máx.';

  @override
  String get marketLow => 'Mín.';

  @override
  String get marketPriceUnavailable => 'Precio de mercado no disponible';

  @override
  String get marketListButton => 'Poner a la venta';

  @override
  String get marketListed => 'Puesto a la venta: confírmalo para terminar.';

  @override
  String get marketListedDone => 'Puesto a la venta y confirmado.';

  @override
  String marketListedPartial(int listed, int total) {
    return '$listed de $total puestos a la venta; el resto falló. Confirma los pendientes en Confirmaciones.';
  }

  @override
  String marketListedSessionExpired(int listed, int total) {
    return '$listed de $total puestos a la venta y luego caducó la sesión: vuelve a iniciar sesión y confírmalos.';
  }

  @override
  String marketConfirmPartial(int ok, int total) {
    return 'A la venta: $ok de $total confirmados; termina el resto en Confirmaciones.';
  }

  @override
  String get marketAutoConfirm => 'Confirmar el anuncio automáticamente';

  @override
  String get marketQuantity => 'Cantidad';

  @override
  String get marketMax => 'Máx.';

  @override
  String marketListFailed(String error) {
    return 'Error al poner a la venta: $error';
  }

  @override
  String get marketInvalidPrice => 'Introduce un precio válido.';

  @override
  String get marketCancel => 'Retirar de la venta';

  @override
  String get marketCancelled => 'Anuncio retirado.';

  @override
  String get marketNoListings => 'No hay anuncios activos.';

  @override
  String get marketListingsIncomplete =>
      'Steam está limitando las solicitudes. Solo se muestran los anuncios ya cargados. Podrás gestionarlos cuando se actualice la lista.';

  @override
  String marketListingsRetryIn(int seconds) {
    return 'Reintentar en $seconds s';
  }

  @override
  String get marketFeeNote =>
      'Las comisiones de Steam y del juego se suman a lo que recibes tú.';

  @override
  String get aboutLicenses => 'Licencias de código abierto';

  @override
  String get aboutCredits => 'Créditos';

  @override
  String get aboutCreditsBody =>
      'Inspirado en Steam Desktop Authenticator y compatible con su formato maFile. Desarrollado de forma independiente con Flutter, Riverpod, Dio, PointyCastle, mobile_scanner, image y otras bibliotecas de código abierto.';

  @override
  String get actionLogin => 'Iniciar sesión / renovar sesión';

  @override
  String get actionConfirmations => 'Pendientes';

  @override
  String get actionRemove => 'Quitar cuenta';

  @override
  String get actionImport => 'Importar';

  @override
  String get actionAddAuthenticator => 'Añadir autenticador';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonOk => 'Aceptar';

  @override
  String get commonConfirm => 'Confirmar';

  @override
  String get commonClose => 'Cerrar';

  @override
  String get commonError => 'Error';

  @override
  String get sessionExpired =>
      'Tu sesión de Steam ha caducado. Vuelve a iniciar sesión.';

  @override
  String get removeConfirm =>
      '¿Quitar esta cuenta de este dispositivo? Asegúrate de tener una copia de seguridad del maFile.';

  @override
  String get settingsPro => 'AVA Pro';

  @override
  String get proOpen => 'Ver AVA Pro';

  @override
  String get proStatusFree => 'Plan gratuito';

  @override
  String proStatusPro(Object date) {
    return 'Pro · hasta $date';
  }

  @override
  String proStatusVip(Object date) {
    return 'VIP · hasta $date';
  }

  @override
  String get proStatusLifetime => 'Pro · de por vida';

  @override
  String proStatusActivations(Object classes) {
    return 'Activo en: $classes';
  }

  @override
  String proStatusClassThisDevice(Object name) {
    return '$name (este dispositivo)';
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
      'Ventajas Pro: las funciones de seguridad esenciales seguirán siendo gratis para siempre.';

  @override
  String get paywallPerkSkins => 'Packs de temas: skins Neon y Pixel';

  @override
  String get paywallPerkNoAds => 'Sin anuncios de banner';

  @override
  String get paywallPerkFuture =>
      'Próximamente: sincronización en la nube, avisos de intercambios';

  @override
  String get paywallPlayTitle => 'Desbloquear con Google Play';

  @override
  String get paywallSubscribe => 'Suscribirse · 0,99 \$/mes';

  @override
  String get paywallWatchAd => 'Ver un anuncio · VIP 3 días';

  @override
  String get paywallRestore => 'Restaurar compra';

  @override
  String get paywallCnTitle => 'Desbloquear con Afdian';

  @override
  String get paywallAfdianIntro =>
      'Apoya con 5 ¥ al mes en Afdian y luego introduce aquí el número de pedido para desbloquear.';

  @override
  String get paywallOpenAfdian => 'Abrir Afdian';

  @override
  String get paywallOrderHint => 'Número de pedido de Afdian';

  @override
  String get paywallRedeem => 'Desbloquear';

  @override
  String get paywallBetaTitle => 'Gracias por la beta';

  @override
  String get paywallBetaIntro =>
      'Quien probó la beta tiene Pro de por vida: introduce tu código.';

  @override
  String get paywallBetaHint => 'Código de por vida';

  @override
  String get paywallBetaRedeem => 'Canjear';

  @override
  String get proResultSuccess => 'Desbloqueado. ¡Gracias!';

  @override
  String get proErrCanceled => 'Cancelado.';

  @override
  String get proErrNetwork => 'Error de red: inténtalo más tarde.';

  @override
  String get proErrNotConfigured =>
      'Todavía no está disponible en esta versión.';

  @override
  String get proErrNoSubscription =>
      'No hay suscripción activa en la cuenta actual de Play Store. ¿Te suscribiste con otra cuenta de Google? Cambia a esa cuenta en Play Store (avatar arriba a la derecha) y reinténtalo.';

  @override
  String get proErrAlreadyOwned =>
      'La cuenta actual de Play Store ya tiene esta suscripción: usa «Restaurar compra».';

  @override
  String get proErrOrderBound =>
      'Este pedido ya está vinculado a otro usuario.';

  @override
  String get proErrOrderNotFound =>
      'Pedido no encontrado o el plan no coincide.';

  @override
  String get proErrDeviceRevoked =>
      'Una activación más reciente ocupó el espacio de este dispositivo.';

  @override
  String get proErrNoVip =>
      'La recompensa aún no está confirmada: inténtalo dentro de un minuto.';

  @override
  String get proErrPurchaseBound =>
      'Esta suscripción está vinculada a otra cuenta de Google. Reinténtalo y elige en el selector la cuenta que usa tu Play Store.';

  @override
  String proErrPurchaseBoundKnown(String account) {
    return 'Esta suscripción está vinculada a $account. Reinténtalo y elige esa cuenta.';
  }

  @override
  String proErrGeneric(Object code) {
    return 'Error: $code';
  }

  @override
  String get proErrCodeInvalid =>
      'Código no reconocido: revísalo por si hay erratas.';

  @override
  String get proErrCodeRedeemed =>
      'Este código ya está activo en otro dispositivo. Para moverlo aquí, escribe a hi@dotslash.pro.';

  @override
  String get proErrCodeActivationLimit =>
      'Este código ha cambiado de dispositivo demasiadas veces hace poco. Inténtalo más tarde o escribe a hi@dotslash.pro.';

  @override
  String get proErrRateLimited =>
      'Demasiados intentos. Espera un minuto y vuelve a intentarlo.';

  @override
  String proErrSlotOccupied(Object slots) {
    return 'En uso: $slots';
  }

  @override
  String proSlotEntry(Object name, Object time) {
    return '$name ($time)';
  }

  @override
  String get proSlotToday => 'hoy';

  @override
  String proSlotDaysAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'hace $n días',
      one: 'hace 1 día',
    );
    return '$_temp0';
  }

  @override
  String get proErrRevoked =>
      'Esta licencia ya no está activa. Si crees que es un error, escribe a hi@dotslash.pro.';

  @override
  String get privacyOptions => 'Opciones de privacidad';

  @override
  String get skinProNotice =>
      'Las skins Neon y Pixel ahora son ventajas Pro. Tu selección se conserva y volverá al activar Pro.';

  @override
  String get skinProNoticeDismiss => 'Entendido';

  @override
  String get syncTitle => 'Sincronización';

  @override
  String get syncSetupTitle => 'Configurar la sincronización';

  @override
  String get syncSettingsDesc =>
      'Mantén las cuentas sincronizadas entre dispositivos a través de un servidor que tú controlas. Todo se cifra antes de salir de este dispositivo.';

  @override
  String get syncSetUp => 'Configurar sincronización…';

  @override
  String get syncStatusOk => 'Conectado';

  @override
  String get syncStatusSyncing => 'Sincronizando…';

  @override
  String get syncStatusErrorShort =>
      'La última sincronización falló: abre para ver los detalles.';

  @override
  String syncStatusConflicts(int count) {
    return '$count conflicto(s) esperan tu decisión';
  }

  @override
  String syncLastSync(String time) {
    return 'Última sincronización: $time';
  }

  @override
  String get syncNever => 'nunca';

  @override
  String get syncBackendTitle => '¿Dónde deben guardarse los datos?';

  @override
  String get syncBackendWebdav => 'WebDAV';

  @override
  String get syncBackendWebdavDesc =>
      'Nextcloud, Jianguoyun (坚果云), un NAS: cualquier carpeta WebDAV que tú controles.';

  @override
  String get syncBackendGdrive => 'Google Drive';

  @override
  String get syncBackendGdriveSoon => 'Pro · próximamente';

  @override
  String get syncServerTitle => 'Servidor';

  @override
  String get syncServerHint =>
      'Jianguoyun requiere una contraseña de aplicación (安全选项 → 添加应用密码), no tu contraseña de inicio de sesión. Una URL de carpeta de Nextcloud tiene esta forma: https://cloud.example.com/remote.php/dav/files/USER/ava/.';

  @override
  String get syncServerUrlLabel => 'URL de la carpeta WebDAV';

  @override
  String get syncServerFolderLabel => 'Carpeta (opcional)';

  @override
  String get syncServerFolderHint =>
      'Déjalo vacío para usar la URL tal cual; un nombre coloca la biblioteca en esa subcarpeta y la crea si no existe.';

  @override
  String get syncServerUserLabel => 'Usuario';

  @override
  String get syncServerPasswordLabel => 'Contraseña / contraseña de aplicación';

  @override
  String get syncTestConnection => 'Probar conexión';

  @override
  String get syncErrUrl => 'Introduce una URL de carpeta http(s) válida.';

  @override
  String get syncErrAuth => 'El servidor rechazó el usuario o la contraseña.';

  @override
  String syncErrNetwork(String detail) {
    return 'No se pudo conectar con el servidor: $detail';
  }

  @override
  String syncErrServer(String detail) {
    return 'El servidor respondió con un error: $detail';
  }

  @override
  String get syncErrTls => 'El certificado del servidor no es de confianza.';

  @override
  String get syncTlsTitle => 'Certificado de servidor desconocido';

  @override
  String syncTlsBody(String fp) {
    return 'El sistema no confía en el certificado de este servidor. Si es tu propio servidor con un certificado autofirmado, compara esta huella con la que muestra el servidor y confía en él solo si coinciden exactamente.\n\nSHA-256\n$fp';
  }

  @override
  String get syncTlsTrust => 'Confiar en este certificado';

  @override
  String get syncHttpPrivateTitle => 'Conexión sin cifrar';

  @override
  String get syncHttpPrivateBody =>
      'Es una dirección HTTP sin cifrar en una red privada. Los datos de tus cuentas van cifrados de extremo a extremo, pero la contraseña del servidor viaja sin cifrar por tu red.';

  @override
  String get syncHttpPublicTitle => 'HTTP sin cifrar a través de internet';

  @override
  String get syncHttpPublicBody =>
      'Esta dirección es pública y la conexión iría sin cifrar: cualquiera entre tú y el servidor puede leer la contraseña del servidor e iniciar sesión en él. Los datos de las cuentas sí permanecen cifrados. Usa HTTPS o una dirección de red local; continúa solo si aceptas este riesgo.';

  @override
  String get syncHttpPublicHold => 'Mantén para permitir de todos modos';

  @override
  String get syncContinue => 'Continuar';

  @override
  String get syncPassphraseNewTitle =>
      'Define una frase de contraseña de sincronización';

  @override
  String get syncPassphraseNewBody =>
      'Todo se cifra con esta frase antes de subirse; la frase en sí nunca sale de tus dispositivos.\n\nSi la pierdes, nadie podrá recuperar los datos sincronizados: no existe restablecimiento. Al menos 8 caracteres; la longitud importa más que los símbolos.';

  @override
  String get syncPassphraseExistingTitle =>
      'Introduce la frase de contraseña de sincronización';

  @override
  String syncPassphraseExistingBody(int count) {
    return 'Esta carpeta ya contiene una biblioteca de sincronización con $count cuenta(s). Introduce la frase de contraseña con la que se creó.';
  }

  @override
  String get syncPassphraseLabel => 'Frase de contraseña de sincronización';

  @override
  String get syncPassphraseConfirmLabel => 'Confirmar frase de contraseña';

  @override
  String get syncPassphraseTooShort => 'Al menos 8 caracteres.';

  @override
  String get syncPassphraseMismatch => 'Las frases de contraseña no coinciden.';

  @override
  String get syncPassphraseWrong =>
      'Esa frase de contraseña no abre esta biblioteca.';

  @override
  String get syncPreviewTitle => 'Conectar biblioteca de sincronización';

  @override
  String get syncPreviewEmpty =>
      'Después de conectar, elige sincronizar o descargar en la página de sincronización. Selecciona los elementos de cada acción en Ajustes avanzados.';

  @override
  String syncPreviewPull(int count) {
    return 'Descargar a este dispositivo: $count cuenta(s)';
  }

  @override
  String syncPreviewPush(int count) {
    return 'Subir desde este dispositivo: $count cuenta(s)';
  }

  @override
  String syncPreviewConflict(int count) {
    return 'En ambos lados con contenido distinto: $count; elegirás cuenta por cuenta tras conectar';
  }

  @override
  String get syncStart => 'Conectar';

  @override
  String get syncDoneTitle => 'Biblioteca de sincronización conectada';

  @override
  String get syncDoneBody =>
      'Elige subir o descargar en la página de sincronización. La descarga combina los datos remotos y conserva las cuentas y los favoritos exclusivos del dispositivo.';

  @override
  String get syncDone => 'Hecho';

  @override
  String get syncNeedsPassphrase =>
      'La frase de contraseña guardada ya no coincide con la biblioteca remota: introdúcela de nuevo.';

  @override
  String get syncEnterPassphrase => 'Introducir frase de contraseña';

  @override
  String get syncConditionalWarn =>
      'Este servidor ignora las escrituras condicionales, así que dos dispositivos que sincronicen en el mismo momento pueden sobrescribirse entre sí. La sincronización funciona igualmente; evita cambios simultáneos en dos dispositivos.';

  @override
  String get syncConflictsTitle => 'Conflictos';

  @override
  String get syncConflictTrashNote =>
      'El lado que descartes se conserva 30 días en la papelera de sincronización.';

  @override
  String get syncConflictEditEdit => 'Modificada en ambos dispositivos';

  @override
  String get syncConflictEditDelete =>
      'Modificada aquí, eliminada en otro dispositivo';

  @override
  String get syncConflictDeleteEdit =>
      'Eliminada aquí, modificada en otro dispositivo';

  @override
  String get syncConflictKeepLocal => 'Conservar la de este dispositivo';

  @override
  String get syncConflictKeepRemote => 'Conservar la del otro';

  @override
  String get syncConflictLocalSide => 'Este dispositivo';

  @override
  String get syncConflictRemoteSide => 'Otro dispositivo';

  @override
  String get syncDeleted => 'Eliminada';

  @override
  String get syncConflictHasPassword => 'Contraseña guardada';

  @override
  String get syncConflictNoPassword => 'Sin contraseña guardada';

  @override
  String get syncAutoTitle => 'Subida automática';

  @override
  String get syncAutoDesc =>
      'Sube los elementos seleccionados al iniciar y después de cada cambio. Solo se descarga al elegir Descargar ahora.';

  @override
  String get syncPasswordsTitle => 'Incluir contraseñas de las cuentas';

  @override
  String get syncPasswordsDesc =>
      'Se aplica al subir cuentas. Los cambios tendrán efecto en la próxima subida de cuentas.';

  @override
  String get syncAppSettingsTitle => 'Sincronizar ajustes de la app';

  @override
  String get syncAppSettingsDesc =>
      'Solo preferencias de apariencia y comportamiento. Los favoritos y las suscripciones se seleccionan por separado. El idioma, el tamaño del texto y el inicio automático de la aceleración son propios de cada dispositivo.';

  @override
  String get syncNowButton => 'Sincronizar ahora';

  @override
  String get syncViewRemote => 'Ver biblioteca remota';

  @override
  String get syncRemoteEmpty => 'La biblioteca remota está vacía.';

  @override
  String get syncRemoteDevices => 'Dispositivos';

  @override
  String get syncTrashTitle => 'Papelera de sincronización';

  @override
  String get syncTrashEmpty =>
      'Vacía. Todo lo que la sincronización elimina o reemplaza se conserva aquí 30 días.';

  @override
  String get syncTrashRestore => 'Restaurar';

  @override
  String get syncTrashRestored => 'Cuenta restaurada.';

  @override
  String get syncTrashRestoreFailed =>
      'Esta entrada no se puede descifrar con la frase de contraseña actual.';

  @override
  String get syncTrashReasonRemoteDelete => 'eliminada por otro dispositivo';

  @override
  String get syncTrashReasonConflict => 'reemplazada en un conflicto';

  @override
  String get syncChangePassphrase => 'Cambiar frase de contraseña';

  @override
  String get syncPassphraseChanged =>
      'Frase de contraseña cambiada; todo se ha vuelto a cifrar. Los demás dispositivos pedirán la frase nueva.';

  @override
  String syncPassphraseChangeFailed(String reason) {
    return 'No se cambió la frase de contraseña: $reason';
  }

  @override
  String get syncDisconnect => 'Desconectar sincronización';

  @override
  String get syncDisconnectBody =>
      'Este dispositivo deja de sincronizar. La biblioteca remota puede quedarse para tus otros dispositivos, o eliminarse por completo del servidor.';

  @override
  String get syncDisconnectKeep => 'Conservar datos remotos';

  @override
  String get syncDisconnectDeleteHold => 'Mantén para borrar los datos remotos';

  @override
  String get netErrTls =>
      'No se pudo abrir una conexión segura con Steam. La conexión se cortó durante el saludo TLS, lo que suele significar que la red la está filtrando o es inestable. Prueba con otra red, o con un proxy.';

  @override
  String get netErrUnreachable =>
      'No se pudo conectar con Steam. Comprueba tu conexión y vuelve a intentarlo.';

  @override
  String get netErrTimeout =>
      'Steam no respondió a tiempo. Puede que la red sea lenta o esté filtrada.';

  @override
  String get netErrCert =>
      'El certificado de Steam no era de confianza, así que GooeSteamKit cerró la conexión. Puede que algo en esta red esté inspeccionando el tráfico.';

  @override
  String netErrServer(int code) {
    return 'Steam devolvió un error ($code). Suele ser temporal: inténtalo de nuevo en un momento.';
  }

  @override
  String exportSaved(String path) {
    return 'Guardado en $path';
  }

  @override
  String get accountSearchHint => 'Buscar cuentas';

  @override
  String get accountSearchEmpty => 'No hay cuentas coincidentes';

  @override
  String get accountSearchClear => 'Borrar búsqueda';

  @override
  String get portableMode => 'Modo portátil';

  @override
  String get portableEnable => 'Activar modo portátil';

  @override
  String get portableDisable => 'Desactivar modo portátil';

  @override
  String get portableOnHelp =>
      'Las cuentas nuevas se guardan en maFiles junto a la aplicación. Se leen ambas bibliotecas; la copia portátil tiene prioridad si hay duplicados.';

  @override
  String get portableOffHelp =>
      'Las cuentas nuevas se guardan en AppData. Se leen ambas bibliotecas desbloqueadas; la copia local tiene prioridad si hay duplicados.';

  @override
  String get portableCopyToUsb =>
      '¿Copiar también las cuentas locales a maFiles junto a la aplicación?';

  @override
  String get portableCopyToLocal =>
      '¿Copiar también las cuentas portátiles a AppData?';

  @override
  String get portableCopyHelp =>
      'Se verifican las copias y se conserva el origen como respaldo. Se omiten las cuentas que ya existen en el destino. Las cuentas portátiles no participan en la sincronización WebDAV de este equipo.';

  @override
  String get portableNoCopy => 'Solo cambiar';

  @override
  String get portableCopy => 'Copiar y cambiar';

  @override
  String get portableSetPassword => 'Crear contraseña portátil';

  @override
  String get portableUnlock => 'Desbloquear maFiles';

  @override
  String get portablePasswordHelp =>
      'Usa una contraseña distinta de al menos 12 caracteres. Guárdala: se necesita en otros equipos y no se puede restablecer.';

  @override
  String get portableUnlockHelp =>
      'Introduce la contraseña de esta biblioteca. Para una carpeta SDA cifrada, usa su contraseña de SDA.';

  @override
  String get portableConfirmPassword => 'Confirmar contraseña';

  @override
  String get portablePasswordMismatch => 'Las contraseñas no coinciden.';

  @override
  String get portableWrongPassword =>
      'Contraseña incorrecta o no se puede desbloquear la biblioteca.';

  @override
  String get portableFailed =>
      'No se pudo completar la operación. Se conservó la biblioteca de origen.';

  @override
  String get portableDone =>
      'Modo actualizado. Se conservaron las cuentas de origen.';

  @override
  String get portableSkipped => 'Cuentas existentes omitidas';

  @override
  String get portableUnreadable =>
      'La biblioteca está dañada o depende de la clave de la instalación anterior de Windows. Restaura una exportación maFile; los archivos de origen no se han modificado.';

  @override
  String get friendsTitle => 'Amigos e intercambios';

  @override
  String get friendsSearch => 'Buscar nombre o SteamID';

  @override
  String get friendsEmpty => 'No hay amigos que mostrar';

  @override
  String get friendsProfile => 'Ver perfil de Steam';

  @override
  String get friendsTrade => 'Crear oferta de intercambio';

  @override
  String get friendsOnline => 'En línea';

  @override
  String get friendsOffline => 'Desconectado';

  @override
  String get friendsPlaying => 'Jugando';

  @override
  String get tradeNewTitle => 'Nueva oferta de intercambio';

  @override
  String get tradeYourItems => 'Objetos que entregas';

  @override
  String get tradeTheirItems => 'Objetos que recibes';

  @override
  String get tradeSelectItems => 'Seleccionar objetos';

  @override
  String get tradeNote => 'Mensaje (opcional)';

  @override
  String get tradeReview => 'Revisar oferta';

  @override
  String get tradeSend => 'Enviar oferta';

  @override
  String get tradeReviewBody =>
      'Comprueba el SteamID de la otra persona, los objetos y las cantidades de ambas partes. Steam puede solicitar confirmación o retener los objetos.';

  @override
  String get tradeGiftWarning =>
      'Vas a regalar estos objetos sin recibir nada a cambio.';

  @override
  String get tradeNoItems => 'No hay objetos intercambiables disponibles aquí.';

  @override
  String get tradeMore => 'Cargar más';

  @override
  String get tradeSent => 'Oferta enviada.';

  @override
  String get tradeNeedsMobile =>
      'Oferta creada. Completa la confirmación móvil en Pendientes.';

  @override
  String get tradeNeedsEmail =>
      'Oferta creada. Sigue las instrucciones del correo de Steam para confirmarla.';

  @override
  String get tradeOpenPending => 'Ver pendientes y ofertas';

  @override
  String get tradeUnknownResult =>
      'Se desconoce el resultado del envío. Revisa tus ofertas enviadas antes de intentarlo de nuevo para evitar duplicados.';

  @override
  String get tradeChooseGame => 'Elegir inventario';

  @override
  String get tradeQuantity => 'Cantidad';

  @override
  String get tradeLoadFailed =>
      'No se pudieron cargar los amigos o el inventario de Steam. Actualiza para volver a intentarlo.';

  @override
  String get tradeSendFailed =>
      'Steam no confirmó el envío de la oferta. Revisa tus ofertas antes de volver a intentarlo.';

  @override
  String get marketListingActive => 'En venta';

  @override
  String get marketListingOnHold => 'Retenido';

  @override
  String get marketListingPending => 'Pendiente de confirmación';

  @override
  String get marketListingInactive => 'Inactivo';

  @override
  String marketHoldUntil(String date) {
    return 'Retenido hasta $date';
  }

  @override
  String get marketListingsAll => 'Todos';

  @override
  String get marketCancelConfirm => '¿Cancelar este anuncio del mercado?';

  @override
  String get marketReprice => 'Cambiar precio';

  @override
  String get marketReceivePerUnit => 'Recibes por unidad';

  @override
  String get marketRepriceDecrease =>
      'Steam puede pedir confirmación si bajas el precio.';

  @override
  String get marketRepriced => 'Precio del anuncio actualizado.';

  @override
  String get marketRepriceMobile =>
      'Confirma el cambio de precio en Steam Guard.';

  @override
  String get marketRepriceEmail =>
      'Confirma el cambio de precio por correo electrónico.';

  @override
  String get marketRepriceCooldown =>
      'Steam limita los cambios de precio. Inténtalo más tarde.';

  @override
  String get marketRepriceUnconfirmed =>
      'Cambio sin confirmar. Revisa el anuncio antes de volver a intentarlo.';

  @override
  String get marketCancelAll => 'Cancelar todos los anuncios';

  @override
  String marketCancelAllConfirm(int count) {
    return '¿Cancelar los $count anuncios de este mercado para la cuenta, incluidos los retenidos y los pendientes de confirmación? Se incluyen todos los filtros.';
  }

  @override
  String marketCancelAllProgress(int done, int total) {
    return 'Cancelando $done/$total';
  }

  @override
  String marketCancelAllResult(int count, int total) {
    return 'Cancelaciones confirmadas: $count/$total.';
  }

  @override
  String get marketCancelAllUnconfirmed => 'Sin confirmar';

  @override
  String get settingsStartupVerification => 'Verificar identidad al iniciar';

  @override
  String get settingsStartupVerificationDesc =>
      'Si se activa, abrir GooeSteamKit requiere tu PIN o la autenticación del sistema. Si se desactiva, cualquiera que use este dispositivo podrá abrir GooeSteamKit; los archivos locales de las cuentas seguirán cifrados.';

  @override
  String get settingsStartupVerificationError =>
      'No se pudo guardar la configuración de verificación al iniciar. Comprueba el almacenamiento seguro del dispositivo e inténtalo de nuevo.';

  @override
  String get settingsLockNow => 'Bloquear ahora';

  @override
  String get settingsStartupVerificationPinChanged =>
      'Cambiar el PIN vuelve a activar la verificación al iniciar.';

  @override
  String get settingsStartupVerificationDisable =>
      '¿Desactivar la verificación al iniciar?';

  @override
  String get dashboardTitle => 'Resumen de la cuenta';

  @override
  String get dashboardWallet => 'Saldo de la cartera';

  @override
  String get dashboardPendingBalance => 'Fondos pendientes';

  @override
  String get dashboardUnavailable => 'No disponible';

  @override
  String get dashboardMarket => 'Inventario y mercado';

  @override
  String get dashboardTools => 'Herramientas de la cuenta';

  @override
  String get dashboardCustomize => 'Diseño del resumen';

  @override
  String get dashboardViewAll => 'Ver todo';

  @override
  String get dashboardNoListings => 'No hay anuncios en el mercado.';

  @override
  String get dashboardFetchFailed =>
      'No se pudo cargar esta información. Actualiza para volver a intentarlo.';

  @override
  String get dashboardSaveFailed =>
      'No se pudo guardar la preferencia de visualización.';

  @override
  String get backupCodesTitle => 'Códigos de inicio de sesión de respaldo';

  @override
  String get backupCodesAccountCheck =>
      'Es posible que el navegador tenga iniciada una sesión con otra cuenta de Steam. Antes de generar los códigos, comprueba que el nombre de la cuenta coincida con el de arriba.';

  @override
  String get backupCodesHow => 'Obtener códigos de Steam';

  @override
  String get backupCodesSteps =>
      '1. Abre los ajustes de Steam Guard con el botón de abajo.\n2. Inicia sesión con la cuenta indicada arriba.\n3. Elige la opción para obtener códigos de respaldo de Steam Guard.\n4. Completa la verificación que solicite Steam y guarda los códigos generados en un lugar seguro.';

  @override
  String get backupCodesExplanation =>
      'Estos códigos de inicio de sesión son de un solo uso y son distintos del código para eliminar el autenticador. Steam los emite y administra. GooeSteamKit abre el proceso oficial y no genera ni almacena estos códigos.';

  @override
  String get backupCodesOpenSteam => 'Abrir Steam para obtener códigos';

  @override
  String get backupCodesCopyLink => 'Copiar enlace oficial';

  @override
  String get backupCodesOpenFailed =>
      'No se pudo abrir el navegador. Copia el enlace y ábrelo manualmente.';

  @override
  String get loginAccountMismatch =>
      'Esta es otra cuenta de Steam. Inicia sesión en la cuenta seleccionada; la cuenta original no se ha modificado.';

  @override
  String get tradeFromAccount => 'Cuenta remitente';

  @override
  String get tradeToAccount => 'Destinatario';

  @override
  String get tradeValidationFailed =>
      'La oferta no se ha enviado. Revisa los objetos y las cantidades; se permiten hasta 256 objetos por lado.';

  @override
  String get friendsProfileOpenFailed =>
      'No se pudo abrir el navegador. Copia el enlace oficial de Steam que aparece abajo.';

  @override
  String get steamSwitchQrTitle =>
      'Iniciar sesión con una cuenta de GooeSteamKit';

  @override
  String get steamSwitchQrHelp =>
      'Elige una cuenta de GooeSteamKit, muestra el QR de inicio de sesión de Steam, escanéalo y revisa la solicitud.';

  @override
  String get steamSwitchQrAccount => 'Cuenta de GooeSteamKit';

  @override
  String get steamSwitchQrNeedsSession =>
      'Primero vuelve a iniciar sesión en esta cuenta en GooeSteamKit. Un código de Steam Guard sin conexión no basta para aprobar un inicio mediante QR.';

  @override
  String get steamSwitchQrNoAccounts =>
      'Añade una cuenta a GooeSteamKit para iniciar sesión mediante QR.';

  @override
  String get approveScreenSelect => 'Seleccionar un QR en la pantalla';

  @override
  String get approveScreenHelp =>
      'GooeSteamKit se ocultará brevemente. Arrastra un marco alrededor del QR de Steam y comprueba la cuenta y el dispositivo antes de aprobar.';

  @override
  String get approveScreenInstruction =>
      'Enmarca un QR de inicio de sesión de Steam · Esc / clic derecho para cancelar';

  @override
  String get approveScreenNoCode =>
      'No se encontró ningún QR. Selecciona el código completo con un pequeño margen y vuelve a intentarlo.';

  @override
  String get approveScreenFailed =>
      'No se pudo capturar la pantalla. Reinténtalo o pega el enlace del QR.';

  @override
  String get approveSessionUnavailable =>
      'Este QR ha caducado o no se pudo verificar su información de inicio de sesión. Actualízalo en Steam y vuelve a intentarlo.';

  @override
  String get itemMarketActions => 'Opciones de mercado del objeto';

  @override
  String get itemMarketViewPrice => 'Ver precio de mercado';

  @override
  String get itemMarketOpen => 'Abrir el Mercado de Steam';

  @override
  String get itemMarketVolume => 'Volumen reciente';

  @override
  String get itemMarketReferenceNote =>
      'Precio de referencia por objeto en el Mercado de Steam; no es el importe recibido por el vendedor. Los precios pueden cambiar.';

  @override
  String itemMarketCurrency(String currency) {
    return 'Moneda: $currency';
  }

  @override
  String get itemMarketNoIdentity => 'Este objeto no tiene nombre de mercado.';

  @override
  String get itemMarketOpenFailed =>
      'No se pudo abrir la página del Mercado de Steam.';

  @override
  String get steamClientRunning => 'Steam está abierto';

  @override
  String get steamClientStopped => 'Steam no está abierto';

  @override
  String get steamClientStatusLoading => 'Consultando el estado de Steam…';

  @override
  String get steamClientStatusUnavailable =>
      'El estado de Steam no está disponible temporalmente';

  @override
  String steamClientCurrentAccount(String account) {
    return 'Sesión actual: $account';
  }

  @override
  String get steamClientAccountUnknown =>
      'Aún no se ha identificado la cuenta actual';

  @override
  String get steamClientCurrentBadge => 'Sesión actual';

  @override
  String get forkLocalFeaturesTitle => 'Funciones locales desbloqueadas';

  @override
  String get forkLocalFeaturesBody =>
      'Todas las funciones locales de esta versión derivada independiente están disponibles sin verificar Pro. No se incluyen los servicios en línea ni las suscripciones del autor original.';

  @override
  String get forkPrivacyConsentBody =>
      'Esta versión independiente de AVA guarda tus cuentas de Steam y secretos del autenticador en este dispositivo. Las solicitudes de Steam van directamente a Valve. La sincronización opcional solo se activa cuando configuras tu propio servidor; los datos se cifran localmente antes de sincronizarlos. Las funciones locales no requieren verificación Pro. Esta versión no usa publicidad, servicios de pago ni busca actualizaciones del proyecto original. Los comentarios solo abren las incidencias de GitHub de esta versión; no se envían informes ni registros automáticamente. No hay seguimiento ni análisis de uso. Lee el aviso de privacidad a continuación. Al continuar, lo aceptas.';

  @override
  String get forkUpdateTitle => 'Actualizaciones';

  @override
  String forkUpdateCurrentVersion(String version) {
    return 'Versión actual $version';
  }

  @override
  String get forkUpdateCheck => 'Buscar actualizaciones';

  @override
  String get forkUpdateChecking => 'Buscando actualizaciones…';

  @override
  String get forkUpdateNoRelease => 'Aún no hay ninguna versión publicada';

  @override
  String get forkUpdateUpToDate => 'Ya tienes la última versión';

  @override
  String forkUpdateAvailable(String version) {
    return 'Nueva versión $version';
  }

  @override
  String get forkUpdateReleaseNotes => 'Notas de la versión';

  @override
  String get forkUpdateNoNotes => 'No se incluyeron notas de la versión';

  @override
  String get forkUpdateDownload => 'Descargar actualización';

  @override
  String forkUpdateDownloading(String progress) {
    return 'Descargando $progress';
  }

  @override
  String get forkUpdateCancelDownload => 'Cancelar descarga';

  @override
  String get forkUpdateReady => 'Instalador descargado y verificado';

  @override
  String get forkUpdateInstall => 'Instalar actualización';

  @override
  String get forkUpdateInstallTitle => '¿Instalar esta actualización?';

  @override
  String get forkUpdateInstallAndroid =>
      'Se abrirá el instalador del sistema. Si se solicita, permite que GooeSteamKit instale aplicaciones y sigue las instrucciones.';

  @override
  String get forkUpdateInstallWindows =>
      'Se abrirá el instalador y se cerrará GooeSteamKit. Termina primero tu trabajo actual y sigue las instrucciones del instalador.';

  @override
  String get forkUpdateInstallConfirm => 'Continuar instalación';

  @override
  String get forkUpdateInstallStarted =>
      'Instalador abierto; sigue sus instrucciones';

  @override
  String get forkUpdateCheckFailed =>
      'No se pudieron buscar actualizaciones. Inténtalo más tarde.';

  @override
  String get forkUpdateDownloadFailed =>
      'Error de descarga. Inténtalo de nuevo.';

  @override
  String get forkUpdateHashFailed =>
      'La verificación falló y se bloqueó la instalación. Vuelve a descargar.';

  @override
  String get forkUpdateInstallFailed => 'No se pudo abrir el instalador.';

  @override
  String get forkUpdateNoCompatibleAsset =>
      'Esta versión no tiene un instalador para este dispositivo';

  @override
  String get forkUpdateUnverifiable =>
      'Falta una suma de verificación fiable; no se puede descargar ni instalar';

  @override
  String get forkUpdateInvalidMetadata =>
      'La información de la versión es incompleta o inválida. Inténtalo más tarde.';

  @override
  String get forkUpdateUnsupported =>
      'Este dispositivo no admite actualizaciones desde la aplicación';

  @override
  String get forkUpdateCancelled => 'Descarga cancelada';

  @override
  String get forkUpdatePermissionRequired =>
      'Permite que GooeSteamKit instale aplicaciones y vuelve aquí para instalar';

  @override
  String get forkUpdateOpenPermissionSettings =>
      'Permitir instalación de aplicaciones';

  @override
  String get forkUpdateWrongPackage =>
      'El instalador pertenece a otra aplicación y se ha bloqueado';

  @override
  String get forkUpdateSignatureMismatch =>
      'La firma no coincide con esta aplicación y se ha bloqueado';

  @override
  String get backupCodesNativeIntro =>
      'Genera aquí códigos de inicio de sesión de Steam de un solo uso. Steam requiere verificar por SMS el teléfono vinculado. Los códigos nuevos pueden sustituir a los anteriores.';

  @override
  String get backupCodesSendSms => 'Enviar SMS de verificación';

  @override
  String get backupCodesSmsPrompt => 'Introduce el código del SMS de Steam.';

  @override
  String get backupCodesSmsLabel => 'Código de verificación por SMS';

  @override
  String get backupCodesGenerate => 'Verificar y generar códigos';

  @override
  String get backupCodesReady =>
      'Tus códigos de inicio de sesión de un solo uso';

  @override
  String get backupCodesKeepSafe =>
      'Cada código se puede usar una vez. Guarda una copia impresa en un lugar seguro. GooeSteamKit no guarda los códigos; al salir de la página o cambiar de aplicación se borran de la pantalla. Steam envía un correo al generarlos o usarlos.';

  @override
  String get backupCodesClear => 'Borrar códigos';

  @override
  String get backupCodesRequestFailed =>
      'Steam no pudo completar la solicitud. No se reintentó automáticamente. Comprueba la conexión y vuelve a intentarlo manualmente.';

  @override
  String get backupCodesUnexpectedResponse =>
      'Steam devolvió una respuesta desconocida. No se pudo confirmar el resultado ni se repitió la solicitud.';

  @override
  String get backupCodesInvalidSms =>
      'Steam rechazó el código. Comprueba el SMS e inténtalo de nuevo.';

  @override
  String get backupCodesRateLimited =>
      'Steam está limitando las solicitudes. Espera antes de reintentarlo.';

  @override
  String get backupCodesPhoneRequired =>
      'Steam requiere un número de teléfono verificado en esta cuenta.';

  @override
  String get backupCodesManualHelp => 'Página oficial de Steam (opcional)';

  @override
  String get steamAccelerationTitle => 'Aceleración de Steam';

  @override
  String get steamAccelerationDesc =>
      'Se prioriza el proxy externo. Al cerrarlo, la aceleración integrada continúa las solicitudes de Steam de GooeSteamKit.';

  @override
  String get steamAccelerationOff => 'Desactivada';

  @override
  String get steamAccelerationLoading => 'Sincronizando la suscripción…';

  @override
  String get steamAccelerationStarting => 'Iniciando…';

  @override
  String get steamAccelerationRunning => 'En ejecución';

  @override
  String get steamAccelerationPaused => 'Aceleración integrada en espera';

  @override
  String get steamAccelerationFailed => 'Aceleración no disponible';

  @override
  String get steamAccelerationUnsupported =>
      'Actualmente solo compatible con Windows y Android.';

  @override
  String get steamAccelerationConfigured =>
      'Suscripción guardada en este dispositivo';

  @override
  String get steamAccelerationUnconfigured => 'Ninguna suscripción configurada';

  @override
  String get steamAccelerationConfigure => 'Añadir suscripción';

  @override
  String get steamAccelerationReplace => 'Cambiar suscripción';

  @override
  String get steamAccelerationSubscription => 'URL de suscripción';

  @override
  String get steamAccelerationSubscriptionHelp =>
      'Este enlace puede contener credenciales privadas y se guarda de forma segura. Selecciona las suscripciones y los nodos en Sincronización → Ajustes avanzados para subirlos o descargarlos cifrados con tu frase de sincronización. Después, actualiza los nodos.';

  @override
  String get steamAccelerationClear => 'Borrar suscripción';

  @override
  String get steamAccelerationClearConfirm =>
      '¿Detener la aceleración integrada y borrar la suscripción y los nodos guardados? Si la sincronización de ajustes está activada, el borrado también se sincroniza con tus otros dispositivos.';

  @override
  String get steamAccelerationSync => 'Actualizar nodos';

  @override
  String get steamAccelerationDownloadingCore =>
      'Descargando el componente de aceleración…';

  @override
  String get steamAccelerationCoreDownload =>
      'No se pudo descargar el componente desde los servidores espejo ni la fuente oficial. Inténtalo más tarde.';

  @override
  String get steamAccelerationExternalActiveHelp =>
      'Se usa la conexión externa. Con el cambio automático activado, la conexión integrada la sustituye cuando se cierra.';

  @override
  String get steamAccelerationNodes => 'Nodos';

  @override
  String get steamAccelerationNoNodes =>
      'Sincroniza la suscripción para cargar los nodos disponibles.';

  @override
  String get steamAccelerationNode => 'Nodo seleccionado';

  @override
  String get steamAccelerationStart => 'Activar cambio automático';

  @override
  String get steamAccelerationStop => 'Pausar cambio automático';

  @override
  String get steamAccelerationAuto => 'Activar al iniciar';

  @override
  String get steamAccelerationAutoDesc =>
      'Se prioriza el proxy o VPN externo; al cerrarlo, se usa la conexión integrada. La pausa manual dura hasta el próximo inicio.';

  @override
  String get steamAccelerationEnvironment => 'Detección de proxy externo';

  @override
  String get steamAccelerationExternalProxy =>
      'Proxy del sistema o PAC detectado';

  @override
  String get steamAccelerationExternalVpn => 'VPN o túnel detectado';

  @override
  String get steamAccelerationNoExternal =>
      'No se ha detectado ningún proxy externo';

  @override
  String get steamAccelerationDetectionUnavailable =>
      'Se desconoce el estado del proxy externo, por lo que la conexión integrada no se iniciará. Revisa los ajustes del proxy del sistema y vuelve a comprobar.';

  @override
  String get steamAccelerationEnvironmentHelp =>
      'Comprueba los ajustes locales mientras la aplicación está visible. No modifica el proxy ni la VPN del sistema.';

  @override
  String steamAccelerationSkipped(int count) {
    return 'Se omitieron $count nodos no compatibles.';
  }

  @override
  String get steamAccelerationInvalidSubscription =>
      'Introduce una URL de suscripción HTTP o HTTPS válida.';

  @override
  String get steamAccelerationNetworkError =>
      'No se pudo obtener la suscripción. Comprueba la conexión e inténtalo de nuevo.';

  @override
  String get steamAccelerationUnsupportedSubscription =>
      'La suscripción no contiene nodos compatibles. Usa una suscripción Clash compatible.';

  @override
  String get steamAccelerationStorageError =>
      'El almacenamiento seguro no está disponible. No se pudo guardar el ajuste.';

  @override
  String get steamAccelerationCoreUnavailable =>
      'Falta el componente de aceleración. Instala un paquete actualizado de la aplicación.';

  @override
  String get steamAccelerationCoreIntegrity =>
      'El componente de aceleración no superó la verificación y fue bloqueado.';

  @override
  String get steamAccelerationStartFailed =>
      'No se pudo iniciar la aceleración. Actualiza la comprobación del entorno e inténtalo de nuevo.';

  @override
  String get inventorySearch => 'Buscar objetos';

  @override
  String get inventoryFilterType => 'Tipo';

  @override
  String get inventoryFilterRarity => 'Rareza / calidad';

  @override
  String get inventoryFilterOther => 'Otros / sin clasificar';

  @override
  String get inventoryFilterNoMatches =>
      'Ningún objeto coincide con los filtros';

  @override
  String get inventoryFilterLoaded =>
      'Los filtros se aplican a los objetos cargados. Carga más para incluir el resto.';

  @override
  String get steamConnectionTitle => 'Comprobación de conexión';

  @override
  String get steamConnectionNotChecked => 'Sin comprobar';

  @override
  String get steamConnectionChecking => 'Comprobando conexión…';

  @override
  String get steamConnectionAvailable => 'Conexión disponible';

  @override
  String get steamConnectionPartial =>
      'Algunos servicios de Steam no están disponibles';

  @override
  String get steamConnectionUnavailable => 'Conexión a Steam no disponible';

  @override
  String get steamConnectionCheck => 'Comprobar conexión';

  @override
  String get steamConnectionApi => 'API de inicio de sesión de Steam';

  @override
  String get steamConnectionCommunity => 'Comunidad y Mercado de Steam';

  @override
  String get steamConnectionReachable => 'Accesible';

  @override
  String get steamConnectionFailed => 'Error de conexión';

  @override
  String get steamConnectionInternal => 'Conexión integrada';

  @override
  String get steamConnectionExternal => 'Proxy HTTP externo';

  @override
  String get steamConnectionSystem => 'VPN / túnel externo';

  @override
  String get steamConnectionDirect => 'Conexión directa';

  @override
  String steamConnectionCheckedAt(String time) {
    return 'Última comprobación: $time';
  }

  @override
  String get steamConnectionNoVpnIcon =>
      'Solo se enrutan las solicitudes de Steam dentro de GooeSteamKit, por lo que Android no muestra un icono de VPN. No acelera la aplicación Steam ni otras aplicaciones.';

  @override
  String get steamConnectionScope =>
      'Comprueba la API y la Comunidad de Steam por la ruta actual de GooeSteamKit sin credenciales. El resultado corresponde a esta comprobación, no a una supervisión continua.';

  @override
  String tradeSendNotSent(String reason) {
    return 'La oferta no se envió. $reason';
  }

  @override
  String get tradeCheckSendResult => 'Comprobar resultado del envío';

  @override
  String get tradeSendNotFound =>
      'Todavía no aparece una oferta nueva coincidente. Steam puede tardar en actualizarse. Revisa las ofertas pendientes y enviadas antes de volver a enviar.';

  @override
  String tradeSendCheckFailed(String reason) {
    return 'No se pudo verificar el resultado del envío. $reason';
  }

  @override
  String get tradeSendRejected =>
      'Steam rechazó esta oferta sin un motivo detallado. Revisa los objetos seleccionados y las restricciones de intercambio.';

  @override
  String get tradeSendUnreadableResponse =>
      'Steam no devolvió una confirmación de envío completa.';

  @override
  String get steamConnectionPacHelp =>
      'Se detectó un proxy del sistema, pero no un puerto HTTP ni una VPN utilizables. No se evalúan scripts PAC. Active el proxy HTTP o la VPN de la aplicación externa.';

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
    return 'Quedan aprox. $seconds s';
  }

  @override
  String forkUpdateRemainingMinutes(int minutes) {
    return 'Quedan aprox. $minutes min';
  }

  @override
  String get forkUpdateWaitingForData => 'Esperando datos…';

  @override
  String get forkUpdateVerifying => 'Verificando el instalador…';

  @override
  String get forkUpdateConnectionHint =>
      'El modo automático descarga mediante GH-Proxy sin iniciar un proxy y recurre a GitHub si es necesario. Los archivos se verifican con el SHA-256 de GitHub.';

  @override
  String get forkUpdateSourceLabel => 'Fuente de descarga';

  @override
  String get forkUpdateSourceAutomatic => 'Aceleración automática';

  @override
  String get forkUpdateSourceOfficial => 'GitHub oficial';

  @override
  String forkUpdateSourceAccelerated(String provider) {
    return 'Aceleración directa · $provider';
  }

  @override
  String get marketTabSearch => 'Mercado';

  @override
  String get marketSearchHint => 'Buscar artículos, p. ej. AK-47';

  @override
  String get marketSearchEmpty =>
      'Elige un juego y una moneda y busca un artículo. Los datos solo se cargan al buscar.';

  @override
  String get marketSearchButton => 'Buscar en el mercado';

  @override
  String get marketSearchAllGames => 'Todos los juegos';

  @override
  String get marketSearchGame => 'Juego';

  @override
  String get marketSearchCurrency => 'Moneda';

  @override
  String get marketSearchNoResults =>
      'No hay artículos coincidentes. Prueba otra búsqueda.';

  @override
  String get marketSearchMore => 'Cargar más';

  @override
  String marketSearchListings(int count) {
    return 'Anuncios: $count';
  }

  @override
  String get marketSearchPriceUnavailable => 'Precio no disponible';

  @override
  String get marketSearchPriceNote =>
      'Los precios de referencia se cargan en la moneda seleccionada solo para los artículos visibles y pueden cambiar.';

  @override
  String get marketSearchRefreshPrice => 'Actualizar precio';

  @override
  String get marketSearchRateLimited =>
      'Demasiadas solicitudes a Steam. Inténtalo de nuevo más tarde.';

  @override
  String get marketSearchUnavailable =>
      'Los artículos del mercado no están disponibles ahora. Inténtalo de nuevo más tarde.';

  @override
  String marketSearchRequestedCurrency(String currency) {
    return 'Moneda solicitada: $currency';
  }

  @override
  String get steamConnectionUnresolvedProxy =>
      'Proxy del sistema no disponible';

  @override
  String get steamDesktopLoginButton => 'Abrir Steam e iniciar sesión';

  @override
  String get steamDesktopLoginHelp =>
      'Abre Steam con la cuenta seleccionada o cambia a ella y aprueba automáticamente el código QR de la ventana de inicio de sesión de Steam de este equipo. Cierra primero los juegos en ejecución.';

  @override
  String get steamDesktopLoginPreparing => 'Preparando la cuenta seleccionada…';

  @override
  String get steamDesktopLoginWaitingQr =>
      'Esperando el código QR de inicio de sesión de Steam de este equipo…';

  @override
  String get steamDesktopLoginApproving =>
      'Aprobando el inicio de sesión de este equipo…';

  @override
  String get steamDesktopLoginWaitingAccount =>
      'Comprobando el estado de inicio de sesión de Steam…';

  @override
  String get steamDesktopLoginComplete =>
      'Se ha verificado que la cuenta actual del cliente de Steam coincide con la seleccionada.';

  @override
  String get steamDesktopLoginManual =>
      'Steam está abierto, pero no se pudo verificar su código QR de inicio de sesión local. Usa la opción de escaneo QR de abajo para continuar.';

  @override
  String get steamDesktopLoginUnconfirmed =>
      'Se ha enviado una solicitud de aprobación del inicio de sesión, pero aún no se ha confirmado la sesión de Steam. Revisa la ventana de Steam y actualiza el estado.';

  @override
  String get steamDesktopLoginCancelled =>
      'Inicio de sesión automático detenido';

  @override
  String get steamDesktopLoginCancel => 'Detener la aprobación automática';

  @override
  String get steamDesktopLoginWrongAccount =>
      'Steam tiene una sesión iniciada con otra cuenta. La aprobación automática se ha detenido.';

  @override
  String get steamClientOpen => 'Abrir Steam';

  @override
  String get steamSwitchLaunchFailed =>
      'No se pudo iniciar Steam. Comprueba la ruta de instalación y asegúrate de que Steam pueda ejecutarse con normalidad.';

  @override
  String get steamSwitchFileAccessFailed =>
      'No se pudo hacer una copia de seguridad ni modificar los ajustes de Steam. Comprueba los permisos de lectura y escritura de la carpeta de instalación.';

  @override
  String get steamDesktopLoginSession =>
      'Steam está abierto. Conectando con la cuenta seleccionada…';

  @override
  String get steamSwitchInspecting => 'Comprobando Steam en este equipo';

  @override
  String steamSwitchErrorDetails(
    String stage,
    String code,
    String systemError,
  ) {
    return 'Etapa: $stage; código de error: $code; Windows: $systemError.';
  }

  @override
  String get approveScreenBusy =>
      'Hay otra captura de pantalla en curso. Complétala o cancélala primero.';

  @override
  String get approveScreenDisplayChanged =>
      'La disposición de las pantallas ha cambiado. Vuelve a seleccionar el área del código QR.';

  @override
  String get approveScreenRegionTooLarge =>
      'El área seleccionada es demasiado grande. Selecciona solo el área del código QR.';

  @override
  String approveScreenFailedDetail(String detail) {
    return 'No se pudo capturar la pantalla. Inténtalo de nuevo. Detalles del error: $detail.';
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
      'La configuración de sincronización de contraseñas ha cambiado. Vuelve a la página de sincronización, selecciona las cuentas y pulsa Sincronizar ahora para aplicar el cambio. Puedes seguir comparando diferencias y descargando datos.';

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
  String get dashboardFriends => 'Amigos';

  @override
  String get dashboardInventory => 'Inventario';

  @override
  String get dashboardFavorites => 'Favoritos del mercado';

  @override
  String get dashboardCardsDescription =>
      'Elige las tarjetas del resumen. Las tarjetas desactivadas no se cargan. La pantalla de inicio móvil se mantiene compacta.';

  @override
  String dashboardFriendsSummary(int total, int online) {
    return '$total amigos · $online en línea';
  }

  @override
  String dashboardInventorySummary(int games, int items) {
    return '$games inventarios · $items objetos';
  }

  @override
  String get dashboardFavoritesEmpty => 'Aún no hay favoritos del mercado.';

  @override
  String get dashboardInventoryEmpty => 'No hay inventarios para mostrar.';

  @override
  String get dashboardFriendsEmpty => 'Aún no hay amigos.';

  @override
  String get dashboardFavoritesMore => 'Ver todos los favoritos';

  @override
  String dashboardFavoritesPriceNote(String currency) {
    return 'Moneda: $currency · Oferta más baja';
  }

  @override
  String dashboardCardsLimited(int count) {
    return 'Vista previa de los primeros $count elementos';
  }

  @override
  String get dashboardEditLayout => 'Ajustar posición y tamaño';

  @override
  String get dashboardFinishLayout => 'Terminar ajustes';

  @override
  String get dashboardLayoutHelp =>
      'Arrastra el control para mover una tarjeta y la esquina inferior derecha para ajustar su anchura y altura. Termina desde Diseño del resumen.';

  @override
  String get dashboardLayoutHelpMobile =>
      'Arrastra el control para mover una tarjeta hacia arriba o abajo y la esquina inferior derecha para ajustar su altura. Termina desde Diseño del resumen.';

  @override
  String get dashboardResetLayout => 'Restablecer distribución';

  @override
  String get dashboardDragCard => 'Mover tarjeta';

  @override
  String get dashboardResizeCard => 'Ajustar tamaño';

  @override
  String get dashboardLayoutSettingsHint =>
      'Abre Diseño del resumen en el resumen de la cuenta para mover las tarjetas o ajustar su tamaño.';

  @override
  String get syncAdvancedOptions => 'Ajustes avanzados';

  @override
  String get syncUploadItems => 'Elementos para sincronizar (subir)';

  @override
  String get syncPullItems => 'Elementos para descargar';

  @override
  String get syncItemAccounts => 'Cuentas y autenticadores';

  @override
  String get syncItemSettings => 'Ajustes de la aplicación';

  @override
  String get syncItemFavorites => 'Favoritos del mercado y moneda';

  @override
  String get syncItemAcceleration => 'Suscripciones de aceleración y nodos';

  @override
  String get syncSelectionEmpty => 'Ningún elemento seleccionado';

  @override
  String get syncSelectionHelp =>
      'La selección se guarda automáticamente. Cambiarla no inicia una transferencia.';

  @override
  String get syncUploadHelp =>
      'Sube los elementos seleccionados al servidor. Los datos locales no cambian.';

  @override
  String get syncPullHelp =>
      'Descarga y combina los elementos seleccionados. Conserva las cuentas y los favoritos que solo existen en este dispositivo.';

  @override
  String get syncPullNow => 'Descargar ahora';

  @override
  String get syncPulling => 'Descargando…';

  @override
  String get syncOptionsSaveFailed =>
      'No se pudieron guardar las opciones. Inténtalo de nuevo.';

  @override
  String get syncUploaded => 'Elementos subidos';

  @override
  String get syncPulled => 'Elementos descargados';

  @override
  String get syncPartialRetry =>
      'Los elementos completados se conservan. Puedes reintentar los pendientes.';

  @override
  String dashboardCachedAt(String time) {
    return 'No se pudo actualizar. Datos de las $time.';
  }

  @override
  String get approveRememberPassword =>
      'Recordar mi contraseña en este dispositivo';

  @override
  String get approvePickImage => 'Elegir un QR de la galería';

  @override
  String get approveNoQrInImage =>
      'No se encontró ningún código QR en esa imagen.';

  @override
  String get marketWatchImport => 'Importar de Steam';

  @override
  String get marketWatchImportEmpty => 'No hay productos para importar.';

  @override
  String get marketDepth => 'Órdenes y ventas';

  @override
  String get marketBid => 'Mayor oferta';

  @override
  String get marketContents => 'Contenido';

  @override
  String get marketOffers => 'Primeros 20 anuncios · Moneda de Steam';

  @override
  String get marketWear => 'Desgaste';

  @override
  String get marketBuyOrders => 'Órdenes de compra';

  @override
  String get marketNoOrders => 'Sin órdenes de compra';

  @override
  String get marketTransactions => 'Historial del mercado';

  @override
  String get marketDiscardChange => 'Retirar cambio de precio';

  @override
  String get marketDiscardHint =>
      '¿Retirar el cambio de precio y mantener el anuncio?';

  @override
  String get marketDiscarded => 'Cambio retirado.';

  @override
  String get marketDifference => 'Diferencia con el mínimo';

  @override
  String get marketRepricePending => 'Cambio pendiente';

  @override
  String get marketFeesUnavailable =>
      'Las tarifas de Steam no están disponibles. No se puede calcular el precio de compra.';

  @override
  String get marketInexactPrice =>
      'Este precio no cumple las reglas de Steam. Prueba con otro importe.';

  @override
  String get marketSteamFee => 'Tarifa de Steam';

  @override
  String get marketPublisherFee => 'Tarifa del juego';

  @override
  String get marketAutoConfirmInfo =>
      'Solo se confirman los anuncios cuyo ID coincide. Confirma los demás manualmente.';

  @override
  String get marketWatchSave => 'Guardar búsqueda';

  @override
  String get marketWatchQueries => 'Búsquedas guardadas';

  @override
  String get marketWatchEdit => 'Editar favorito';

  @override
  String get marketWatchAlias => 'Nombre visible';

  @override
  String get marketWatchGroup => 'Grupo';

  @override
  String get marketWatchGroups => 'Todos los grupos';

  @override
  String get marketWatchUngrouped => 'Sin grupo';

  @override
  String get marketWatchReorder => 'Arrastra para reordenar';

  @override
  String get marketWatchFilters => 'Filtrar y ordenar';

  @override
  String get marketWatchSort => 'Ordenar por';

  @override
  String get marketWatchDefault => 'Orden de Steam';

  @override
  String get marketWatchMin => 'Precio mínimo';

  @override
  String get marketWatchMax => 'Precio máximo';

  @override
  String get marketWatchPriceAsc => 'Precio ascendente';

  @override
  String get marketWatchPriceDesc => 'Precio descendente';

  @override
  String get marketWatchRangeError => 'Revisa el intervalo de precios.';

  @override
  String get marketWatchScope =>
      'Se filtran y ordenan los resultados cargados. El precio se consulta al mostrarse cada artículo.';

  @override
  String get marketWatchTrendUp => 'Mayor subida';

  @override
  String get marketWatchTrendDown => 'Mayor bajada';

  @override
  String get marketWatchTrendNote =>
      'Variación respecto al precio anterior en la misma moneda en esta pantalla. Los artículos con menos de dos precios van al final.';

  @override
  String get marketHistoryBought => 'Compra';

  @override
  String get marketHistorySold => 'Venta';

  @override
  String get marketHistoryListed => 'Publicado';

  @override
  String get marketHistoryRemoved => 'Retirado';

  @override
  String get marketHistoryOther => 'Actividad del mercado';

  @override
  String get marketHistoryEmpty => 'No hay transacciones en esta página.';

  @override
  String get marketHistoryFailed =>
      'No se pudo cargar el historial. Inténtalo más tarde.';
}

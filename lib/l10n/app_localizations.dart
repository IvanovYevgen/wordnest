/// App-wide UI localization for 15 languages.
/// Usage: final t = AppLocalizations.of(langCode); t.startLearning;
class AppLocalizations {
  final String _lang;
  AppLocalizations(this._lang);

  static AppLocalizations of(String langCode) => AppLocalizations(langCode);

  String _t(Map<String, String> map) => map[_lang] ?? map['en'] ?? '';

  // --- Common ---
  String get appName => 'WordNest';
  String get cancel => _t(_cancel);
  String get next => _t(_next);
  String get skip => _t(_skip);
  String get or => _t(_or);
  String get reset => _t(_reset);

  // --- Auth ---
  String get signIn => _t(_signIn);
  String get register => _t(_register);
  String get email => _t(_email);
  String get password => _t(_password);
  String get confirmPassword => _t(_confirmPassword);
  String get forgotPassword => _t(_forgotPassword);
  String get createAccount => _t(_createAccount);
  String get continueWithGoogle => _t(_continueWithGoogle);
  String get learnSubtitle => _t(_learnSubtitle);
  String get enterEmailFirst => _t(_enterEmailFirst);
  String get passwordResetSent => _t(_passwordResetSent);
  String get pleaseEnterEmail => _t(_pleaseEnterEmail);
  String get pleaseEnterValidEmail => _t(_pleaseEnterValidEmail);
  String get pleaseEnterPassword => _t(_pleaseEnterPassword);
  String get passwordTooShort => _t(_passwordTooShort);
  String get passwordsDoNotMatch => _t(_passwordsDoNotMatch);
  String get signOut => _t(_signOut);
  String get signOutQuestion => _t(_signOutQuestion);
  String signedInAs(String email) => _t(_signedInAs).replaceAll('{email}', email);
  String get googleSignInCancelled => _t(_googleSignInCancelled);
  String get noAccountFound => _t(_noAccountFound);
  String get incorrectPassword => _t(_incorrectPassword);
  String get emailAlreadyInUse => _t(_emailAlreadyInUse);
  String get weakPassword => _t(_weakPassword);
  String get invalidEmail => _t(_invalidEmail);
  String get tooManyAttempts => _t(_tooManyAttempts);
  String get invalidCredential => _t(_invalidCredential);
  String errorOccurred(String code) => _t(_errorOccurred).replaceAll('{code}', code);

  // --- Home ---
  String get startLearning => _t(_startLearning);
  String get learnNewWords => _t(_learnNewWords);
  String reviewWords(int count) => _t(_reviewWords).replaceAll('{count}', '$count');
  String get newWords => _t(_newWords);
  String get allWords => _t(_allWords);
  String get wordOfTheDay => _t(_wordOfTheDay);
  String get streak => _t(_streak);
  String get sessions => _t(_sessions);
  String get awards => _t(_awards);
  String get learned => _t(_learned);
  String get learning => _t(_learning);
  String get newWord => _t(_newWord);
  String wordsProgress(int count) => _t(_wordsProgress).replaceAll('{count}', '$count');
  String get resetProgress => _t(_resetProgress);
  String get resetProgressConfirm => _t(_resetProgressConfirm);

  // Personalized messages
  String get msgFirstWord => _t(_msgFirstWord);
  String get msgAllDone => _t(_msgAllDone);
  String msgStreakPace(int streak, int days) =>
      _t(_msgStreakPace).replaceAll('{streak}', '$streak').replaceAll('{days}', '$days');
  String msgGreatStreak(int remaining) =>
      _t(_msgGreatStreak).replaceAll('{remaining}', '$remaining');
  String msgHalfway(int remaining) =>
      _t(_msgHalfway).replaceAll('{remaining}', '$remaining');
  String msgWeekProgress(int learned) =>
      _t(_msgWeekProgress).replaceAll('{learned}', '$learned');
  String msgFoundation(int learned) =>
      _t(_msgFoundation).replaceAll('{learned}', '$learned');
  String streakAtRisk(int streak) =>
      _t(_streakAtRisk).replaceAll('{streak}', '$streak');

  // --- Flashcard ---
  String get sessionComplete => _t(_sessionComplete);
  String get allWordsStarted => _t(_allWordsStarted);
  String get noWordsDue => _t(_noWordsDue);
  String get greatJob => _t(_greatJob);
  String get correct => _t(_correct);
  String get wrong => _t(_wrong);
  String get total => _t(_total);
  String wordsMastered(int count) => _t(_wordsMastered).replaceAll('{count}', '$count');
  String get backToHome => _t(_backToHome);
  String get newMode => _t(_newMode);
  String get reviewMode => _t(_reviewMode);
  String level(int n) => _t(_level).replaceAll('{n}', '$n');
  String get tapToSee => _t(_tapToSee);
  String get tapToFlip => _t(_tapToFlip);
  String get dontKnow => _t(_dontKnow);
  String get knowIt => _t(_knowIt);
  String wordMastered(String word) => _t(_wordMasteredMsg).replaceAll('{word}', word);
  String wordLevel(String word, int box) =>
      _t(_wordLevelMsg).replaceAll('{word}', word).replaceAll('{box}', '$box');

  // --- Language Selection ---
  String get chooseLanguage => _t(_chooseLanguage);

  // --- Onboarding ---
  String get onb1Title => _t(_onb1Title);
  String get onb1Sub => _t(_onb1Sub);
  String get onb2Title => _t(_onb2Title);
  String get onb2Sub => _t(_onb2Sub);
  String get onb3Title => _t(_onb3Title);
  String get onb3Sub => _t(_onb3Sub);
  String get getStarted => _t(_getStarted);

  // ===== TRANSLATIONS =====

  static const _cancel = {
    'en': 'Cancel', 'ru': 'Отмена', 'uk': 'Скасувати', 'bg': 'Отказ', 'zh': '取消',
    'es': 'Cancelar', 'fr': 'Annuler', 'de': 'Abbrechen', 'it': 'Annulla', 'pt': 'Cancelar',
    'pl': 'Anuluj', 'cs': 'Zrušit', 'ro': 'Anulează', 'nl': 'Annuleren', 'sv': 'Avbryt', 'tr': 'İptal',
  };
  static const _next = {
    'en': 'Next', 'ru': 'Далее', 'uk': 'Далі', 'bg': 'Напред', 'zh': '下一步',
    'es': 'Siguiente', 'fr': 'Suivant', 'de': 'Weiter', 'it': 'Avanti', 'pt': 'Próximo',
    'pl': 'Dalej', 'cs': 'Další', 'ro': 'Următorul', 'nl': 'Volgende', 'sv': 'Nästa', 'tr': 'İleri',
  };
  static const _skip = {
    'en': 'Skip', 'ru': 'Пропустить', 'uk': 'Пропустити', 'bg': 'Пропусни', 'zh': '跳过',
    'es': 'Omitir', 'fr': 'Passer', 'de': 'Überspringen', 'it': 'Salta', 'pt': 'Pular',
    'pl': 'Pomiń', 'cs': 'Přeskočit', 'ro': 'Sari peste', 'nl': 'Overslaan', 'sv': 'Hoppa över', 'tr': 'Atla',
  };
  static const _or = {
    'en': 'or', 'ru': 'или', 'uk': 'або', 'bg': 'или', 'zh': '或',
    'es': 'o', 'fr': 'ou', 'de': 'oder', 'it': 'o', 'pt': 'ou',
    'pl': 'lub', 'cs': 'nebo', 'ro': 'sau', 'nl': 'of', 'sv': 'eller', 'tr': 'veya',
  };
  static const _reset = {
    'en': 'Reset', 'ru': 'Сброс', 'uk': 'Скинути', 'bg': 'Нулиране', 'zh': '重置',
    'es': 'Restablecer', 'fr': 'Réinitialiser', 'de': 'Zurücksetzen', 'it': 'Ripristina', 'pt': 'Redefinir',
    'pl': 'Resetuj', 'cs': 'Resetovat', 'ro': 'Resetează', 'nl': 'Resetten', 'sv': 'Återställ', 'tr': 'Sıfırla',
  };

  // --- Auth ---
  static const _signIn = {
    'en': 'Sign In', 'ru': 'Войти', 'uk': 'Увійти', 'bg': 'Вход', 'zh': '登录',
    'es': 'Iniciar sesión', 'fr': 'Se connecter', 'de': 'Anmelden', 'it': 'Accedi', 'pt': 'Entrar',
    'pl': 'Zaloguj się', 'cs': 'Přihlásit', 'ro': 'Conectare', 'nl': 'Inloggen', 'sv': 'Logga in', 'tr': 'Giriş yap',
  };
  static const _register = {
    'en': 'Register', 'ru': 'Регистрация', 'uk': 'Реєстрація', 'bg': 'Регистрация', 'zh': '注册',
    'es': 'Registrarse', 'fr': "S'inscrire", 'de': 'Registrieren', 'it': 'Registrati', 'pt': 'Registrar',
    'pl': 'Zarejestruj się', 'cs': 'Registrace', 'ro': 'Înregistrare', 'nl': 'Registreren', 'sv': 'Registrera', 'tr': 'Kayıt ol',
  };
  static const _email = {
    'en': 'Email', 'ru': 'Эл. почта', 'uk': 'Ел. пошта', 'bg': 'Имейл', 'zh': '邮箱',
    'es': 'Correo', 'fr': 'E-mail', 'de': 'E-Mail', 'it': 'Email', 'pt': 'E-mail',
    'pl': 'E-mail', 'cs': 'E-mail', 'ro': 'E-mail', 'nl': 'E-mail', 'sv': 'E-post', 'tr': 'E-posta',
  };
  static const _password = {
    'en': 'Password', 'ru': 'Пароль', 'uk': 'Пароль', 'bg': 'Парола', 'zh': '密码',
    'es': 'Contraseña', 'fr': 'Mot de passe', 'de': 'Passwort', 'it': 'Password', 'pt': 'Senha',
    'pl': 'Hasło', 'cs': 'Heslo', 'ro': 'Parolă', 'nl': 'Wachtwoord', 'sv': 'Lösenord', 'tr': 'Şifre',
  };
  static const _confirmPassword = {
    'en': 'Confirm Password', 'ru': 'Подтвердите пароль', 'uk': 'Підтвердіть пароль', 'bg': 'Потвърди парола', 'zh': '确认密码',
    'es': 'Confirmar contraseña', 'fr': 'Confirmer le mot de passe', 'de': 'Passwort bestätigen', 'it': 'Conferma password', 'pt': 'Confirmar senha',
    'pl': 'Potwierdź hasło', 'cs': 'Potvrdit heslo', 'ro': 'Confirmă parola', 'nl': 'Bevestig wachtwoord', 'sv': 'Bekräfta lösenord', 'tr': 'Şifreyi onayla',
  };
  static const _forgotPassword = {
    'en': 'Forgot Password?', 'ru': 'Забыли пароль?', 'uk': 'Забули пароль?', 'bg': 'Забравена парола?', 'zh': '忘记密码？',
    'es': '¿Olvidaste tu contraseña?', 'fr': 'Mot de passe oublié ?', 'de': 'Passwort vergessen?', 'it': 'Password dimenticata?', 'pt': 'Esqueceu a senha?',
    'pl': 'Zapomniałeś hasła?', 'cs': 'Zapomněli jste heslo?', 'ro': 'Ai uitat parola?', 'nl': 'Wachtwoord vergeten?', 'sv': 'Glömt lösenord?', 'tr': 'Şifreni mi unuttun?',
  };
  static const _createAccount = {
    'en': 'Create Account', 'ru': 'Создать аккаунт', 'uk': 'Створити акаунт', 'bg': 'Създай акаунт', 'zh': '创建账户',
    'es': 'Crear cuenta', 'fr': 'Créer un compte', 'de': 'Konto erstellen', 'it': 'Crea account', 'pt': 'Criar conta',
    'pl': 'Utwórz konto', 'cs': 'Vytvořit účet', 'ro': 'Creează cont', 'nl': 'Account aanmaken', 'sv': 'Skapa konto', 'tr': 'Hesap oluştur',
  };
  static const _continueWithGoogle = {
    'en': 'Continue with Google', 'ru': 'Войти через Google', 'uk': 'Увійти через Google', 'bg': 'Продължи с Google', 'zh': '使用Google登录',
    'es': 'Continuar con Google', 'fr': 'Continuer avec Google', 'de': 'Weiter mit Google', 'it': 'Continua con Google', 'pt': 'Continuar com Google',
    'pl': 'Kontynuuj z Google', 'cs': 'Pokračovat přes Google', 'ro': 'Continuă cu Google', 'nl': 'Doorgaan met Google', 'sv': 'Fortsätt med Google', 'tr': 'Google ile devam et',
  };
  static const _learnSubtitle = {
    'en': 'Learn 100 essential English words', 'ru': 'Выучите 100 базовых английских слов', 'uk': 'Вивчіть 100 базових англійських слів', 'bg': 'Научете 100 основни английски думи', 'zh': '学习100个基础英语单词',
    'es': 'Aprende 100 palabras esenciales en inglés', 'fr': 'Apprenez 100 mots anglais essentiels', 'de': 'Lernen Sie 100 wichtige englische Wörter', 'it': 'Impara 100 parole inglesi essenziali', 'pt': 'Aprenda 100 palavras essenciais em inglês',
    'pl': 'Naucz się 100 podstawowych angielskich słów', 'cs': 'Naučte se 100 základních anglických slov', 'ro': 'Învață 100 de cuvinte esențiale în engleză', 'nl': 'Leer 100 essentiële Engelse woorden', 'sv': 'Lär dig 100 viktiga engelska ord', 'tr': '100 temel İngilizce kelime öğrenin',
  };
  static const _enterEmailFirst = {
    'en': 'Enter your email first', 'ru': 'Сначала введите email', 'uk': 'Спочатку введіть email', 'bg': 'Първо въведете имейл', 'zh': '请先输入邮箱',
    'es': 'Primero ingresa tu correo', 'fr': "Entrez d'abord votre e-mail", 'de': 'Geben Sie zuerst Ihre E-Mail ein', 'it': 'Inserisci prima la tua email', 'pt': 'Digite seu e-mail primeiro',
    'pl': 'Najpierw wpisz e-mail', 'cs': 'Nejdříve zadejte e-mail', 'ro': 'Introduceți mai întâi e-mailul', 'nl': 'Voer eerst uw e-mail in', 'sv': 'Ange din e-post först', 'tr': 'Önce e-postanızı girin',
  };
  static const _passwordResetSent = {
    'en': 'Password reset email sent! Check your inbox.', 'ru': 'Письмо для сброса пароля отправлено!', 'uk': 'Лист для скидання пароля надіслано!', 'bg': 'Изпратен е имейл за нулиране на паролата!', 'zh': '密码重置邮件已发送！请检查收件箱。',
    'es': '¡Correo de restablecimiento enviado!', 'fr': 'E-mail de réinitialisation envoyé !', 'de': 'E-Mail zum Zurücksetzen gesendet!', 'it': 'Email di reimpostazione inviata!', 'pt': 'E-mail de redefinição enviado!',
    'pl': 'E-mail do resetowania hasła wysłany!', 'cs': 'E-mail pro reset hesla odeslán!', 'ro': 'E-mail de resetare trimis!', 'nl': 'Wachtwoord reset e-mail verzonden!', 'sv': 'E-post för lösenordsåterställning skickad!', 'tr': 'Şifre sıfırlama e-postası gönderildi!',
  };
  static const _pleaseEnterEmail = {
    'en': 'Please enter your email', 'ru': 'Введите email', 'uk': 'Введіть email', 'bg': 'Въведете имейл', 'zh': '请输入邮箱',
    'es': 'Ingresa tu correo', 'fr': 'Entrez votre e-mail', 'de': 'Geben Sie Ihre E-Mail ein', 'it': 'Inserisci la tua email', 'pt': 'Digite seu e-mail',
    'pl': 'Wpisz e-mail', 'cs': 'Zadejte e-mail', 'ro': 'Introduceți e-mailul', 'nl': 'Voer uw e-mail in', 'sv': 'Ange din e-post', 'tr': 'E-postanızı girin',
  };
  static const _pleaseEnterValidEmail = {
    'en': 'Please enter a valid email', 'ru': 'Введите корректный email', 'uk': 'Введіть коректний email', 'bg': 'Въведете валиден имейл', 'zh': '请输入有效邮箱',
    'es': 'Ingresa un correo válido', 'fr': 'Entrez un e-mail valide', 'de': 'Geben Sie eine gültige E-Mail ein', 'it': 'Inserisci un\'email valida', 'pt': 'Digite um e-mail válido',
    'pl': 'Wpisz poprawny e-mail', 'cs': 'Zadejte platný e-mail', 'ro': 'Introduceți un e-mail valid', 'nl': 'Voer een geldig e-mailadres in', 'sv': 'Ange en giltig e-post', 'tr': 'Geçerli bir e-posta girin',
  };
  static const _pleaseEnterPassword = {
    'en': 'Please enter your password', 'ru': 'Введите пароль', 'uk': 'Введіть пароль', 'bg': 'Въведете парола', 'zh': '请输入密码',
    'es': 'Ingresa tu contraseña', 'fr': 'Entrez votre mot de passe', 'de': 'Geben Sie Ihr Passwort ein', 'it': 'Inserisci la tua password', 'pt': 'Digite sua senha',
    'pl': 'Wpisz hasło', 'cs': 'Zadejte heslo', 'ro': 'Introduceți parola', 'nl': 'Voer uw wachtwoord in', 'sv': 'Ange ditt lösenord', 'tr': 'Şifrenizi girin',
  };
  static const _passwordTooShort = {
    'en': 'Password must be at least 6 characters', 'ru': 'Пароль минимум 6 символов', 'uk': 'Пароль мінімум 6 символів', 'bg': 'Паролата трябва да е поне 6 символа', 'zh': '密码至少6个字符',
    'es': 'La contraseña debe tener al menos 6 caracteres', 'fr': 'Le mot de passe doit contenir au moins 6 caractères', 'de': 'Passwort muss mindestens 6 Zeichen haben', 'it': 'La password deve avere almeno 6 caratteri', 'pt': 'A senha deve ter pelo menos 6 caracteres',
    'pl': 'Hasło musi mieć co najmniej 6 znaków', 'cs': 'Heslo musí mít alespoň 6 znaků', 'ro': 'Parola trebuie să aibă cel puțin 6 caractere', 'nl': 'Wachtwoord moet minimaal 6 tekens bevatten', 'sv': 'Lösenordet måste vara minst 6 tecken', 'tr': 'Şifre en az 6 karakter olmalı',
  };
  static const _passwordsDoNotMatch = {
    'en': 'Passwords do not match', 'ru': 'Пароли не совпадают', 'uk': 'Паролі не збігаються', 'bg': 'Паролите не съвпадат', 'zh': '密码不匹配',
    'es': 'Las contraseñas no coinciden', 'fr': 'Les mots de passe ne correspondent pas', 'de': 'Passwörter stimmen nicht überein', 'it': 'Le password non corrispondono', 'pt': 'As senhas não coincidem',
    'pl': 'Hasła nie pasują', 'cs': 'Hesla se neshodují', 'ro': 'Parolele nu se potrivesc', 'nl': 'Wachtwoorden komen niet overeen', 'sv': 'Lösenorden matchar inte', 'tr': 'Şifreler eşleşmiyor',
  };
  static const _signOut = {
    'en': 'Sign Out', 'ru': 'Выйти', 'uk': 'Вийти', 'bg': 'Изход', 'zh': '退出',
    'es': 'Cerrar sesión', 'fr': 'Se déconnecter', 'de': 'Abmelden', 'it': 'Esci', 'pt': 'Sair',
    'pl': 'Wyloguj się', 'cs': 'Odhlásit', 'ro': 'Deconectare', 'nl': 'Uitloggen', 'sv': 'Logga ut', 'tr': 'Çıkış yap',
  };
  static const _signOutQuestion = {
    'en': 'Sign Out?', 'ru': 'Выйти?', 'uk': 'Вийти?', 'bg': 'Изход?', 'zh': '退出？',
    'es': '¿Cerrar sesión?', 'fr': 'Se déconnecter ?', 'de': 'Abmelden?', 'it': 'Esci?', 'pt': 'Sair?',
    'pl': 'Wylogować się?', 'cs': 'Odhlásit se?', 'ro': 'Deconectare?', 'nl': 'Uitloggen?', 'sv': 'Logga ut?', 'tr': 'Çıkış yap?',
  };
  static const _signedInAs = {
    'en': 'Signed in as {email}', 'ru': 'Вы вошли как {email}', 'uk': 'Ви увійшли як {email}', 'bg': 'Влезли сте като {email}', 'zh': '已登录为 {email}',
    'es': 'Conectado como {email}', 'fr': 'Connecté en tant que {email}', 'de': 'Angemeldet als {email}', 'it': 'Connesso come {email}', 'pt': 'Conectado como {email}',
    'pl': 'Zalogowano jako {email}', 'cs': 'Přihlášen jako {email}', 'ro': 'Conectat ca {email}', 'nl': 'Ingelogd als {email}', 'sv': 'Inloggad som {email}', 'tr': '{email} olarak giriş yapıldı',
  };
  static const _googleSignInCancelled = {
    'en': 'Google Sign-In was cancelled or failed. Please try again.', 'ru': 'Вход через Google отменён или не удался. Попробуйте снова.', 'uk': 'Вхід через Google скасовано або не вдалося. Спробуйте ще раз.', 'bg': 'Входът с Google беше отменен или неуспешен.', 'zh': 'Google登录已取消或失败，请重试。',
    'es': 'Inicio con Google cancelado o fallido. Inténtalo de nuevo.', 'fr': 'Connexion Google annulée ou échouée. Réessayez.', 'de': 'Google-Anmeldung abgebrochen oder fehlgeschlagen.', 'it': 'Accesso Google annullato o fallito. Riprova.', 'pt': 'Login com Google cancelado ou falhou. Tente novamente.',
    'pl': 'Logowanie przez Google anulowane lub nie powiodło się.', 'cs': 'Přihlášení přes Google zrušeno nebo selhalo.', 'ro': 'Conectarea cu Google a fost anulată sau a eșuat.', 'nl': 'Google-inloggen geannuleerd of mislukt.', 'sv': 'Google-inloggning avbruten eller misslyckad.', 'tr': 'Google girişi iptal edildi veya başarısız oldu.',
  };
  static const _noAccountFound = {
    'en': 'No account found with this email.', 'ru': 'Аккаунт с таким email не найден.', 'uk': 'Акаунт з таким email не знайдено.', 'bg': 'Не е намерен акаунт с този имейл.', 'zh': '未找到此邮箱的账户。',
    'es': 'No se encontró cuenta con este correo.', 'fr': 'Aucun compte trouvé avec cet e-mail.', 'de': 'Kein Konto mit dieser E-Mail gefunden.', 'it': 'Nessun account trovato con questa email.', 'pt': 'Nenhuma conta encontrada com este e-mail.',
    'pl': 'Nie znaleziono konta z tym e-mailem.', 'cs': 'Účet s tímto e-mailem nebyl nalezen.', 'ro': 'Nu s-a găsit un cont cu acest e-mail.', 'nl': 'Geen account gevonden met dit e-mailadres.', 'sv': 'Inget konto hittat med denna e-post.', 'tr': 'Bu e-posta ile hesap bulunamadı.',
  };
  static const _incorrectPassword = {
    'en': 'Incorrect password.', 'ru': 'Неверный пароль.', 'uk': 'Невірний пароль.', 'bg': 'Грешна парола.', 'zh': '密码错误。',
    'es': 'Contraseña incorrecta.', 'fr': 'Mot de passe incorrect.', 'de': 'Falsches Passwort.', 'it': 'Password errata.', 'pt': 'Senha incorreta.',
    'pl': 'Nieprawidłowe hasło.', 'cs': 'Nesprávné heslo.', 'ro': 'Parolă incorectă.', 'nl': 'Onjuist wachtwoord.', 'sv': 'Felaktigt lösenord.', 'tr': 'Yanlış şifre.',
  };
  static const _emailAlreadyInUse = {
    'en': 'An account already exists with this email.', 'ru': 'Аккаунт с таким email уже существует.', 'uk': 'Акаунт з таким email вже існує.', 'bg': 'Вече съществува акаунт с този имейл.', 'zh': '此邮箱已注册。',
    'es': 'Ya existe una cuenta con este correo.', 'fr': 'Un compte existe déjà avec cet e-mail.', 'de': 'Ein Konto mit dieser E-Mail existiert bereits.', 'it': 'Esiste già un account con questa email.', 'pt': 'Já existe uma conta com este e-mail.',
    'pl': 'Konto z tym e-mailem już istnieje.', 'cs': 'Účet s tímto e-mailem již existuje.', 'ro': 'Există deja un cont cu acest e-mail.', 'nl': 'Er bestaat al een account met dit e-mailadres.', 'sv': 'Ett konto med denna e-post finns redan.', 'tr': 'Bu e-posta ile zaten bir hesap var.',
  };
  static const _weakPassword = {
    'en': 'Password is too weak. Use at least 6 characters.', 'ru': 'Пароль слишком слабый. Минимум 6 символов.', 'uk': 'Пароль занадто слабкий. Мінімум 6 символів.', 'bg': 'Паролата е твърде слаба. Минимум 6 символа.', 'zh': '密码太弱，至少6个字符。',
    'es': 'La contraseña es muy débil. Usa al menos 6 caracteres.', 'fr': 'Mot de passe trop faible. Minimum 6 caractères.', 'de': 'Passwort zu schwach. Mindestens 6 Zeichen.', 'it': 'Password troppo debole. Almeno 6 caratteri.', 'pt': 'Senha muito fraca. Use pelo menos 6 caracteres.',
    'pl': 'Hasło zbyt słabe. Minimum 6 znaków.', 'cs': 'Heslo je příliš slabé. Minimálně 6 znaků.', 'ro': 'Parola este prea slabă. Minim 6 caractere.', 'nl': 'Wachtwoord te zwak. Minimaal 6 tekens.', 'sv': 'Lösenordet är för svagt. Minst 6 tecken.', 'tr': 'Şifre çok zayıf. En az 6 karakter kullanın.',
  };
  static const _invalidEmail = {
    'en': 'Please enter a valid email address.', 'ru': 'Введите корректный email.', 'uk': 'Введіть коректний email.', 'bg': 'Въведете валиден имейл адрес.', 'zh': '请输入有效的邮箱地址。',
    'es': 'Ingresa un correo válido.', 'fr': 'Entrez une adresse e-mail valide.', 'de': 'Geben Sie eine gültige E-Mail-Adresse ein.', 'it': 'Inserisci un indirizzo email valido.', 'pt': 'Digite um endereço de e-mail válido.',
    'pl': 'Wpisz prawidłowy adres e-mail.', 'cs': 'Zadejte platnou e-mailovou adresu.', 'ro': 'Introduceți o adresă de e-mail validă.', 'nl': 'Voer een geldig e-mailadres in.', 'sv': 'Ange en giltig e-postadress.', 'tr': 'Geçerli bir e-posta adresi girin.',
  };
  static const _tooManyAttempts = {
    'en': 'Too many attempts. Please try again later.', 'ru': 'Слишком много попыток. Попробуйте позже.', 'uk': 'Забагато спроб. Спробуйте пізніше.', 'bg': 'Твърде много опити. Опитайте по-късно.', 'zh': '尝试次数过多，请稍后再试。',
    'es': 'Demasiados intentos. Inténtalo más tarde.', 'fr': 'Trop de tentatives. Réessayez plus tard.', 'de': 'Zu viele Versuche. Versuchen Sie es später.', 'it': 'Troppi tentativi. Riprova più tardi.', 'pt': 'Muitas tentativas. Tente novamente mais tarde.',
    'pl': 'Zbyt wiele prób. Spróbuj później.', 'cs': 'Příliš mnoho pokusů. Zkuste to později.', 'ro': 'Prea multe încercări. Încercați mai târziu.', 'nl': 'Te veel pogingen. Probeer het later opnieuw.', 'sv': 'För många försök. Försök igen senare.', 'tr': 'Çok fazla deneme. Daha sonra tekrar deneyin.',
  };
  static const _invalidCredential = {
    'en': 'Invalid email or password.', 'ru': 'Неверный email или пароль.', 'uk': 'Невірний email або пароль.', 'bg': 'Невалиден имейл или парола.', 'zh': '邮箱或密码无效。',
    'es': 'Correo o contraseña inválidos.', 'fr': 'E-mail ou mot de passe invalide.', 'de': 'Ungültige E-Mail oder Passwort.', 'it': 'Email o password non validi.', 'pt': 'E-mail ou senha inválidos.',
    'pl': 'Nieprawidłowy e-mail lub hasło.', 'cs': 'Neplatný e-mail nebo heslo.', 'ro': 'E-mail sau parolă invalidă.', 'nl': 'Ongeldig e-mailadres of wachtwoord.', 'sv': 'Ogiltig e-post eller lösenord.', 'tr': 'Geçersiz e-posta veya şifre.',
  };
  static const _errorOccurred = {
    'en': 'An error occurred ({code}). Please try again.', 'ru': 'Произошла ошибка ({code}). Попробуйте снова.', 'uk': 'Сталася помилка ({code}). Спробуйте ще раз.', 'bg': 'Възникна грешка ({code}). Опитайте отново.', 'zh': '发生错误（{code}）。请重试。',
    'es': 'Ocurrió un error ({code}). Inténtalo de nuevo.', 'fr': 'Une erreur est survenue ({code}). Réessayez.', 'de': 'Ein Fehler ist aufgetreten ({code}). Versuchen Sie es erneut.', 'it': 'Si è verificato un errore ({code}). Riprova.', 'pt': 'Ocorreu um erro ({code}). Tente novamente.',
    'pl': 'Wystąpił błąd ({code}). Spróbuj ponownie.', 'cs': 'Došlo k chybě ({code}). Zkuste to znovu.', 'ro': 'A apărut o eroare ({code}). Încercați din nou.', 'nl': 'Er is een fout opgetreden ({code}). Probeer opnieuw.', 'sv': 'Ett fel uppstod ({code}). Försök igen.', 'tr': 'Bir hata oluştu ({code}). Tekrar deneyin.',
  };

  // --- Home ---
  static const _startLearning = {
    'en': 'Start Learning', 'ru': 'Начать обучение', 'uk': 'Почати навчання', 'bg': 'Започни обучение', 'zh': '开始学习',
    'es': 'Empezar a aprender', 'fr': "Commencer l'apprentissage", 'de': 'Lernen starten', 'it': 'Inizia a imparare', 'pt': 'Começar a aprender',
    'pl': 'Zacznij się uczyć', 'cs': 'Začít se učit', 'ro': 'Începe să înveți', 'nl': 'Begin met leren', 'sv': 'Börja lära', 'tr': 'Öğrenmeye başla',
  };
  static const _learnNewWords = {
    'en': 'Learn New Words', 'ru': 'Учить новые слова', 'uk': 'Вчити нові слова', 'bg': 'Нови думи', 'zh': '学习新单词',
    'es': 'Aprender nuevas palabras', 'fr': 'Apprendre de nouveaux mots', 'de': 'Neue Wörter lernen', 'it': 'Impara nuove parole', 'pt': 'Aprender novas palavras',
    'pl': 'Ucz się nowych słów', 'cs': 'Učit se nová slova', 'ro': 'Învață cuvinte noi', 'nl': 'Nieuwe woorden leren', 'sv': 'Lär dig nya ord', 'tr': 'Yeni kelimeler öğren',
  };
  static const _reviewWords = {
    'en': 'Review {count} Words', 'ru': 'Повторить {count} слов', 'uk': 'Повторити {count} слів', 'bg': 'Преговор на {count} думи', 'zh': '复习{count}个单词',
    'es': 'Repasar {count} palabras', 'fr': 'Réviser {count} mots', 'de': '{count} Wörter wiederholen', 'it': 'Ripassa {count} parole', 'pt': 'Revisar {count} palavras',
    'pl': 'Powtórz {count} słów', 'cs': 'Opakovat {count} slov', 'ro': 'Repetă {count} cuvinte', 'nl': '{count} woorden herhalen', 'sv': 'Repetera {count} ord', 'tr': '{count} kelimeyi tekrarla',
  };
  static const _newWords = {
    'en': 'New Words', 'ru': 'Новые слова', 'uk': 'Нові слова', 'bg': 'Нови думи', 'zh': '新单词',
    'es': 'Nuevas palabras', 'fr': 'Nouveaux mots', 'de': 'Neue Wörter', 'it': 'Nuove parole', 'pt': 'Novas palavras',
    'pl': 'Nowe słowa', 'cs': 'Nová slova', 'ro': 'Cuvinte noi', 'nl': 'Nieuwe woorden', 'sv': 'Nya ord', 'tr': 'Yeni kelimeler',
  };
  static const _allWords = {
    'en': 'All Words', 'ru': 'Все слова', 'uk': 'Усі слова', 'bg': 'Всички думи', 'zh': '所有单词',
    'es': 'Todas las palabras', 'fr': 'Tous les mots', 'de': 'Alle Wörter', 'it': 'Tutte le parole', 'pt': 'Todas as palavras',
    'pl': 'Wszystkie słowa', 'cs': 'Všechna slova', 'ro': 'Toate cuvintele', 'nl': 'Alle woorden', 'sv': 'Alla ord', 'tr': 'Tüm kelimeler',
  };
  static const _wordOfTheDay = {
    'en': 'Word of the Day', 'ru': 'Слово дня', 'uk': 'Слово дня', 'bg': 'Дума на деня', 'zh': '每日一词',
    'es': 'Palabra del día', 'fr': 'Mot du jour', 'de': 'Wort des Tages', 'it': 'Parola del giorno', 'pt': 'Palavra do dia',
    'pl': 'Słowo dnia', 'cs': 'Slovo dne', 'ro': 'Cuvântul zilei', 'nl': 'Woord van de dag', 'sv': 'Dagens ord', 'tr': 'Günün kelimesi',
  };
  static const _streak = {
    'en': 'Streak', 'ru': 'Серия', 'uk': 'Серія', 'bg': 'Поредица', 'zh': '连续',
    'es': 'Racha', 'fr': 'Série', 'de': 'Serie', 'it': 'Serie', 'pt': 'Sequência',
    'pl': 'Seria', 'cs': 'Série', 'ro': 'Serie', 'nl': 'Reeks', 'sv': 'Svit', 'tr': 'Seri',
  };
  static const _sessions = {
    'en': 'Sessions', 'ru': 'Сессии', 'uk': 'Сесії', 'bg': 'Сесии', 'zh': '学习次数',
    'es': 'Sesiones', 'fr': 'Sessions', 'de': 'Sitzungen', 'it': 'Sessioni', 'pt': 'Sessões',
    'pl': 'Sesje', 'cs': 'Relace', 'ro': 'Sesiuni', 'nl': 'Sessies', 'sv': 'Sessioner', 'tr': 'Oturumlar',
  };
  static const _awards = {
    'en': 'Awards', 'ru': 'Награды', 'uk': 'Нагороди', 'bg': 'Награди', 'zh': '成就',
    'es': 'Premios', 'fr': 'Récompenses', 'de': 'Auszeichnungen', 'it': 'Premi', 'pt': 'Prêmios',
    'pl': 'Nagrody', 'cs': 'Ocenění', 'ro': 'Premii', 'nl': 'Prijzen', 'sv': 'Utmärkelser', 'tr': 'Ödüller',
  };
  static const _learned = {
    'en': 'Learned', 'ru': 'Выучено', 'uk': 'Вивчено', 'bg': 'Научени', 'zh': '已学',
    'es': 'Aprendidas', 'fr': 'Appris', 'de': 'Gelernt', 'it': 'Imparate', 'pt': 'Aprendidas',
    'pl': 'Nauczone', 'cs': 'Naučeno', 'ro': 'Învățate', 'nl': 'Geleerd', 'sv': 'Inlärda', 'tr': 'Öğrenilen',
  };
  static const _learning = {
    'en': 'Learning', 'ru': 'Изучаю', 'uk': 'Вивчаю', 'bg': 'Уча', 'zh': '学习中',
    'es': 'Aprendiendo', 'fr': 'En cours', 'de': 'Lernend', 'it': 'In corso', 'pt': 'Aprendendo',
    'pl': 'W nauce', 'cs': 'Učím se', 'ro': 'Învăț', 'nl': 'Aan het leren', 'sv': 'Lär mig', 'tr': 'Öğreniliyor',
  };
  static const _newWord = {
    'en': 'New', 'ru': 'Новые', 'uk': 'Нові', 'bg': 'Нови', 'zh': '新',
    'es': 'Nuevas', 'fr': 'Nouveau', 'de': 'Neu', 'it': 'Nuove', 'pt': 'Novas',
    'pl': 'Nowe', 'cs': 'Nová', 'ro': 'Noi', 'nl': 'Nieuw', 'sv': 'Nya', 'tr': 'Yeni',
  };
  static const _wordsProgress = {
    'en': '{count} / 100 words', 'ru': '{count} / 100 слов', 'uk': '{count} / 100 слів', 'bg': '{count} / 100 думи', 'zh': '{count} / 100 个单词',
    'es': '{count} / 100 palabras', 'fr': '{count} / 100 mots', 'de': '{count} / 100 Wörter', 'it': '{count} / 100 parole', 'pt': '{count} / 100 palavras',
    'pl': '{count} / 100 słów', 'cs': '{count} / 100 slov', 'ro': '{count} / 100 cuvinte', 'nl': '{count} / 100 woorden', 'sv': '{count} / 100 ord', 'tr': '{count} / 100 kelime',
  };
  static const _resetProgress = {
    'en': 'Reset Progress?', 'ru': 'Сбросить прогресс?', 'uk': 'Скинути прогрес?', 'bg': 'Нулиране на прогреса?', 'zh': '重置进度？',
    'es': '¿Restablecer progreso?', 'fr': 'Réinitialiser le progrès ?', 'de': 'Fortschritt zurücksetzen?', 'it': 'Ripristinare progresso?', 'pt': 'Redefinir progresso?',
    'pl': 'Zresetować postęp?', 'cs': 'Resetovat pokrok?', 'ro': 'Resetați progresul?', 'nl': 'Voortgang resetten?', 'sv': 'Återställ framsteg?', 'tr': 'İlerlemeyi sıfırla?',
  };
  static const _resetProgressConfirm = {
    'en': 'This will clear all your learning progress. This action cannot be undone.', 'ru': 'Весь прогресс обучения будет удалён. Это действие необратимо.', 'uk': 'Весь прогрес навчання буде видалено. Цю дію неможливо скасувати.', 'bg': 'Целият прогрес ще бъде изтрит. Това действие е необратимо.', 'zh': '这将清除所有学习进度。此操作无法撤销。',
    'es': 'Se borrará todo tu progreso. Esta acción no se puede deshacer.', 'fr': 'Cela effacera tout votre progrès. Cette action est irréversible.', 'de': 'Der gesamte Lernfortschritt wird gelöscht. Diese Aktion kann nicht rückgängig gemacht werden.', 'it': 'Questo cancellerà tutto il tuo progresso. Questa azione è irreversibile.', 'pt': 'Isso limpará todo o seu progresso. Esta ação não pode ser desfeita.',
    'pl': 'Cały postęp nauki zostanie usunięty. Tej czynności nie można cofnąć.', 'cs': 'Veškerý pokrok bude smazán. Tuto akci nelze vrátit.', 'ro': 'Tot progresul va fi șters. Această acțiune nu poate fi anulată.', 'nl': 'Alle leervoortgang wordt gewist. Dit kan niet ongedaan worden gemaakt.', 'sv': 'All inlärningsframsteg raderas. Denna åtgärd kan inte ångras.', 'tr': 'Tüm öğrenme ilerlemesi silinecek. Bu işlem geri alınamaz.',
  };

  // Personalized messages
  static const _msgFirstWord = {
    'en': 'Start your journey — learn your first word!', 'ru': 'Начните путь — выучите первое слово!', 'uk': 'Почніть шлях — вивчіть перше слово!', 'bg': 'Започнете пътя — научете първата дума!', 'zh': '开始你的旅程——学习第一个单词！',
    'es': '¡Empieza tu viaje — aprende tu primera palabra!', 'fr': 'Commencez votre voyage — apprenez votre premier mot !', 'de': 'Starten Sie Ihre Reise — lernen Sie Ihr erstes Wort!', 'it': 'Inizia il tuo viaggio — impara la prima parola!', 'pt': 'Comece sua jornada — aprenda sua primeira palavra!',
    'pl': 'Rozpocznij podróż — naucz się pierwszego słowa!', 'cs': 'Začněte cestu — naučte se první slovo!', 'ro': 'Începe călătoria — învață primul cuvânt!', 'nl': 'Begin je reis — leer je eerste woord!', 'sv': 'Börja din resa — lär dig ditt första ord!', 'tr': 'Yolculuğuna başla — ilk kelimeni öğren!',
  };
  static const _msgAllDone = {
    'en': 'Amazing! You mastered all 100 words!', 'ru': 'Потрясающе! Вы выучили все 100 слов!', 'uk': 'Чудово! Ви вивчили всі 100 слів!', 'bg': 'Невероятно! Научихте всичките 100 думи!', 'zh': '太棒了！你已掌握全部100个单词！',
    'es': '¡Increíble! ¡Dominaste las 100 palabras!', 'fr': 'Incroyable ! Vous maîtrisez les 100 mots !', 'de': 'Fantastisch! Sie beherrschen alle 100 Wörter!', 'it': 'Fantastico! Hai imparato tutte le 100 parole!', 'pt': 'Incrível! Você dominou todas as 100 palavras!',
    'pl': 'Niesamowite! Opanowałeś wszystkie 100 słów!', 'cs': 'Úžasné! Zvládli jste všech 100 slov!', 'ro': 'Uimitor! Ai învățat toate cele 100 de cuvinte!', 'nl': 'Geweldig! Je beheerst alle 100 woorden!', 'sv': 'Fantastiskt! Du behärskar alla 100 ord!', 'tr': 'Harika! 100 kelimenin hepsini öğrendin!',
  };
  static const _msgStreakPace = {
    'en': '{streak}-day streak! At this pace, you\'ll finish in ~{days} days', 'ru': 'Серия {streak} дней! В таком темпе закончите за ~{days} дн.', 'uk': 'Серія {streak} днів! У такому темпі закінчите за ~{days} дн.', 'bg': 'Поредица от {streak} дни! С това темпо ще приключите за ~{days} дни', 'zh': '连续{streak}天！按此速度，约{days}天完成',
    'es': '¡Racha de {streak} días! A este ritmo, terminarás en ~{days} días', 'fr': 'Série de {streak} jours ! À ce rythme, vous finirez en ~{days} jours', 'de': '{streak}-Tage-Serie! In diesem Tempo fertig in ~{days} Tagen', 'it': 'Serie di {streak} giorni! A questo ritmo finirai in ~{days} giorni', 'pt': 'Sequência de {streak} dias! Nesse ritmo, você terminará em ~{days} dias',
    'pl': 'Seria {streak} dni! W tym tempie skończysz za ~{days} dni', 'cs': 'Série {streak} dní! Tímto tempem dokončíte za ~{days} dní', 'ro': 'Serie de {streak} zile! În acest ritm, vei termina în ~{days} zile', 'nl': '{streak}-daagse reeks! Op dit tempo klaar in ~{days} dagen', 'sv': '{streak}-dagars svit! I denna takt klar om ~{days} dagar', 'tr': '{streak} günlük seri! Bu tempoda ~{days} günde bitirirsin',
  };
  static const _msgGreatStreak = {
    'en': 'Great streak! {remaining} words to go', 'ru': 'Отличная серия! Осталось {remaining} слов', 'uk': 'Чудова серія! Залишилось {remaining} слів', 'bg': 'Страхотна поредица! Остават {remaining} думи', 'zh': '连续学习真棒！还剩{remaining}个单词',
    'es': '¡Gran racha! Faltan {remaining} palabras', 'fr': 'Super série ! Encore {remaining} mots', 'de': 'Tolle Serie! Noch {remaining} Wörter', 'it': 'Ottima serie! Mancano {remaining} parole', 'pt': 'Ótima sequência! Faltam {remaining} palavras',
    'pl': 'Świetna seria! Zostało {remaining} słów', 'cs': 'Skvělá série! Zbývá {remaining} slov', 'ro': 'Serie grozavă! Mai ai {remaining} cuvinte', 'nl': 'Geweldige reeks! Nog {remaining} woorden', 'sv': 'Bra svit! {remaining} ord kvar', 'tr': 'Harika seri! {remaining} kelime kaldı',
  };
  static const _msgHalfway = {
    'en': 'Over halfway! Only {remaining} words left', 'ru': 'Больше половины! Осталось {remaining} слов', 'uk': 'Більше половини! Залишилось {remaining} слів', 'bg': 'Над половината! Остават само {remaining} думи', 'zh': '已过半！只剩{remaining}个单词',
    'es': '¡Más de la mitad! Solo faltan {remaining} palabras', 'fr': 'Plus de la moitié ! Plus que {remaining} mots', 'de': 'Über die Hälfte! Nur noch {remaining} Wörter', 'it': 'Oltre metà! Solo {remaining} parole rimaste', 'pt': 'Mais da metade! Só faltam {remaining} palavras',
    'pl': 'Ponad połowa! Zostało {remaining} słów', 'cs': 'Přes polovinu! Zbývá jen {remaining} slov', 'ro': 'Peste jumătate! Mai ai doar {remaining} cuvinte', 'nl': 'Over de helft! Nog maar {remaining} woorden', 'sv': 'Över halvvägs! Bara {remaining} ord kvar', 'tr': 'Yarıdan fazlası tamam! Sadece {remaining} kelime kaldı',
  };
  static const _msgWeekProgress = {
    'en': 'You learned {learned} words — keep it up!', 'ru': 'Вы выучили {learned} слов — так держать!', 'uk': 'Ви вивчили {learned} слів — так тримати!', 'bg': 'Научихте {learned} думи — продължавайте!', 'zh': '你已学了{learned}个单词——继续加油！',
    'es': '¡Aprendiste {learned} palabras — sigue así!', 'fr': 'Vous avez appris {learned} mots — continuez !', 'de': 'Sie haben {learned} Wörter gelernt — weiter so!', 'it': 'Hai imparato {learned} parole — continua così!', 'pt': 'Você aprendeu {learned} palavras — continue!',
    'pl': 'Nauczyłeś się {learned} słów — tak trzymaj!', 'cs': 'Naučili jste se {learned} slov — pokračujte!', 'ro': 'Ai învățat {learned} cuvinte — continuă!', 'nl': 'Je hebt {learned} woorden geleerd — ga zo door!', 'sv': 'Du har lärt dig {learned} ord — fortsätt!', 'tr': '{learned} kelime öğrendin — devam et!',
  };
  static const _msgFoundation = {
    'en': '{learned} words learned — you\'re building a great foundation!', 'ru': '{learned} слов выучено — отличная база!', 'uk': '{learned} слів вивчено — чудова основа!', 'bg': '{learned} думи научени — страхотна основа!', 'zh': '已学{learned}个单词——打下了坚实基础！',
    'es': '{learned} palabras aprendidas — ¡gran base!', 'fr': '{learned} mots appris — excellente base !', 'de': '{learned} Wörter gelernt — eine tolle Grundlage!', 'it': '{learned} parole imparate — ottima base!', 'pt': '{learned} palavras aprendidas — ótima base!',
    'pl': '{learned} słów — budujesz solidną podstawę!', 'cs': '{learned} slov — skvělý základ!', 'ro': '{learned} cuvinte învățate — o bază excelentă!', 'nl': '{learned} woorden geleerd — een geweldige basis!', 'sv': '{learned} ord inlärda — en fantastisk grund!', 'tr': '{learned} kelime öğrenildi — harika bir temel!',
  };
  static const _streakAtRisk = {
    'en': 'Your {streak}-day streak is at risk! Study today to keep it.', 'ru': 'Ваша серия из {streak} дней под угрозой! Позанимайтесь сегодня.', 'uk': 'Ваша серія з {streak} днів під загрозою! Позаймайтесь сьогодні.', 'bg': 'Поредицата от {streak} дни е застрашена! Учете днес.', 'zh': '你的{streak}天连续记录面临风险！今天学习以保持。',
    'es': '¡Tu racha de {streak} días está en riesgo! Estudia hoy.', 'fr': 'Votre série de {streak} jours est en danger ! Étudiez aujourd\'hui.', 'de': 'Ihre {streak}-Tage-Serie ist gefährdet! Lernen Sie heute.', 'it': 'La tua serie di {streak} giorni è a rischio! Studia oggi.', 'pt': 'Sua sequência de {streak} dias está em risco! Estude hoje.',
    'pl': 'Twoja seria {streak} dni jest zagrożona! Ucz się dziś.', 'cs': 'Vaše série {streak} dní je ohrožena! Učte se dnes.', 'ro': 'Seria ta de {streak} zile este în pericol! Învață azi.', 'nl': 'Je {streak}-daagse reeks loopt gevaar! Studeer vandaag.', 'sv': 'Din {streak}-dagars svit är hotad! Studera idag.', 'tr': '{streak} günlük serin risk altında! Bugün çalış.',
  };

  // --- Flashcard ---
  static const _sessionComplete = {
    'en': 'Session Complete', 'ru': 'Сессия завершена', 'uk': 'Сесію завершено', 'bg': 'Сесията приключи', 'zh': '学习完成',
    'es': 'Sesión completada', 'fr': 'Session terminée', 'de': 'Sitzung abgeschlossen', 'it': 'Sessione completata', 'pt': 'Sessão concluída',
    'pl': 'Sesja zakończona', 'cs': 'Relace dokončena', 'ro': 'Sesiune completată', 'nl': 'Sessie voltooid', 'sv': 'Session avslutad', 'tr': 'Oturum tamamlandı',
  };
  static const _allWordsStarted = {
    'en': 'All words started!', 'ru': 'Все слова начаты!', 'uk': 'Усі слова розпочаті!', 'bg': 'Всички думи започнати!', 'zh': '所有单词已开始！',
    'es': '¡Todas las palabras iniciadas!', 'fr': 'Tous les mots commencés !', 'de': 'Alle Wörter begonnen!', 'it': 'Tutte le parole iniziate!', 'pt': 'Todas as palavras iniciadas!',
    'pl': 'Wszystkie słowa rozpoczęte!', 'cs': 'Všechna slova zahájena!', 'ro': 'Toate cuvintele începute!', 'nl': 'Alle woorden gestart!', 'sv': 'Alla ord påbörjade!', 'tr': 'Tüm kelimeler başlatıldı!',
  };
  static const _noWordsDue = {
    'en': 'No words due for review!', 'ru': 'Нет слов для повторения!', 'uk': 'Немає слів для повторення!', 'bg': 'Няма думи за преговор!', 'zh': '没有需要复习的单词！',
    'es': '¡No hay palabras para repasar!', 'fr': 'Pas de mots à réviser !', 'de': 'Keine Wörter zur Wiederholung!', 'it': 'Nessuna parola da ripassare!', 'pt': 'Nenhuma palavra para revisar!',
    'pl': 'Brak słów do powtórki!', 'cs': 'Žádná slova k opakování!', 'ro': 'Niciun cuvânt de repetat!', 'nl': 'Geen woorden te herhalen!', 'sv': 'Inga ord att repetera!', 'tr': 'Tekrar edilecek kelime yok!',
  };
  static const _greatJob = {
    'en': 'Great job!', 'ru': 'Отличная работа!', 'uk': 'Чудова робота!', 'bg': 'Чудесна работа!', 'zh': '做得好！',
    'es': '¡Buen trabajo!', 'fr': 'Excellent travail !', 'de': 'Großartige Arbeit!', 'it': 'Ottimo lavoro!', 'pt': 'Ótimo trabalho!',
    'pl': 'Świetna robota!', 'cs': 'Skvělá práce!', 'ro': 'Bună treabă!', 'nl': 'Goed gedaan!', 'sv': 'Bra jobbat!', 'tr': 'Harika iş!',
  };
  static const _correct = {
    'en': 'Correct', 'ru': 'Верно', 'uk': 'Вірно', 'bg': 'Вярно', 'zh': '正确',
    'es': 'Correcto', 'fr': 'Correct', 'de': 'Richtig', 'it': 'Corretto', 'pt': 'Correto',
    'pl': 'Dobrze', 'cs': 'Správně', 'ro': 'Corect', 'nl': 'Correct', 'sv': 'Rätt', 'tr': 'Doğru',
  };
  static const _wrong = {
    'en': 'Wrong', 'ru': 'Неверно', 'uk': 'Невірно', 'bg': 'Грешно', 'zh': '错误',
    'es': 'Incorrecto', 'fr': 'Faux', 'de': 'Falsch', 'it': 'Sbagliato', 'pt': 'Errado',
    'pl': 'Źle', 'cs': 'Špatně', 'ro': 'Greșit', 'nl': 'Fout', 'sv': 'Fel', 'tr': 'Yanlış',
  };
  static const _total = {
    'en': 'Total', 'ru': 'Всего', 'uk': 'Всього', 'bg': 'Общо', 'zh': '总计',
    'es': 'Total', 'fr': 'Total', 'de': 'Gesamt', 'it': 'Totale', 'pt': 'Total',
    'pl': 'Razem', 'cs': 'Celkem', 'ro': 'Total', 'nl': 'Totaal', 'sv': 'Totalt', 'tr': 'Toplam',
  };
  static const _wordsMastered = {
    'en': '{count} / 100 words mastered', 'ru': '{count} / 100 слов освоено', 'uk': '{count} / 100 слів засвоєно', 'bg': '{count} / 100 думи усвоени', 'zh': '已掌握 {count} / 100 个单词',
    'es': '{count} / 100 palabras dominadas', 'fr': '{count} / 100 mots maîtrisés', 'de': '{count} / 100 Wörter gemeistert', 'it': '{count} / 100 parole padroneggiati', 'pt': '{count} / 100 palavras dominadas',
    'pl': '{count} / 100 słów opanowanych', 'cs': '{count} / 100 slov zvládnuto', 'ro': '{count} / 100 cuvinte stăpânite', 'nl': '{count} / 100 woorden beheerst', 'sv': '{count} / 100 ord behärskade', 'tr': '{count} / 100 kelime öğrenildi',
  };
  static const _backToHome = {
    'en': 'Back to Home', 'ru': 'На главную', 'uk': 'На головну', 'bg': 'Към началото', 'zh': '返回首页',
    'es': 'Volver al inicio', 'fr': "Retour à l'accueil", 'de': 'Zur Startseite', 'it': 'Torna alla home', 'pt': 'Voltar ao início',
    'pl': 'Wróć na główną', 'cs': 'Zpět na hlavní', 'ro': 'Înapoi acasă', 'nl': 'Terug naar start', 'sv': 'Tillbaka till start', 'tr': 'Ana sayfaya dön',
  };
  static const _newMode = {
    'en': 'New', 'ru': 'Новые', 'uk': 'Нові', 'bg': 'Нови', 'zh': '新词',
    'es': 'Nuevas', 'fr': 'Nouveau', 'de': 'Neu', 'it': 'Nuove', 'pt': 'Novas',
    'pl': 'Nowe', 'cs': 'Nová', 'ro': 'Noi', 'nl': 'Nieuw', 'sv': 'Nya', 'tr': 'Yeni',
  };
  static const _reviewMode = {
    'en': 'Review', 'ru': 'Повтор', 'uk': 'Повтор', 'bg': 'Преговор', 'zh': '复习',
    'es': 'Repaso', 'fr': 'Révision', 'de': 'Wiederholung', 'it': 'Ripasso', 'pt': 'Revisão',
    'pl': 'Powtórka', 'cs': 'Opakování', 'ro': 'Repetare', 'nl': 'Herhaling', 'sv': 'Repetition', 'tr': 'Tekrar',
  };
  static const _level = {
    'en': 'Level: {n}/4', 'ru': 'Уровень: {n}/4', 'uk': 'Рівень: {n}/4', 'bg': 'Ниво: {n}/4', 'zh': '等级：{n}/4',
    'es': 'Nivel: {n}/4', 'fr': 'Niveau : {n}/4', 'de': 'Level: {n}/4', 'it': 'Livello: {n}/4', 'pt': 'Nível: {n}/4',
    'pl': 'Poziom: {n}/4', 'cs': 'Úroveň: {n}/4', 'ro': 'Nivel: {n}/4', 'nl': 'Niveau: {n}/4', 'sv': 'Nivå: {n}/4', 'tr': 'Seviye: {n}/4',
  };
  static const _tapToSee = {
    'en': 'Tap to see translation', 'ru': 'Нажмите для перевода', 'uk': 'Натисніть для перекладу', 'bg': 'Натиснете за превод', 'zh': '点击查看翻译',
    'es': 'Toca para ver traducción', 'fr': 'Toucher pour voir la traduction', 'de': 'Tippen für Übersetzung', 'it': 'Tocca per traduzione', 'pt': 'Toque para ver tradução',
    'pl': 'Kliknij, aby zobaczyć tłumaczenie', 'cs': 'Klepněte pro překlad', 'ro': 'Atinge pentru traducere', 'nl': 'Tik voor vertaling', 'sv': 'Tryck för översättning', 'tr': 'Çeviri için dokun',
  };
  static const _tapToFlip = {
    'en': 'Tap to flip back', 'ru': 'Нажмите, чтобы вернуть', 'uk': 'Натисніть, щоб повернути', 'bg': 'Натиснете за обратно', 'zh': '点击翻回',
    'es': 'Toca para voltear', 'fr': 'Toucher pour retourner', 'de': 'Tippen zum Umdrehen', 'it': 'Tocca per girare', 'pt': 'Toque para virar',
    'pl': 'Kliknij, aby odwrócić', 'cs': 'Klepněte pro otočení', 'ro': 'Atinge pentru a întoarce', 'nl': 'Tik om te draaien', 'sv': 'Tryck för att vända', 'tr': 'Çevirmek için dokun',
  };
  static const _dontKnow = {
    'en': "Don't know", 'ru': 'Не знаю', 'uk': 'Не знаю', 'bg': 'Не знам', 'zh': '不知道',
    'es': 'No sé', 'fr': 'Je ne sais pas', 'de': 'Weiß nicht', 'it': 'Non so', 'pt': 'Não sei',
    'pl': 'Nie wiem', 'cs': 'Nevím', 'ro': 'Nu știu', 'nl': 'Weet niet', 'sv': 'Vet inte', 'tr': 'Bilmiyorum',
  };
  static const _knowIt = {
    'en': 'Know it!', 'ru': 'Знаю!', 'uk': 'Знаю!', 'bg': 'Знам!', 'zh': '知道！',
    'es': '¡Lo sé!', 'fr': 'Je sais !', 'de': 'Weiß ich!', 'it': 'Lo so!', 'pt': 'Eu sei!',
    'pl': 'Wiem!', 'cs': 'Vím!', 'ro': 'Știu!', 'nl': 'Weet ik!', 'sv': 'Kan det!', 'tr': 'Biliyorum!',
  };
  static const _wordMasteredMsg = {
    'en': '✅ "{word}" mastered!', 'ru': '✅ «{word}» освоено!', 'uk': '✅ «{word}» засвоєно!', 'bg': '✅ «{word}» усвоено!', 'zh': '✅ "{word}" 已掌握！',
    'es': '✅ "{word}" dominada!', 'fr': '✅ «{word}» maîtrisé !', 'de': '✅ „{word}" gemeistert!', 'it': '✅ "{word}" padroneggiata!', 'pt': '✅ "{word}" dominada!',
    'pl': '✅ „{word}" opanowane!', 'cs': '✅ „{word}" zvládnuto!', 'ro': '✅ „{word}" stăpânit!', 'nl': '✅ "{word}" beheerst!', 'sv': '✅ "{word}" behärskat!', 'tr': '✅ "{word}" öğrenildi!',
  };
  static const _wordLevelMsg = {
    'en': '👍 "{word}" — level {box}/4', 'ru': '👍 «{word}» — уровень {box}/4', 'uk': '👍 «{word}» — рівень {box}/4', 'bg': '👍 «{word}» — ниво {box}/4', 'zh': '👍 "{word}" — 等级 {box}/4',
    'es': '👍 "{word}" — nivel {box}/4', 'fr': '👍 «{word}» — niveau {box}/4', 'de': '👍 „{word}" — Level {box}/4', 'it': '👍 "{word}" — livello {box}/4', 'pt': '👍 "{word}" — nível {box}/4',
    'pl': '👍 „{word}" — poziom {box}/4', 'cs': '👍 „{word}" — úroveň {box}/4', 'ro': '👍 „{word}" — nivel {box}/4', 'nl': '👍 "{word}" — niveau {box}/4', 'sv': '👍 "{word}" — nivå {box}/4', 'tr': '👍 "{word}" — seviye {box}/4',
  };

  // --- Language Selection ---
  static const _chooseLanguage = {
    'en': 'Choose your native language', 'ru': 'Выберите ваш родной язык', 'uk': 'Оберіть вашу рідну мову', 'bg': 'Изберете родния си език', 'zh': '选择你的母语',
    'es': 'Elige tu idioma nativo', 'fr': 'Choisissez votre langue maternelle', 'de': 'Wählen Sie Ihre Muttersprache', 'it': 'Scegli la tua lingua madre', 'pt': 'Escolha seu idioma nativo',
    'pl': 'Wybierz swój język ojczysty', 'cs': 'Vyberte svůj mateřský jazyk', 'ro': 'Alege limba ta maternă', 'nl': 'Kies uw moedertaal', 'sv': 'Välj ditt modersmål', 'tr': 'Ana dilinizi seçin',
  };

  // --- Onboarding ---
  static const _onb1Title = {
    'en': 'Learn 100 Essential Words', 'ru': 'Выучите 100 базовых слов', 'uk': 'Вивчіть 100 базових слів', 'bg': 'Научете 100 основни думи', 'zh': '学习100个基础单词',
    'es': 'Aprende 100 palabras esenciales', 'fr': 'Apprenez 100 mots essentiels', 'de': 'Lernen Sie 100 wichtige Wörter', 'it': 'Impara 100 parole essenziali', 'pt': 'Aprenda 100 palavras essenciais',
    'pl': 'Naucz się 100 podstawowych słów', 'cs': 'Naučte se 100 základních slov', 'ro': 'Învață 100 de cuvinte esențiale', 'nl': 'Leer 100 essentiële woorden', 'sv': 'Lär dig 100 viktiga ord', 'tr': '100 temel kelime öğren',
  };
  static const _onb1Sub = {
    'en': 'Master the most important English words with flashcards and spaced repetition.', 'ru': 'Освойте самые важные английские слова с карточками и интервальным повторением.', 'uk': 'Опануйте найважливіші англійські слова з картками та інтервальним повторенням.', 'bg': 'Научете най-важните английски думи с карти и интервално повторение.', 'zh': '通过闪卡和间隔重复掌握最重要的英语单词。',
    'es': 'Domina las palabras más importantes con tarjetas y repetición espaciada.', 'fr': 'Maîtrisez les mots anglais les plus importants avec des flashcards et la répétition espacée.', 'de': 'Meistern Sie die wichtigsten englischen Wörter mit Lernkarten und verteiltem Lernen.', 'it': 'Padroneggia le parole inglesi più importanti con flashcard e ripetizione spaziata.', 'pt': 'Domine as palavras mais importantes com flashcards e repetição espaçada.',
    'pl': 'Opanuj najważniejsze angielskie słowa z fiszkami i powtórkami.', 'cs': 'Zvládněte nejdůležitější anglická slova s kartičkami a rozloženým opakováním.', 'ro': 'Stăpânește cele mai importante cuvinte englezești cu carduri și repetiție spațiată.', 'nl': 'Leer de belangrijkste Engelse woorden met flashcards en gespreide herhaling.', 'sv': 'Lär dig de viktigaste engelska orden med flashcards och utspridd repetition.', 'tr': 'Kartlar ve aralıklı tekrar ile en önemli İngilizce kelimeleri öğrenin.',
  };
  static const _onb2Title = {
    'en': 'Build Your Streak', 'ru': 'Создайте серию', 'uk': 'Створіть серію', 'bg': 'Изградете поредица', 'zh': '建立连续学习记录',
    'es': 'Construye tu racha', 'fr': 'Construisez votre série', 'de': 'Bauen Sie Ihre Serie auf', 'it': 'Costruisci la tua serie', 'pt': 'Construa sua sequência',
    'pl': 'Buduj swoją serię', 'cs': 'Vybudujte si sérii', 'ro': 'Construiește-ți seria', 'nl': 'Bouw je reeks op', 'sv': 'Bygg din svit', 'tr': 'Serini oluştur',
  };
  static const _onb2Sub = {
    'en': 'Practice daily to build your streak. Earn achievements and track your progress.', 'ru': 'Занимайтесь каждый день. Получайте достижения и отслеживайте прогресс.', 'uk': 'Займайтесь щодня. Отримуйте досягнення та відстежуйте прогрес.', 'bg': 'Упражнявайте се ежедневно. Печелете постижения и следете прогреса.', 'zh': '每日练习建立连续记录。获取成就并跟踪进度。',
    'es': 'Practica a diario. Gana logros y sigue tu progreso.', 'fr': 'Pratiquez chaque jour. Gagnez des récompenses et suivez vos progrès.', 'de': 'Üben Sie täglich. Verdienen Sie Auszeichnungen und verfolgen Sie Ihren Fortschritt.', 'it': 'Esercitati ogni giorno. Guadagna risultati e monitora i tuoi progressi.', 'pt': 'Pratique diariamente. Ganhe conquistas e acompanhe seu progresso.',
    'pl': 'Ćwicz codziennie. Zdobywaj osiągnięcia i śledź postępy.', 'cs': 'Cvičte denně. Získávejte úspěchy a sledujte pokrok.', 'ro': 'Exersează zilnic. Câștigă realizări și urmărește-ți progresul.', 'nl': 'Oefen dagelijks. Verdien prestaties en volg je voortgang.', 'sv': 'Öva dagligen. Tjäna prestationer och följ dina framsteg.', 'tr': 'Her gün pratik yap. Başarılar kazan ve ilerlemeni takip et.',
  };
  static const _onb3Title = {
    'en': 'Word of the Day', 'ru': 'Слово дня', 'uk': 'Слово дня', 'bg': 'Дума на деня', 'zh': '每日一词',
    'es': 'Palabra del día', 'fr': 'Mot du jour', 'de': 'Wort des Tages', 'it': 'Parola del giorno', 'pt': 'Palavra do dia',
    'pl': 'Słowo dnia', 'cs': 'Slovo dne', 'ro': 'Cuvântul zilei', 'nl': 'Woord van de dag', 'sv': 'Dagens ord', 'tr': 'Günün kelimesi',
  };
  static const _onb3Sub = {
    'en': 'Discover a new word every day. Quick sessions that fit into any schedule.', 'ru': 'Открывайте новое слово каждый день. Быстрые сессии для любого расписания.', 'uk': 'Відкривайте нове слово щодня. Швидкі сесії для будь-якого розкладу.', 'bg': 'Откривайте нова дума всеки ден. Бързи сесии за всеки график.', 'zh': '每天发现一个新单词。适合任何时间表的快速学习。',
    'es': 'Descubre una palabra nueva cada día. Sesiones rápidas para cualquier horario.', 'fr': 'Découvrez un nouveau mot chaque jour. Des sessions rapides pour tout emploi du temps.', 'de': 'Entdecken Sie jeden Tag ein neues Wort. Kurze Sitzungen für jeden Zeitplan.', 'it': 'Scopri una nuova parola ogni giorno. Sessioni rapide per qualsiasi programma.', 'pt': 'Descubra uma nova palavra todos os dias. Sessões rápidas para qualquer agenda.',
    'pl': 'Odkrywaj nowe słowo każdego dnia. Szybkie sesje na każdy harmonogram.', 'cs': 'Objevte nové slovo každý den. Rychlé relace pro jakýkoli rozvrh.', 'ro': 'Descoperă un cuvânt nou în fiecare zi. Sesiuni rapide pentru orice program.', 'nl': 'Ontdek elke dag een nieuw woord. Korte sessies voor elk schema.', 'sv': 'Upptäck ett nytt ord varje dag. Snabba sessioner som passar alla scheman.', 'tr': 'Her gün yeni bir kelime keşfet. Her programa uyan hızlı oturumlar.',
  };
  static const _getStarted = {
    'en': 'Get Started', 'ru': 'Начать', 'uk': 'Почати', 'bg': 'Започни', 'zh': '开始',
    'es': 'Comenzar', 'fr': 'Commencer', 'de': 'Loslegen', 'it': 'Inizia', 'pt': 'Começar',
    'pl': 'Zacznij', 'cs': 'Začít', 'ro': 'Începe', 'nl': 'Beginnen', 'sv': 'Kom igång', 'tr': 'Başla',
  };
}

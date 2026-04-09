import '../models/word.dart';

class SupportedLanguage {
  final String code;
  final String name;
  final String nativeName;
  final String flag;

  const SupportedLanguage({
    required this.code,
    required this.name,
    required this.nativeName,
    required this.flag,
  });
}

const supportedLanguages = [
  SupportedLanguage(code: 'ru', name: 'Russian', nativeName: 'Русский', flag: '🇷🇺'),
  SupportedLanguage(code: 'uk', name: 'Ukrainian', nativeName: 'Українська', flag: '🇺🇦'),
  SupportedLanguage(code: 'bg', name: 'Bulgarian', nativeName: 'Български', flag: '🇧🇬'),
  SupportedLanguage(code: 'zh', name: 'Chinese', nativeName: '中文', flag: '🇨🇳'),
  SupportedLanguage(code: 'es', name: 'Spanish', nativeName: 'Español', flag: '🇪🇸'),
  SupportedLanguage(code: 'fr', name: 'French', nativeName: 'Français', flag: '🇫🇷'),
  SupportedLanguage(code: 'de', name: 'German', nativeName: 'Deutsch', flag: '🇩🇪'),
  SupportedLanguage(code: 'it', name: 'Italian', nativeName: 'Italiano', flag: '🇮🇹'),
  SupportedLanguage(code: 'pt', name: 'Portuguese', nativeName: 'Português', flag: '🇵🇹'),
  SupportedLanguage(code: 'pl', name: 'Polish', nativeName: 'Polski', flag: '🇵🇱'),
  SupportedLanguage(code: 'cs', name: 'Czech', nativeName: 'Čeština', flag: '🇨🇿'),
  SupportedLanguage(code: 'ro', name: 'Romanian', nativeName: 'Română', flag: '🇷🇴'),
  SupportedLanguage(code: 'nl', name: 'Dutch', nativeName: 'Nederlands', flag: '🇳🇱'),
  SupportedLanguage(code: 'sv', name: 'Swedish', nativeName: 'Svenska', flag: '🇸🇪'),
  SupportedLanguage(code: 'tr', name: 'Turkish', nativeName: 'Türkçe', flag: '🇹🇷'),
];

const List<Word> wordsList = [
  // --- Pronouns & Basics ---
  Word(id: 1, english: 'I', transcription: '/aɪ/', category: 'Pronouns', translations: {
    'ru': 'я', 'uk': 'я', 'bg': 'аз', 'zh': '我', 'es': 'yo', 'fr': 'je', 'de': 'ich', 'it': 'io', 'pt': 'eu', 'pl': 'ja', 'cs': 'já', 'ro': 'eu', 'nl': 'ik', 'sv': 'jag', 'tr': 'ben',
  }),
  Word(id: 2, english: 'you', transcription: '/juː/', category: 'Pronouns', translations: {
    'ru': 'ты/вы', 'uk': 'ти/ви', 'bg': 'ти/вие', 'zh': '你', 'es': 'tú/usted', 'fr': 'tu/vous', 'de': 'du/Sie', 'it': 'tu/Lei', 'pt': 'tu/você', 'pl': 'ty/wy', 'cs': 'ty/vy', 'ro': 'tu/dumneavoastră', 'nl': 'jij/u', 'sv': 'du/ni', 'tr': 'sen/siz',
  }),
  Word(id: 3, english: 'he', transcription: '/hiː/', category: 'Pronouns', translations: {
    'ru': 'он', 'uk': 'він', 'bg': 'той', 'zh': '他', 'es': 'él', 'fr': 'il', 'de': 'er', 'it': 'lui', 'pt': 'ele', 'pl': 'on', 'cs': 'on', 'ro': 'el', 'nl': 'hij', 'sv': 'han', 'tr': 'o',
  }),
  Word(id: 4, english: 'she', transcription: '/ʃiː/', category: 'Pronouns', translations: {
    'ru': 'она', 'uk': 'вона', 'bg': 'тя', 'zh': '她', 'es': 'ella', 'fr': 'elle', 'de': 'sie', 'it': 'lei', 'pt': 'ela', 'pl': 'ona', 'cs': 'ona', 'ro': 'ea', 'nl': 'zij', 'sv': 'hon', 'tr': 'o',
  }),
  Word(id: 5, english: 'we', transcription: '/wiː/', category: 'Pronouns', translations: {
    'ru': 'мы', 'uk': 'ми', 'bg': 'ние', 'zh': '我们', 'es': 'nosotros', 'fr': 'nous', 'de': 'wir', 'it': 'noi', 'pt': 'nós', 'pl': 'my', 'cs': 'my', 'ro': 'noi', 'nl': 'wij', 'sv': 'vi', 'tr': 'biz',
  }),
  Word(id: 6, english: 'they', transcription: '/ðeɪ/', category: 'Pronouns', translations: {
    'ru': 'они', 'uk': 'вони', 'bg': 'те', 'zh': '他们', 'es': 'ellos', 'fr': 'ils/elles', 'de': 'sie', 'it': 'loro', 'pt': 'eles', 'pl': 'oni/one', 'cs': 'oni/ony', 'ro': 'ei/ele', 'nl': 'zij', 'sv': 'de', 'tr': 'onlar',
  }),
  Word(id: 7, english: 'this', transcription: '/ðɪs/', category: 'Pronouns', translations: {
    'ru': 'это/этот', 'uk': 'це/цей', 'bg': 'това/този', 'zh': '这', 'es': 'esto/este', 'fr': 'ceci/ce', 'de': 'dies/dieser', 'it': 'questo', 'pt': 'isto/este', 'pl': 'to/ten', 'cs': 'toto/tento', 'ro': 'acesta', 'nl': 'dit/deze', 'sv': 'detta/den här', 'tr': 'bu',
  }),
  Word(id: 8, english: 'that', transcription: '/ðæt/', category: 'Pronouns', translations: {
    'ru': 'тот/то', 'uk': 'той/те', 'bg': 'онова/онзи', 'zh': '那', 'es': 'eso/aquel', 'fr': 'cela/ce', 'de': 'das/jener', 'it': 'quello', 'pt': 'isso/aquele', 'pl': 'tamto/tamten', 'cs': 'tamto/tamten', 'ro': 'acela', 'nl': 'dat/die', 'sv': 'det/den där', 'tr': 'şu/o',
  }),

  // --- Verbs ---
  Word(id: 9, english: 'be', transcription: '/biː/', category: 'Verbs', translations: {
    'ru': 'быть', 'uk': 'бути', 'bg': 'съм', 'zh': '是', 'es': 'ser/estar', 'fr': 'être', 'de': 'sein', 'it': 'essere', 'pt': 'ser/estar', 'pl': 'być', 'cs': 'být', 'ro': 'a fi', 'nl': 'zijn', 'sv': 'vara', 'tr': 'olmak',
  }),
  Word(id: 10, english: 'have', transcription: '/hæv/', category: 'Verbs', translations: {
    'ru': 'иметь', 'uk': 'мати', 'bg': 'имам', 'zh': '有', 'es': 'tener', 'fr': 'avoir', 'de': 'haben', 'it': 'avere', 'pt': 'ter', 'pl': 'mieć', 'cs': 'mít', 'ro': 'a avea', 'nl': 'hebben', 'sv': 'ha', 'tr': 'sahip olmak',
  }),
  Word(id: 11, english: 'do', transcription: '/duː/', category: 'Verbs', translations: {
    'ru': 'делать', 'uk': 'робити', 'bg': 'правя', 'zh': '做', 'es': 'hacer', 'fr': 'faire', 'de': 'tun/machen', 'it': 'fare', 'pt': 'fazer', 'pl': 'robić', 'cs': 'dělat', 'ro': 'a face', 'nl': 'doen', 'sv': 'göra', 'tr': 'yapmak',
  }),
  Word(id: 12, english: 'say', transcription: '/seɪ/', category: 'Verbs', translations: {
    'ru': 'говорить', 'uk': 'говорити', 'bg': 'казвам', 'zh': '说', 'es': 'decir', 'fr': 'dire', 'de': 'sagen', 'it': 'dire', 'pt': 'dizer', 'pl': 'mówić', 'cs': 'říct', 'ro': 'a spune', 'nl': 'zeggen', 'sv': 'säga', 'tr': 'söylemek',
  }),
  Word(id: 13, english: 'go', transcription: '/ɡoʊ/', category: 'Verbs', translations: {
    'ru': 'идти', 'uk': 'йти', 'bg': 'отивам', 'zh': '去', 'es': 'ir', 'fr': 'aller', 'de': 'gehen', 'it': 'andare', 'pt': 'ir', 'pl': 'iść', 'cs': 'jít', 'ro': 'a merge', 'nl': 'gaan', 'sv': 'gå', 'tr': 'gitmek',
  }),
  Word(id: 14, english: 'get', transcription: '/ɡɛt/', category: 'Verbs', translations: {
    'ru': 'получать', 'uk': 'отримувати', 'bg': 'получавам', 'zh': '得到', 'es': 'obtener', 'fr': 'obtenir', 'de': 'bekommen', 'it': 'ottenere', 'pt': 'obter', 'pl': 'dostać', 'cs': 'dostat', 'ro': 'a obține', 'nl': 'krijgen', 'sv': 'få', 'tr': 'almak',
  }),
  Word(id: 15, english: 'make', transcription: '/meɪk/', category: 'Verbs', translations: {
    'ru': 'делать/создавать', 'uk': 'робити/створювати', 'bg': 'правя/създавам', 'zh': '做/制造', 'es': 'hacer/fabricar', 'fr': 'faire/fabriquer', 'de': 'machen', 'it': 'fare/creare', 'pt': 'fazer/criar', 'pl': 'robić/tworzyć', 'cs': 'dělat/vytvořit', 'ro': 'a face/a crea', 'nl': 'maken', 'sv': 'göra/tillverka', 'tr': 'yapmak/üretmek',
  }),
  Word(id: 16, english: 'know', transcription: '/noʊ/', category: 'Verbs', translations: {
    'ru': 'знать', 'uk': 'знати', 'bg': 'знам', 'zh': '知道', 'es': 'saber/conocer', 'fr': 'savoir/connaître', 'de': 'wissen/kennen', 'it': 'sapere/conoscere', 'pt': 'saber/conhecer', 'pl': 'wiedzieć/znać', 'cs': 'vědět/znát', 'ro': 'a ști', 'nl': 'weten/kennen', 'sv': 'veta/känna', 'tr': 'bilmek',
  }),
  Word(id: 17, english: 'think', transcription: '/θɪŋk/', category: 'Verbs', translations: {
    'ru': 'думать', 'uk': 'думати', 'bg': 'мисля', 'zh': '想', 'es': 'pensar', 'fr': 'penser', 'de': 'denken', 'it': 'pensare', 'pt': 'pensar', 'pl': 'myśleć', 'cs': 'myslet', 'ro': 'a gândi', 'nl': 'denken', 'sv': 'tänka', 'tr': 'düşünmek',
  }),
  Word(id: 18, english: 'come', transcription: '/kʌm/', category: 'Verbs', translations: {
    'ru': 'приходить', 'uk': 'приходити', 'bg': 'идвам', 'zh': '来', 'es': 'venir', 'fr': 'venir', 'de': 'kommen', 'it': 'venire', 'pt': 'vir', 'pl': 'przychodzić', 'cs': 'přijít', 'ro': 'a veni', 'nl': 'komen', 'sv': 'komma', 'tr': 'gelmek',
  }),
  Word(id: 19, english: 'take', transcription: '/teɪk/', category: 'Verbs', translations: {
    'ru': 'брать', 'uk': 'брати', 'bg': 'вземам', 'zh': '拿', 'es': 'tomar', 'fr': 'prendre', 'de': 'nehmen', 'it': 'prendere', 'pt': 'tomar', 'pl': 'brać', 'cs': 'vzít', 'ro': 'a lua', 'nl': 'nemen', 'sv': 'ta', 'tr': 'almak',
  }),
  Word(id: 20, english: 'see', transcription: '/siː/', category: 'Verbs', translations: {
    'ru': 'видеть', 'uk': 'бачити', 'bg': 'виждам', 'zh': '看', 'es': 'ver', 'fr': 'voir', 'de': 'sehen', 'it': 'vedere', 'pt': 'ver', 'pl': 'widzieć', 'cs': 'vidět', 'ro': 'a vedea', 'nl': 'zien', 'sv': 'se', 'tr': 'görmek',
  }),
  Word(id: 21, english: 'want', transcription: '/wɑːnt/', category: 'Verbs', translations: {
    'ru': 'хотеть', 'uk': 'хотіти', 'bg': 'искам', 'zh': '想要', 'es': 'querer', 'fr': 'vouloir', 'de': 'wollen', 'it': 'volere', 'pt': 'querer', 'pl': 'chcieć', 'cs': 'chtít', 'ro': 'a vrea', 'nl': 'willen', 'sv': 'vilja', 'tr': 'istemek',
  }),
  Word(id: 22, english: 'give', transcription: '/ɡɪv/', category: 'Verbs', translations: {
    'ru': 'давать', 'uk': 'давати', 'bg': 'давам', 'zh': '给', 'es': 'dar', 'fr': 'donner', 'de': 'geben', 'it': 'dare', 'pt': 'dar', 'pl': 'dawać', 'cs': 'dát', 'ro': 'a da', 'nl': 'geven', 'sv': 'ge', 'tr': 'vermek',
  }),
  Word(id: 23, english: 'use', transcription: '/juːz/', category: 'Verbs', translations: {
    'ru': 'использовать', 'uk': 'використовувати', 'bg': 'използвам', 'zh': '使用', 'es': 'usar', 'fr': 'utiliser', 'de': 'benutzen', 'it': 'usare', 'pt': 'usar', 'pl': 'używać', 'cs': 'použít', 'ro': 'a folosi', 'nl': 'gebruiken', 'sv': 'använda', 'tr': 'kullanmak',
  }),
  Word(id: 24, english: 'find', transcription: '/faɪnd/', category: 'Verbs', translations: {
    'ru': 'находить', 'uk': 'знаходити', 'bg': 'намирам', 'zh': '找到', 'es': 'encontrar', 'fr': 'trouver', 'de': 'finden', 'it': 'trovare', 'pt': 'encontrar', 'pl': 'znajdować', 'cs': 'najít', 'ro': 'a găsi', 'nl': 'vinden', 'sv': 'hitta', 'tr': 'bulmak',
  }),
  Word(id: 25, english: 'tell', transcription: '/tɛl/', category: 'Verbs', translations: {
    'ru': 'рассказывать', 'uk': 'розповідати', 'bg': 'казвам', 'zh': '告诉', 'es': 'decir/contar', 'fr': 'dire/raconter', 'de': 'erzählen', 'it': 'raccontare', 'pt': 'contar', 'pl': 'mówić/opowiadać', 'cs': 'říct/vyprávět', 'ro': 'a spune', 'nl': 'vertellen', 'sv': 'berätta', 'tr': 'söylemek/anlatmak',
  }),
  Word(id: 26, english: 'work', transcription: '/wɜːrk/', category: 'Verbs', translations: {
    'ru': 'работать', 'uk': 'працювати', 'bg': 'работя', 'zh': '工作', 'es': 'trabajar', 'fr': 'travailler', 'de': 'arbeiten', 'it': 'lavorare', 'pt': 'trabalhar', 'pl': 'pracować', 'cs': 'pracovat', 'ro': 'a munci', 'nl': 'werken', 'sv': 'arbeta', 'tr': 'çalışmak',
  }),
  Word(id: 27, english: 'call', transcription: '/kɔːl/', category: 'Verbs', translations: {
    'ru': 'звонить/называть', 'uk': 'дзвонити/називати', 'bg': 'обаждам се/наричам', 'zh': '打电话/叫', 'es': 'llamar', 'fr': 'appeler', 'de': 'anrufen/nennen', 'it': 'chiamare', 'pt': 'ligar/chamar', 'pl': 'dzwonić/nazywać', 'cs': 'volat/nazývat', 'ro': 'a suna/a numi', 'nl': 'bellen/noemen', 'sv': 'ringa/kalla', 'tr': 'aramak',
  }),
  Word(id: 28, english: 'try', transcription: '/traɪ/', category: 'Verbs', translations: {
    'ru': 'пытаться', 'uk': 'намагатися', 'bg': 'опитвам', 'zh': '尝试', 'es': 'intentar', 'fr': 'essayer', 'de': 'versuchen', 'it': 'provare', 'pt': 'tentar', 'pl': 'próbować', 'cs': 'zkusit', 'ro': 'a încerca', 'nl': 'proberen', 'sv': 'försöka', 'tr': 'denemek',
  }),
  Word(id: 29, english: 'ask', transcription: '/æsk/', category: 'Verbs', translations: {
    'ru': 'спрашивать', 'uk': 'запитувати', 'bg': 'питам', 'zh': '问', 'es': 'preguntar', 'fr': 'demander', 'de': 'fragen', 'it': 'chiedere', 'pt': 'perguntar', 'pl': 'pytać', 'cs': 'ptát se', 'ro': 'a întreba', 'nl': 'vragen', 'sv': 'fråga', 'tr': 'sormak',
  }),
  Word(id: 30, english: 'need', transcription: '/niːd/', category: 'Verbs', translations: {
    'ru': 'нуждаться', 'uk': 'потребувати', 'bg': 'нуждая се', 'zh': '需要', 'es': 'necesitar', 'fr': 'avoir besoin', 'de': 'brauchen', 'it': 'avere bisogno', 'pt': 'precisar', 'pl': 'potrzebować', 'cs': 'potřebovat', 'ro': 'a avea nevoie', 'nl': 'nodig hebben', 'sv': 'behöva', 'tr': 'ihtiyacı olmak',
  }),
  Word(id: 31, english: 'feel', transcription: '/fiːl/', category: 'Verbs', translations: {
    'ru': 'чувствовать', 'uk': 'відчувати', 'bg': 'чувствам', 'zh': '感觉', 'es': 'sentir', 'fr': 'sentir', 'de': 'fühlen', 'it': 'sentire', 'pt': 'sentir', 'pl': 'czuć', 'cs': 'cítit', 'ro': 'a simți', 'nl': 'voelen', 'sv': 'känna', 'tr': 'hissetmek',
  }),
  Word(id: 32, english: 'become', transcription: '/bɪˈkʌm/', category: 'Verbs', translations: {
    'ru': 'становиться', 'uk': 'ставати', 'bg': 'ставам', 'zh': '成为', 'es': 'convertirse', 'fr': 'devenir', 'de': 'werden', 'it': 'diventare', 'pt': 'tornar-se', 'pl': 'stać się', 'cs': 'stát se', 'ro': 'a deveni', 'nl': 'worden', 'sv': 'bli', 'tr': 'olmak',
  }),
  Word(id: 33, english: 'leave', transcription: '/liːv/', category: 'Verbs', translations: {
    'ru': 'уходить/оставлять', 'uk': 'залишати/йти', 'bg': 'напускам/оставям', 'zh': '离开', 'es': 'salir/dejar', 'fr': 'partir/laisser', 'de': 'verlassen', 'it': 'lasciare/partire', 'pt': 'sair/deixar', 'pl': 'wychodzić/zostawiać', 'cs': 'odejít/nechat', 'ro': 'a pleca/a lăsa', 'nl': 'vertrekken/verlaten', 'sv': 'lämna', 'tr': 'ayrılmak/bırakmak',
  }),
  Word(id: 34, english: 'put', transcription: '/pʊt/', category: 'Verbs', translations: {
    'ru': 'класть', 'uk': 'класти', 'bg': 'слагам', 'zh': '放', 'es': 'poner', 'fr': 'mettre', 'de': 'setzen/legen', 'it': 'mettere', 'pt': 'colocar', 'pl': 'kłaść', 'cs': 'dát/položit', 'ro': 'a pune', 'nl': 'zetten/leggen', 'sv': 'sätta/lägga', 'tr': 'koymak',
  }),
  Word(id: 35, english: 'mean', transcription: '/miːn/', category: 'Verbs', translations: {
    'ru': 'значить', 'uk': 'означати', 'bg': 'означавам', 'zh': '意味着', 'es': 'significar', 'fr': 'signifier', 'de': 'bedeuten', 'it': 'significare', 'pt': 'significar', 'pl': 'znaczyć', 'cs': 'znamenat', 'ro': 'a însemna', 'nl': 'betekenen', 'sv': 'betyda', 'tr': 'anlamına gelmek',
  }),
  Word(id: 36, english: 'keep', transcription: '/kiːp/', category: 'Verbs', translations: {
    'ru': 'держать/хранить', 'uk': 'тримати/зберігати', 'bg': 'държа/пазя', 'zh': '保持', 'es': 'mantener/guardar', 'fr': 'garder', 'de': 'behalten', 'it': 'tenere/mantenere', 'pt': 'manter/guardar', 'pl': 'trzymać', 'cs': 'držet/udržet', 'ro': 'a păstra', 'nl': 'houden', 'sv': 'hålla/behålla', 'tr': 'tutmak/saklamak',
  }),
  Word(id: 37, english: 'help', transcription: '/hɛlp/', category: 'Verbs', translations: {
    'ru': 'помогать', 'uk': 'допомагати', 'bg': 'помагам', 'zh': '帮助', 'es': 'ayudar', 'fr': 'aider', 'de': 'helfen', 'it': 'aiutare', 'pt': 'ajudar', 'pl': 'pomagać', 'cs': 'pomáhat', 'ro': 'a ajuta', 'nl': 'helpen', 'sv': 'hjälpa', 'tr': 'yardım etmek',
  }),
  Word(id: 38, english: 'eat', transcription: '/iːt/', category: 'Verbs', translations: {
    'ru': 'есть', 'uk': 'їсти', 'bg': 'ям', 'zh': '吃', 'es': 'comer', 'fr': 'manger', 'de': 'essen', 'it': 'mangiare', 'pt': 'comer', 'pl': 'jeść', 'cs': 'jíst', 'ro': 'a mânca', 'nl': 'eten', 'sv': 'äta', 'tr': 'yemek',
  }),
  Word(id: 39, english: 'drink', transcription: '/drɪŋk/', category: 'Verbs', translations: {
    'ru': 'пить', 'uk': 'пити', 'bg': 'пия', 'zh': '喝', 'es': 'beber', 'fr': 'boire', 'de': 'trinken', 'it': 'bere', 'pt': 'beber', 'pl': 'pić', 'cs': 'pít', 'ro': 'a bea', 'nl': 'drinken', 'sv': 'dricka', 'tr': 'içmek',
  }),
  Word(id: 40, english: 'sleep', transcription: '/sliːp/', category: 'Verbs', translations: {
    'ru': 'спать', 'uk': 'спати', 'bg': 'спя', 'zh': '睡觉', 'es': 'dormir', 'fr': 'dormir', 'de': 'schlafen', 'it': 'dormire', 'pt': 'dormir', 'pl': 'spać', 'cs': 'spát', 'ro': 'a dormi', 'nl': 'slapen', 'sv': 'sova', 'tr': 'uyumak',
  }),
  Word(id: 41, english: 'read', transcription: '/riːd/', category: 'Verbs', translations: {
    'ru': 'читать', 'uk': 'читати', 'bg': 'чета', 'zh': '读', 'es': 'leer', 'fr': 'lire', 'de': 'lesen', 'it': 'leggere', 'pt': 'ler', 'pl': 'czytać', 'cs': 'číst', 'ro': 'a citi', 'nl': 'lezen', 'sv': 'läsa', 'tr': 'okumak',
  }),
  Word(id: 42, english: 'write', transcription: '/raɪt/', category: 'Verbs', translations: {
    'ru': 'писать', 'uk': 'писати', 'bg': 'пиша', 'zh': '写', 'es': 'escribir', 'fr': 'écrire', 'de': 'schreiben', 'it': 'scrivere', 'pt': 'escrever', 'pl': 'pisać', 'cs': 'psát', 'ro': 'a scrie', 'nl': 'schrijven', 'sv': 'skriva', 'tr': 'yazmak',
  }),
  Word(id: 43, english: 'speak', transcription: '/spiːk/', category: 'Verbs', translations: {
    'ru': 'разговаривать', 'uk': 'розмовляти', 'bg': 'говоря', 'zh': '说话', 'es': 'hablar', 'fr': 'parler', 'de': 'sprechen', 'it': 'parlare', 'pt': 'falar', 'pl': 'mówić', 'cs': 'mluvit', 'ro': 'a vorbi', 'nl': 'spreken', 'sv': 'tala', 'tr': 'konuşmak',
  }),
  Word(id: 44, english: 'listen', transcription: '/ˈlɪsən/', category: 'Verbs', translations: {
    'ru': 'слушать', 'uk': 'слухати', 'bg': 'слушам', 'zh': '听', 'es': 'escuchar', 'fr': 'écouter', 'de': 'zuhören', 'it': 'ascoltare', 'pt': 'ouvir', 'pl': 'słuchać', 'cs': 'poslouchat', 'ro': 'a asculta', 'nl': 'luisteren', 'sv': 'lyssna', 'tr': 'dinlemek',
  }),
  Word(id: 45, english: 'learn', transcription: '/lɜːrn/', category: 'Verbs', translations: {
    'ru': 'учить(ся)', 'uk': 'вчити(ся)', 'bg': 'уча', 'zh': '学习', 'es': 'aprender', 'fr': 'apprendre', 'de': 'lernen', 'it': 'imparare', 'pt': 'aprender', 'pl': 'uczyć się', 'cs': 'učit se', 'ro': 'a învăța', 'nl': 'leren', 'sv': 'lära sig', 'tr': 'öğrenmek',
  }),
  Word(id: 46, english: 'open', transcription: '/ˈoʊpən/', category: 'Verbs', translations: {
    'ru': 'открывать', 'uk': 'відкривати', 'bg': 'отварям', 'zh': '打开', 'es': 'abrir', 'fr': 'ouvrir', 'de': 'öffnen', 'it': 'aprire', 'pt': 'abrir', 'pl': 'otwierać', 'cs': 'otevřít', 'ro': 'a deschide', 'nl': 'openen', 'sv': 'öppna', 'tr': 'açmak',
  }),
  Word(id: 47, english: 'close', transcription: '/kloʊz/', category: 'Verbs', translations: {
    'ru': 'закрывать', 'uk': 'закривати', 'bg': 'затварям', 'zh': '关闭', 'es': 'cerrar', 'fr': 'fermer', 'de': 'schließen', 'it': 'chiudere', 'pt': 'fechar', 'pl': 'zamykać', 'cs': 'zavřít', 'ro': 'a închide', 'nl': 'sluiten', 'sv': 'stänga', 'tr': 'kapamak',
  }),
  Word(id: 48, english: 'buy', transcription: '/baɪ/', category: 'Verbs', translations: {
    'ru': 'покупать', 'uk': 'купувати', 'bg': 'купувам', 'zh': '买', 'es': 'comprar', 'fr': 'acheter', 'de': 'kaufen', 'it': 'comprare', 'pt': 'comprar', 'pl': 'kupować', 'cs': 'koupit', 'ro': 'a cumpăra', 'nl': 'kopen', 'sv': 'köpa', 'tr': 'satın almak',
  }),
  Word(id: 49, english: 'love', transcription: '/lʌv/', category: 'Verbs', translations: {
    'ru': 'любить', 'uk': 'любити', 'bg': 'обичам', 'zh': '爱', 'es': 'amar', 'fr': 'aimer', 'de': 'lieben', 'it': 'amare', 'pt': 'amar', 'pl': 'kochać', 'cs': 'milovat', 'ro': 'a iubi', 'nl': 'houden van', 'sv': 'älska', 'tr': 'sevmek',
  }),
  Word(id: 50, english: 'like', transcription: '/laɪk/', category: 'Verbs', translations: {
    'ru': 'нравиться', 'uk': 'подобатися', 'bg': 'харесвам', 'zh': '喜欢', 'es': 'gustar', 'fr': 'aimer', 'de': 'mögen', 'it': 'piacere', 'pt': 'gostar', 'pl': 'lubić', 'cs': 'líbit se', 'ro': 'a plăcea', 'nl': 'leuk vinden', 'sv': 'gilla/tycka om', 'tr': 'beğenmek',
  }),

  // --- Nouns ---
  Word(id: 51, english: 'time', transcription: '/taɪm/', category: 'Nouns', translations: {
    'ru': 'время', 'uk': 'час', 'bg': 'време', 'zh': '时间', 'es': 'tiempo', 'fr': 'temps', 'de': 'Zeit', 'it': 'tempo', 'pt': 'tempo', 'pl': 'czas', 'cs': 'čas', 'ro': 'timp', 'nl': 'tijd', 'sv': 'tid', 'tr': 'zaman',
  }),
  Word(id: 52, english: 'person', transcription: '/ˈpɜːrsən/', category: 'Nouns', translations: {
    'ru': 'человек', 'uk': 'людина', 'bg': 'човек', 'zh': '人', 'es': 'persona', 'fr': 'personne', 'de': 'Person', 'it': 'persona', 'pt': 'pessoa', 'pl': 'osoba', 'cs': 'osoba', 'ro': 'persoană', 'nl': 'persoon', 'sv': 'person', 'tr': 'kişi',
  }),
  Word(id: 53, english: 'year', transcription: '/jɪr/', category: 'Nouns', translations: {
    'ru': 'год', 'uk': 'рік', 'bg': 'година', 'zh': '年', 'es': 'año', 'fr': 'an/année', 'de': 'Jahr', 'it': 'anno', 'pt': 'ano', 'pl': 'rok', 'cs': 'rok', 'ro': 'an', 'nl': 'jaar', 'sv': 'år', 'tr': 'yıl',
  }),
  Word(id: 54, english: 'day', transcription: '/deɪ/', category: 'Nouns', translations: {
    'ru': 'день', 'uk': 'день', 'bg': 'ден', 'zh': '天', 'es': 'día', 'fr': 'jour', 'de': 'Tag', 'it': 'giorno', 'pt': 'dia', 'pl': 'dzień', 'cs': 'den', 'ro': 'zi', 'nl': 'dag', 'sv': 'dag', 'tr': 'gün',
  }),
  Word(id: 55, english: 'thing', transcription: '/θɪŋ/', category: 'Nouns', translations: {
    'ru': 'вещь', 'uk': 'річ', 'bg': 'нещо/вещ', 'zh': '东西', 'es': 'cosa', 'fr': 'chose', 'de': 'Ding/Sache', 'it': 'cosa', 'pt': 'coisa', 'pl': 'rzecz', 'cs': 'věc', 'ro': 'lucru', 'nl': 'ding', 'sv': 'sak', 'tr': 'şey',
  }),
  Word(id: 56, english: 'man', transcription: '/mæn/', category: 'Nouns', translations: {
    'ru': 'мужчина', 'uk': 'чоловік', 'bg': 'мъж', 'zh': '男人', 'es': 'hombre', 'fr': 'homme', 'de': 'Mann', 'it': 'uomo', 'pt': 'homem', 'pl': 'mężczyzna', 'cs': 'muž', 'ro': 'bărbat', 'nl': 'man', 'sv': 'man', 'tr': 'adam',
  }),
  Word(id: 57, english: 'woman', transcription: '/ˈwʊmən/', category: 'Nouns', translations: {
    'ru': 'женщина', 'uk': 'жінка', 'bg': 'жена', 'zh': '女人', 'es': 'mujer', 'fr': 'femme', 'de': 'Frau', 'it': 'donna', 'pt': 'mulher', 'pl': 'kobieta', 'cs': 'žena', 'ro': 'femeie', 'nl': 'vrouw', 'sv': 'kvinna', 'tr': 'kadın',
  }),
  Word(id: 58, english: 'child', transcription: '/tʃaɪld/', category: 'Nouns', translations: {
    'ru': 'ребёнок', 'uk': 'дитина', 'bg': 'дете', 'zh': '孩子', 'es': 'niño', 'fr': 'enfant', 'de': 'Kind', 'it': 'bambino', 'pt': 'criança', 'pl': 'dziecko', 'cs': 'dítě', 'ro': 'copil', 'nl': 'kind', 'sv': 'barn', 'tr': 'çocuk',
  }),
  Word(id: 59, english: 'world', transcription: '/wɜːrld/', category: 'Nouns', translations: {
    'ru': 'мир', 'uk': 'світ', 'bg': 'свят', 'zh': '世界', 'es': 'mundo', 'fr': 'monde', 'de': 'Welt', 'it': 'mondo', 'pt': 'mundo', 'pl': 'świat', 'cs': 'svět', 'ro': 'lume', 'nl': 'wereld', 'sv': 'värld', 'tr': 'dünya',
  }),
  Word(id: 60, english: 'life', transcription: '/laɪf/', category: 'Nouns', translations: {
    'ru': 'жизнь', 'uk': 'життя', 'bg': 'живот', 'zh': '生活/生命', 'es': 'vida', 'fr': 'vie', 'de': 'Leben', 'it': 'vita', 'pt': 'vida', 'pl': 'życie', 'cs': 'život', 'ro': 'viață', 'nl': 'leven', 'sv': 'liv', 'tr': 'hayat',
  }),
  Word(id: 61, english: 'hand', transcription: '/hænd/', category: 'Nouns', translations: {
    'ru': 'рука', 'uk': 'рука', 'bg': 'ръка', 'zh': '手', 'es': 'mano', 'fr': 'main', 'de': 'Hand', 'it': 'mano', 'pt': 'mão', 'pl': 'ręka', 'cs': 'ruka', 'ro': 'mână', 'nl': 'hand', 'sv': 'hand', 'tr': 'el',
  }),
  Word(id: 62, english: 'house', transcription: '/haʊs/', category: 'Nouns', translations: {
    'ru': 'дом', 'uk': 'дім', 'bg': 'къща', 'zh': '房子', 'es': 'casa', 'fr': 'maison', 'de': 'Haus', 'it': 'casa', 'pt': 'casa', 'pl': 'dom', 'cs': 'dům', 'ro': 'casă', 'nl': 'huis', 'sv': 'hus', 'tr': 'ev',
  }),
  Word(id: 63, english: 'water', transcription: '/ˈwɔːtər/', category: 'Nouns', translations: {
    'ru': 'вода', 'uk': 'вода', 'bg': 'вода', 'zh': '水', 'es': 'agua', 'fr': 'eau', 'de': 'Wasser', 'it': 'acqua', 'pt': 'água', 'pl': 'woda', 'cs': 'voda', 'ro': 'apă', 'nl': 'water', 'sv': 'vatten', 'tr': 'su',
  }),
  Word(id: 64, english: 'food', transcription: '/fuːd/', category: 'Nouns', translations: {
    'ru': 'еда', 'uk': 'їжа', 'bg': 'храна', 'zh': '食物', 'es': 'comida', 'fr': 'nourriture', 'de': 'Essen', 'it': 'cibo', 'pt': 'comida', 'pl': 'jedzenie', 'cs': 'jídlo', 'ro': 'mâncare', 'nl': 'eten', 'sv': 'mat', 'tr': 'yiyecek',
  }),
  Word(id: 65, english: 'name', transcription: '/neɪm/', category: 'Nouns', translations: {
    'ru': 'имя', 'uk': "ім'я", 'bg': 'име', 'zh': '名字', 'es': 'nombre', 'fr': 'nom', 'de': 'Name', 'it': 'nome', 'pt': 'nome', 'pl': 'imię', 'cs': 'jméno', 'ro': 'nume', 'nl': 'naam', 'sv': 'namn', 'tr': 'isim',
  }),
  Word(id: 66, english: 'friend', transcription: '/frɛnd/', category: 'Nouns', translations: {
    'ru': 'друг', 'uk': 'друг', 'bg': 'приятел', 'zh': '朋友', 'es': 'amigo', 'fr': 'ami', 'de': 'Freund', 'it': 'amico', 'pt': 'amigo', 'pl': 'przyjaciel', 'cs': 'přítel', 'ro': 'prieten', 'nl': 'vriend', 'sv': 'vän', 'tr': 'arkadaş',
  }),
  Word(id: 67, english: 'family', transcription: '/ˈfæməli/', category: 'Nouns', translations: {
    'ru': 'семья', 'uk': "сім'я", 'bg': 'семейство', 'zh': '家庭', 'es': 'familia', 'fr': 'famille', 'de': 'Familie', 'it': 'famiglia', 'pt': 'família', 'pl': 'rodzina', 'cs': 'rodina', 'ro': 'familie', 'nl': 'familie', 'sv': 'familj', 'tr': 'aile',
  }),
  Word(id: 68, english: 'money', transcription: '/ˈmʌni/', category: 'Nouns', translations: {
    'ru': 'деньги', 'uk': 'гроші', 'bg': 'пари', 'zh': '钱', 'es': 'dinero', 'fr': 'argent', 'de': 'Geld', 'it': 'soldi', 'pt': 'dinheiro', 'pl': 'pieniądze', 'cs': 'peníze', 'ro': 'bani', 'nl': 'geld', 'sv': 'pengar', 'tr': 'para',
  }),
  Word(id: 69, english: 'country', transcription: '/ˈkʌntri/', category: 'Nouns', translations: {
    'ru': 'страна', 'uk': 'країна', 'bg': 'страна', 'zh': '国家', 'es': 'país', 'fr': 'pays', 'de': 'Land', 'it': 'paese', 'pt': 'país', 'pl': 'kraj', 'cs': 'země', 'ro': 'țară', 'nl': 'land', 'sv': 'land', 'tr': 'ülke',
  }),
  Word(id: 70, english: 'city', transcription: '/ˈsɪti/', category: 'Nouns', translations: {
    'ru': 'город', 'uk': 'місто', 'bg': 'град', 'zh': '城市', 'es': 'ciudad', 'fr': 'ville', 'de': 'Stadt', 'it': 'città', 'pt': 'cidade', 'pl': 'miasto', 'cs': 'město', 'ro': 'oraș', 'nl': 'stad', 'sv': 'stad', 'tr': 'şehir',
  }),

  // --- Adjectives ---
  Word(id: 71, english: 'good', transcription: '/ɡʊd/', category: 'Adjectives', translations: {
    'ru': 'хороший', 'uk': 'гарний', 'bg': 'добър', 'zh': '好', 'es': 'bueno', 'fr': 'bon', 'de': 'gut', 'it': 'buono', 'pt': 'bom', 'pl': 'dobry', 'cs': 'dobrý', 'ro': 'bun', 'nl': 'goed', 'sv': 'bra', 'tr': 'iyi',
  }),
  Word(id: 72, english: 'bad', transcription: '/bæd/', category: 'Adjectives', translations: {
    'ru': 'плохой', 'uk': 'поганий', 'bg': 'лош', 'zh': '坏', 'es': 'malo', 'fr': 'mauvais', 'de': 'schlecht', 'it': 'cattivo', 'pt': 'mau', 'pl': 'zły', 'cs': 'špatný', 'ro': 'rău', 'nl': 'slecht', 'sv': 'dålig', 'tr': 'kötü',
  }),
  Word(id: 73, english: 'new', transcription: '/njuː/', category: 'Adjectives', translations: {
    'ru': 'новый', 'uk': 'новий', 'bg': 'нов', 'zh': '新', 'es': 'nuevo', 'fr': 'nouveau', 'de': 'neu', 'it': 'nuovo', 'pt': 'novo', 'pl': 'nowy', 'cs': 'nový', 'ro': 'nou', 'nl': 'nieuw', 'sv': 'ny', 'tr': 'yeni',
  }),
  Word(id: 74, english: 'old', transcription: '/oʊld/', category: 'Adjectives', translations: {
    'ru': 'старый', 'uk': 'старий', 'bg': 'стар', 'zh': '旧/老', 'es': 'viejo', 'fr': 'vieux', 'de': 'alt', 'it': 'vecchio', 'pt': 'velho', 'pl': 'stary', 'cs': 'starý', 'ro': 'vechi', 'nl': 'oud', 'sv': 'gammal', 'tr': 'eski/yaşlı',
  }),
  Word(id: 75, english: 'big', transcription: '/bɪɡ/', category: 'Adjectives', translations: {
    'ru': 'большой', 'uk': 'великий', 'bg': 'голям', 'zh': '大', 'es': 'grande', 'fr': 'grand', 'de': 'groß', 'it': 'grande', 'pt': 'grande', 'pl': 'duży', 'cs': 'velký', 'ro': 'mare', 'nl': 'groot', 'sv': 'stor', 'tr': 'büyük',
  }),
  Word(id: 76, english: 'small', transcription: '/smɔːl/', category: 'Adjectives', translations: {
    'ru': 'маленький', 'uk': 'маленький', 'bg': 'малък', 'zh': '小', 'es': 'pequeño', 'fr': 'petit', 'de': 'klein', 'it': 'piccolo', 'pt': 'pequeno', 'pl': 'mały', 'cs': 'malý', 'ro': 'mic', 'nl': 'klein', 'sv': 'liten', 'tr': 'küçük',
  }),
  Word(id: 77, english: 'long', transcription: '/lɔːŋ/', category: 'Adjectives', translations: {
    'ru': 'длинный', 'uk': 'довгий', 'bg': 'дълъг', 'zh': '长', 'es': 'largo', 'fr': 'long', 'de': 'lang', 'it': 'lungo', 'pt': 'longo', 'pl': 'długi', 'cs': 'dlouhý', 'ro': 'lung', 'nl': 'lang', 'sv': 'lång', 'tr': 'uzun',
  }),
  Word(id: 78, english: 'hot', transcription: '/hɑːt/', category: 'Adjectives', translations: {
    'ru': 'горячий', 'uk': 'гарячий', 'bg': 'горещ', 'zh': '热', 'es': 'caliente', 'fr': 'chaud', 'de': 'heiß', 'it': 'caldo', 'pt': 'quente', 'pl': 'gorący', 'cs': 'horký', 'ro': 'fierbinte', 'nl': 'heet', 'sv': 'het', 'tr': 'sıcak',
  }),
  Word(id: 79, english: 'cold', transcription: '/koʊld/', category: 'Adjectives', translations: {
    'ru': 'холодный', 'uk': 'холодний', 'bg': 'студен', 'zh': '冷', 'es': 'frío', 'fr': 'froid', 'de': 'kalt', 'it': 'freddo', 'pt': 'frio', 'pl': 'zimny', 'cs': 'studený', 'ro': 'rece', 'nl': 'koud', 'sv': 'kall', 'tr': 'soğuk',
  }),
  Word(id: 80, english: 'happy', transcription: '/ˈhæpi/', category: 'Adjectives', translations: {
    'ru': 'счастливый', 'uk': 'щасливий', 'bg': 'щастлив', 'zh': '快乐', 'es': 'feliz', 'fr': 'heureux', 'de': 'glücklich', 'it': 'felice', 'pt': 'feliz', 'pl': 'szczęśliwy', 'cs': 'šťastný', 'ro': 'fericit', 'nl': 'gelukkig', 'sv': 'glad', 'tr': 'mutlu',
  }),
  Word(id: 81, english: 'beautiful', transcription: '/ˈbjuːtəfəl/', category: 'Adjectives', translations: {
    'ru': 'красивый', 'uk': 'красивий', 'bg': 'красив', 'zh': '美丽', 'es': 'hermoso', 'fr': 'beau', 'de': 'schön', 'it': 'bello', 'pt': 'bonito', 'pl': 'piękny', 'cs': 'krásný', 'ro': 'frumos', 'nl': 'mooi', 'sv': 'vacker', 'tr': 'güzel',
  }),
  Word(id: 82, english: 'important', transcription: '/ɪmˈpɔːrtənt/', category: 'Adjectives', translations: {
    'ru': 'важный', 'uk': 'важливий', 'bg': 'важен', 'zh': '重要', 'es': 'importante', 'fr': 'important', 'de': 'wichtig', 'it': 'importante', 'pt': 'importante', 'pl': 'ważny', 'cs': 'důležitý', 'ro': 'important', 'nl': 'belangrijk', 'sv': 'viktig', 'tr': 'önemli',
  }),
  Word(id: 83, english: 'right', transcription: '/raɪt/', category: 'Adjectives', translations: {
    'ru': 'правильный/правый', 'uk': 'правильний/правий', 'bg': 'правилен/десен', 'zh': '正确/右', 'es': 'correcto/derecho', 'fr': 'correct/droit', 'de': 'richtig/recht', 'it': 'corretto/destro', 'pt': 'correto/direito', 'pl': 'prawidłowy/prawy', 'cs': 'správný/pravý', 'ro': 'corect/drept', 'nl': 'juist/rechts', 'sv': 'rätt/höger', 'tr': 'doğru/sağ',
  }),

  // --- Numbers ---
  Word(id: 84, english: 'one', transcription: '/wʌn/', category: 'Numbers', translations: {
    'ru': 'один', 'uk': 'один', 'bg': 'едно', 'zh': '一', 'es': 'uno', 'fr': 'un', 'de': 'eins', 'it': 'uno', 'pt': 'um', 'pl': 'jeden', 'cs': 'jeden', 'ro': 'unu', 'nl': 'een', 'sv': 'en/ett', 'tr': 'bir',
  }),
  Word(id: 85, english: 'two', transcription: '/tuː/', category: 'Numbers', translations: {
    'ru': 'два', 'uk': 'два', 'bg': 'две', 'zh': '二', 'es': 'dos', 'fr': 'deux', 'de': 'zwei', 'it': 'due', 'pt': 'dois', 'pl': 'dwa', 'cs': 'dva', 'ro': 'doi', 'nl': 'twee', 'sv': 'två', 'tr': 'iki',
  }),
  Word(id: 86, english: 'three', transcription: '/θriː/', category: 'Numbers', translations: {
    'ru': 'три', 'uk': 'три', 'bg': 'три', 'zh': '三', 'es': 'tres', 'fr': 'trois', 'de': 'drei', 'it': 'tre', 'pt': 'três', 'pl': 'trzy', 'cs': 'tři', 'ro': 'trei', 'nl': 'drie', 'sv': 'tre', 'tr': 'üç',
  }),

  // --- Common Words ---
  Word(id: 87, english: 'yes', transcription: '/jɛs/', category: 'Common', translations: {
    'ru': 'да', 'uk': 'так', 'bg': 'да', 'zh': '是', 'es': 'sí', 'fr': 'oui', 'de': 'ja', 'it': 'sì', 'pt': 'sim', 'pl': 'tak', 'cs': 'ano', 'ro': 'da', 'nl': 'ja', 'sv': 'ja', 'tr': 'evet',
  }),
  Word(id: 88, english: 'no', transcription: '/noʊ/', category: 'Common', translations: {
    'ru': 'нет', 'uk': 'ні', 'bg': 'не', 'zh': '不', 'es': 'no', 'fr': 'non', 'de': 'nein', 'it': 'no', 'pt': 'não', 'pl': 'nie', 'cs': 'ne', 'ro': 'nu', 'nl': 'nee', 'sv': 'nej', 'tr': 'hayır',
  }),
  Word(id: 89, english: 'please', transcription: '/pliːz/', category: 'Common', translations: {
    'ru': 'пожалуйста', 'uk': 'будь ласка', 'bg': 'моля', 'zh': '请', 'es': 'por favor', 'fr': "s'il vous plaît", 'de': 'bitte', 'it': 'per favore', 'pt': 'por favor', 'pl': 'proszę', 'cs': 'prosím', 'ro': 'vă rog', 'nl': 'alstublieft', 'sv': 'snälla/tack', 'tr': 'lütfen',
  }),
  Word(id: 90, english: 'thank you', transcription: '/θæŋk juː/', category: 'Common', translations: {
    'ru': 'спасибо', 'uk': 'дякую', 'bg': 'благодаря', 'zh': '谢谢', 'es': 'gracias', 'fr': 'merci', 'de': 'danke', 'it': 'grazie', 'pt': 'obrigado', 'pl': 'dziękuję', 'cs': 'děkuji', 'ro': 'mulțumesc', 'nl': 'dank u', 'sv': 'tack', 'tr': 'teşekkür ederim',
  }),
  Word(id: 91, english: 'hello', transcription: '/həˈloʊ/', category: 'Common', translations: {
    'ru': 'привет', 'uk': 'привіт', 'bg': 'здравей', 'zh': '你好', 'es': 'hola', 'fr': 'bonjour', 'de': 'hallo', 'it': 'ciao', 'pt': 'olá', 'pl': 'cześć', 'cs': 'ahoj', 'ro': 'salut', 'nl': 'hallo', 'sv': 'hej', 'tr': 'merhaba',
  }),
  Word(id: 92, english: 'goodbye', transcription: '/ɡʊdˈbaɪ/', category: 'Common', translations: {
    'ru': 'до свидания', 'uk': 'до побачення', 'bg': 'довиждане', 'zh': '再见', 'es': 'adiós', 'fr': 'au revoir', 'de': 'auf Wiedersehen', 'it': 'arrivederci', 'pt': 'adeus', 'pl': 'do widzenia', 'cs': 'sbohem', 'ro': 'la revedere', 'nl': 'tot ziens', 'sv': 'hej då', 'tr': 'hoşça kal',
  }),
  Word(id: 93, english: 'sorry', transcription: '/ˈsɑːri/', category: 'Common', translations: {
    'ru': 'извините', 'uk': 'вибачте', 'bg': 'извинете', 'zh': '对不起', 'es': 'perdón', 'fr': 'pardon', 'de': 'Entschuldigung', 'it': 'scusa', 'pt': 'desculpe', 'pl': 'przepraszam', 'cs': 'promiňte', 'ro': 'scuze', 'nl': 'sorry', 'sv': 'förlåt', 'tr': 'özür dilerim',
  }),

  // --- Time & Place ---
  Word(id: 94, english: 'today', transcription: '/təˈdeɪ/', category: 'Time', translations: {
    'ru': 'сегодня', 'uk': 'сьогодні', 'bg': 'днес', 'zh': '今天', 'es': 'hoy', 'fr': "aujourd'hui", 'de': 'heute', 'it': 'oggi', 'pt': 'hoje', 'pl': 'dzisiaj', 'cs': 'dnes', 'ro': 'astăzi', 'nl': 'vandaag', 'sv': 'idag', 'tr': 'bugün',
  }),
  Word(id: 95, english: 'tomorrow', transcription: '/təˈmɑːroʊ/', category: 'Time', translations: {
    'ru': 'завтра', 'uk': 'завтра', 'bg': 'утре', 'zh': '明天', 'es': 'mañana', 'fr': 'demain', 'de': 'morgen', 'it': 'domani', 'pt': 'amanhã', 'pl': 'jutro', 'cs': 'zítra', 'ro': 'mâine', 'nl': 'morgen', 'sv': 'imorgon', 'tr': 'yarın',
  }),
  Word(id: 96, english: 'yesterday', transcription: '/ˈjɛstərdeɪ/', category: 'Time', translations: {
    'ru': 'вчера', 'uk': 'вчора', 'bg': 'вчера', 'zh': '昨天', 'es': 'ayer', 'fr': 'hier', 'de': 'gestern', 'it': 'ieri', 'pt': 'ontem', 'pl': 'wczoraj', 'cs': 'včera', 'ro': 'ieri', 'nl': 'gisteren', 'sv': 'igår', 'tr': 'dün',
  }),
  Word(id: 97, english: 'now', transcription: '/naʊ/', category: 'Time', translations: {
    'ru': 'сейчас', 'uk': 'зараз', 'bg': 'сега', 'zh': '现在', 'es': 'ahora', 'fr': 'maintenant', 'de': 'jetzt', 'it': 'adesso', 'pt': 'agora', 'pl': 'teraz', 'cs': 'teď', 'ro': 'acum', 'nl': 'nu', 'sv': 'nu', 'tr': 'şimdi',
  }),
  Word(id: 98, english: 'here', transcription: '/hɪr/', category: 'Place', translations: {
    'ru': 'здесь', 'uk': 'тут', 'bg': 'тук', 'zh': '这里', 'es': 'aquí', 'fr': 'ici', 'de': 'hier', 'it': 'qui', 'pt': 'aqui', 'pl': 'tutaj', 'cs': 'tady', 'ro': 'aici', 'nl': 'hier', 'sv': 'här', 'tr': 'burada',
  }),
  Word(id: 99, english: 'there', transcription: '/ðɛr/', category: 'Place', translations: {
    'ru': 'там', 'uk': 'там', 'bg': 'там', 'zh': '那里', 'es': 'allí', 'fr': 'là', 'de': 'dort', 'it': 'lì', 'pt': 'lá', 'pl': 'tam', 'cs': 'tam', 'ro': 'acolo', 'nl': 'daar', 'sv': 'där', 'tr': 'orada',
  }),
  Word(id: 100, english: 'with', transcription: '/wɪð/', category: 'Common', translations: {
    'ru': 'с/вместе', 'uk': 'з/разом', 'bg': 'с/заедно', 'zh': '和/跟', 'es': 'con', 'fr': 'avec', 'de': 'mit', 'it': 'con', 'pt': 'com', 'pl': 'z', 'cs': 's', 'ro': 'cu', 'nl': 'met', 'sv': 'med', 'tr': 'ile',
  }),
];

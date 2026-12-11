/// French formatting without extra packages.
const _monthBook = {
  'fr': ['janv.', 'févr.', 'mars', 'avr.', 'mai', 'juin', 'juil.', 'août', 'sept.', 'oct.', 'nov.', 'déc.'],
  'en': ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
  'ar': ['جانفي', 'فيفري', 'مارس', 'أفريل', 'ماي', 'جوان', 'جويلية', 'أوت', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'],
};
const _monthBookLong = {
  'fr': ['janvier', 'février', 'mars', 'avril', 'mai', 'juin', 'juillet', 'août', 'septembre', 'octobre', 'novembre', 'décembre'],
  'en': ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'],
  'ar': ['جانفي', 'فيفري', 'مارس', 'أفريل', 'ماي', 'جوان', 'جويلية', 'أوت', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'],
};
const _dayBook = {
  'fr': ['lun.', 'mar.', 'mer.', 'jeu.', 'ven.', 'sam.', 'dim.'],
  'en': ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
  'ar': ['الإثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد'],
};
const _dayBookLong = {
  'fr': ['lundi', 'mardi', 'mercredi', 'jeudi', 'vendredi', 'samedi', 'dimanche'],
  'en': ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'],
  'ar': ['الإثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد'],
};
const _near = {
  'fr': ["Aujourd'hui", 'Demain', 'Hier', ' à ', "à l'instant", 'il y a', 'le'],
  'en': ['Today', 'Tomorrow', 'Yesterday', ' at ', 'just now', 'ago', 'on'],
  'ar': ['اليوم', 'غدًا', 'أمس', ' على الساعة ', 'الآن', 'منذ', 'في'],
};
const _units = {
  'fr': ['min', 'h', 'j'],
  'en': ['min', 'h', 'd'],
  'ar': ['د', 'سا', 'ي'],
};

var _speech = 'fr';

void speakDates(String code) => _speech = _monthBook.containsKey(code) ? code : 'fr';

List<String> get _months => _monthBook[_speech]!;
List<String> get _monthsLong => _monthBookLong[_speech]!;
List<String> get _days => _dayBook[_speech]!;
List<String> get _daysLong => _dayBookLong[_speech]!;
List<String> get _words => _near[_speech]!;

/// 12500 → "12 500 DA" (narrow no-break space as thousands separator).
String da(int amount) {
  final s = amount.abs().toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write(' ');
    b.write(s[i]);
  }
  return '${amount < 0 ? '-' : ''}$b DA';
}

String hhmm(DateTime d) => '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

bool _sameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;

/// "Aujourd'hui", "Demain", "Hier", or "mar. 3 déc.".
String dayLabel(DateTime d, {DateTime? now}) {
  final n = now ?? DateTime.now();
  if (_sameDay(d, n)) return _words[0];
  if (_sameDay(d, n.add(const Duration(days: 1)))) return _words[1];
  if (_sameDay(d, n.subtract(const Duration(days: 1)))) return _words[2];
  final y = d.year != n.year ? ' ${d.year}' : '';
  return '${_days[d.weekday - 1]} ${d.day} ${_months[d.month - 1]}$y';
}

/// "Demain à 09:00", "mar. 3 déc. à 14:30".
String when(DateTime d) => '${dayLabel(d)}${_words[3]}${hhmm(d)}';

/// "mardi 3 décembre 2026".
String longDate(DateTime d) => '${_daysLong[d.weekday - 1]} ${d.day} ${_monthsLong[d.month - 1]} ${d.year}';

/// "il y a 3 h", "il y a 2 j", "le 12 oct.".
String ago(DateTime d, {DateTime? now}) {
  final diff = (now ?? DateTime.now()).difference(d);
  if (diff.inMinutes < 1) return _words[4];
  final unit = _units[_speech]!;
  final span = diff.inMinutes < 60 ? '${diff.inMinutes} ${unit[0]}' : diff.inHours < 24 ? '${diff.inHours} ${unit[1]}' : diff.inDays < 30 ? '${diff.inDays} ${unit[2]}' : null;
  if (span != null) return _speech == 'en' ? '$span ${_words[5]}' : '${_words[5]} $span';
  return '${_words[6]} ${d.day} ${_months[d.month - 1]}${d.year != DateTime.now().year ? ' ${d.year}' : ''}';
}

/// "0550123456" → "0550 12 34 56".
String phoneFmt(String p) {
  final d = p.replaceAll(RegExp(r'\D'), '');
  if (d.length != 10) return p;
  return '${d.substring(0, 4)} ${d.substring(4, 6)} ${d.substring(6, 8)} ${d.substring(8)}';
}

String phoneLine(String p) => '\u2066${phoneFmt(p)}\u2069';

String plural(int n, String one, [String? many]) => '$n ${n > 1 ? (many ?? '${one}s') : one}';

String rating1(double r) => r.toStringAsFixed(1).replaceAll('.', ',');

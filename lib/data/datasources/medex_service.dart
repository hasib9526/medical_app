import 'package:http/http.dart' as http;

class MedexMedicine {
  final String brandName;
  final String genericName;
  final String strength;
  final String form;
  final String manufacturer;
  final String price;
  final String detailUrl;

  const MedexMedicine({
    required this.brandName,
    required this.genericName,
    required this.strength,
    required this.form,
    required this.manufacturer,
    this.price = '',
    required this.detailUrl,
  });
}

class MedexMedicineDetail {
  final String indications;
  final String dosage;
  final String sideEffects;
  final String contraindications;
  final String pharmacology;
  final String drugInteractions;
  final String fdaPregnancyCategory;
  final String storage;
  final String price;
  final String sourceUrl;

  const MedexMedicineDetail({
    this.indications = '',
    this.dosage = '',
    this.sideEffects = '',
    this.contraindications = '',
    this.pharmacology = '',
    this.drugInteractions = '',
    this.fdaPregnancyCategory = '',
    this.storage = '',
    this.price = '',
    required this.sourceUrl,
  });
}

class MedexService {
  static const _base = 'https://medex.com.bd';
  static const _headers = {
    'User-Agent':
        'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
    'Accept': 'text/html,application/xhtml+xml',
    'Accept-Language': 'en-US,en;q=0.9',
  };

  // ── Search: medex.com.bd/brands?alpha=LETTER&page=N ───────────────────────
  // Confirmed working: ?alpha=N&page=4 contains all Napa variants
  Future<List<MedexMedicine>> search(String query) async {
    final q = query.trim().toLowerCase();
    if (q.length < 2) return [];

    final firstChar = q[0].toUpperCase();
    if (!RegExp(r'[A-Za-z]').hasMatch(firstChar)) return [];

    final results = <MedexMedicine>[];
    final seen = <String>{};

    for (int page = 1; page <= 12; page++) {
      final url = '$_base/brands?alpha=$firstChar&page=$page';
      // ignore: avoid_print
      print('[MedexService] Fetching: $url');

      final res = await http
          .get(Uri.parse(url), headers: _headers)
          .timeout(const Duration(seconds: 20));

      // ignore: avoid_print
      print('[MedexService] Status: ${res.statusCode}, bodyLen: ${res.body.length}');

      if (res.statusCode != 200) break;

      final html = res.body;

      final brandCount = RegExp(r'medex\.com\.bd/brands/\d+/[a-z]')
          .allMatches(html)
          .length;
      // ignore: avoid_print
      print('[MedexService] Page $page brandCount=$brandCount');
      // ignore: avoid_print
      if (page == 1) print('[MedexService] HTML snippet: ${html.substring(0, html.length.clamp(0, 500))}');

      if (brandCount == 0) break;

      final pageMatches = _extractBrandUrls(html, q, seen);
      // ignore: avoid_print
      print('[MedexService] Page $page matched=${pageMatches.length}');
      results.addAll(pageMatches);

      if (results.length >= 20) break;
    }

    // ignore: avoid_print
    print('[MedexService] Total results: ${results.length}');
    return results.take(20).toList();
  }

  List<MedexMedicine> _extractBrandUrls(
      String html, String query, Set<String> seen) {
    final results = <MedexMedicine>[];

    // Match full URLs: https://medex.com.bd/brands/ID/slug
    final rx = RegExp(
        r'https://medex\.com\.bd/brands/(\d+)/([a-z0-9][a-z0-9\-]+)',
        caseSensitive: false);

    final queryWords =
        query.toLowerCase().split(' ').where((w) => w.isNotEmpty).toList();

    for (final m in rx.allMatches(html)) {
      final id = m.group(1)!;
      final slug = m.group(2)!.toLowerCase();
      final fullUrl = '$_base/brands/$id/$slug';

      if (seen.contains(fullUrl)) continue;
      seen.add(fullUrl);

      // All query words must appear in slug
      final matches = queryWords.every((w) => slug.contains(w));
      if (!matches) continue;

      results.add(MedexMedicine(
        brandName: _slugToName(slug),
        genericName: '',
        strength: _extractStrength(slug),
        form: _extractForm(slug),
        manufacturer: '',
        detailUrl: fullUrl,
      ));
    }

    return results;
  }

  // ── Detail ────────────────────────────────────────────────────────────────
  Future<MedexMedicineDetail?> fetchDetail(String url) async {
    try {
      final fullUrl = url.startsWith('http') ? url : '$_base$url';
      final res = await http
          .get(Uri.parse(fullUrl), headers: _headers)
          .timeout(const Duration(seconds: 15));
      if (res.statusCode != 200) return null;
      return _parseDetail(res.body, fullUrl);
    } catch (_) {
      return null;
    }
  }

  MedexMedicineDetail _parseDetail(String html, String url) {
    return MedexMedicineDetail(
      indications: _section(html, 'Indication') ?? '',
      dosage: _section(html, 'Dosage') ??
          _section(html, 'Adult Dose') ??
          _section(html, 'Administration') ??
          '',
      sideEffects: _section(html, 'Side Effect') ?? '',
      contraindications: _section(html, 'Contraindication') ?? '',
      pharmacology: _section(html, 'Pharmacology') ?? '',
      drugInteractions: _section(html, 'Interaction') ?? '',
      fdaPregnancyCategory: _pregnancy(html),
      storage: _section(html, 'Storage') ?? _section(html, 'Condition') ?? '',
      price: _price(html),
      sourceUrl: url,
    );
  }

  String? _section(String html, String heading) {
    final hRx = RegExp('<h[2-4][^>]*>[^<]*$heading[^<]*</h[2-4]>',
        caseSensitive: false);
    final hMatch = hRx.firstMatch(html);
    if (hMatch == null) return null;

    final after = html.substring(hMatch.end);
    final nextH = RegExp(r'<h[2-4][^>]*>').firstMatch(after);
    final limit = nextH?.start ?? after.length.clamp(0, 3000);
    final section = after.substring(0, limit);

    final liRx = RegExp(r'<li[^>]*>([\s\S]*?)</li>');
    final items = <String>[];
    for (final li in liRx.allMatches(section)) {
      final text = _clean(li.group(1) ?? '');
      if (text.length > 5) items.add('• $text');
    }
    if (items.isNotEmpty) return items.join('\n');

    final pRx = RegExp(r'<p[^>]*>([\s\S]*?)</p>');
    for (final p in pRx.allMatches(section)) {
      final text = _clean(p.group(1) ?? '');
      if (text.length > 10) return text;
    }
    return null;
  }

  String _pregnancy(String html) =>
      RegExp(r'[Pp]regnancy[^A-DX]{0,30}([A-DX])\b')
          .firstMatch(html)
          ?.group(1) ??
      '';

  String _price(String html) {
    final m = RegExp(r'৳\s*([\d,\.]+)').firstMatch(html);
    return m != null ? '৳ ${m.group(1)}' : '';
  }

  String _slugToName(String slug) => slug
      .split('-')
      .map((w) => w.isEmpty ? '' : w[0].toUpperCase() + w.substring(1))
      .join(' ')
      .trim();

  String _extractStrength(String slug) {
    final rx =
        RegExp(r'(\d+(?:\.\d+)?)-?(mg|mcg|g|ml|iu|%)', caseSensitive: false);
    final ms = rx.allMatches(slug).toList();
    if (ms.isEmpty) return '';
    return ms.map((m) => '${m.group(1)}${m.group(2)!.toLowerCase()}').join('+');
  }

  String _extractForm(String slug) {
    const forms = [
      'tablet', 'capsule', 'syrup', 'injection', 'cream',
      'ointment', 'drop', 'suspension', 'solution',
      'powder', 'gel', 'inhaler', 'suppository',
    ];
    for (final f in forms) {
      if (slug.contains(f)) return f[0].toUpperCase() + f.substring(1);
    }
    return '';
  }

  String _clean(String s) => s
      .replaceAll(RegExp(r'<[^>]+>'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .replaceAll('&amp;', '&')
      .replaceAll('&lt;', '<')
      .replaceAll('&gt;', '>')
      .replaceAll('&nbsp;', ' ')
      .replaceAll('&#39;', "'")
      .trim();
}

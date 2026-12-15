# TLD Lookup API - Dart/Flutter Client

TLD Lookup retrieves information about any top-level domain including its type (generic, country-code, sponsored) and the sponsoring organization responsible for managing it.

[![pub package](https://img.shields.io/pub/v/apiverve_tldlookup.svg)](https://pub.dev/packages/apiverve_tldlookup)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [TLD Lookup API](https://apiverve.com/marketplace/tldlookup?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_tldlookup: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_tldlookup/apiverve_tldlookup.dart';

void main() async {
  final client = TldlookupClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'tld': 'com'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "tld": "com",
    "found": true,
    "type": "generic",
    "organization": "VeriSign Global Registry Services",
    "delegated": true,
    "status": "active"
  }
}
```

## API Reference

- **API Home:** [TLD Lookup API](https://apiverve.com/marketplace/tldlookup?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/tldlookup](https://docs.apiverve.com/ref/tldlookup?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)

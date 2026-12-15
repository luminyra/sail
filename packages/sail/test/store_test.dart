import 'package:sail/sail.dart';

import 'support/store_conformance.dart';

void main() => storeConformance(() async => MemoryStore());

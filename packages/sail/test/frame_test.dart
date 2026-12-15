import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:sail/sail.dart';
import 'package:test/test.dart';

Uint8List hex(String s) => Uint8List.fromList([
  for (var i = 0; i < s.length; i += 2) int.parse(s.substring(i, i + 2), radix: 16),
]);

void main() {
  // Written by tool/vectors from moor's own codec.
  final v = jsonDecode(File('test/vectors.json').readAsStringSync()) as Map<String, Object?>;

  group('moor vectors', () {
    for (final f in (v['frames']! as List<Object?>).cast<Map<String, Object?>>()) {
      test('frame ${f['name']}', () {
        final bytes = hex(f['bytes']! as String);
        final parsed = Frame.parse(bytes);
        expect(parsed.kindCode, f['kind']);
        expect(parsed.flags, f['flags']);
        expect(parsed.command, f['command']);
        expect(parsed.id, f['id']);
        expect(parsed.payload, hex(f['payload']! as String));
        expect(parsed.encode(), bytes);
        final kind = FrameKind.of(f['kind']! as int);
        if (kind != null) {
          final built = Frame(
            kind,
            flags: f['flags']! as int,
            command: f['command']! as int,
            id: f['id']! as int,
            payload: hex(f['payload']! as String),
          );
          expect(built.encode(), bytes);
        } else {
          expect(parsed.kind, isNull, reason: 'unknown kinds are kept, not refused');
        }
      });
    }

    for (final c in (v['closes']! as List<Object?>).cast<Map<String, Object?>>()) {
      test('close ${c['reason']}', () {
        final reason = CloseReason(c['reason']! as int);
        expect(encodeClose(reason, c['text']! as String), hex(c['payload']! as String));
        final (r, text) = parseClose(hex(c['payload']! as String));
        expect(r, reason);
        expect(text, c['parsedText']);
        expect(r.shouldReconnect, c['reconnect']);
        if (r.code < 10) expect(r.name, c['name']);
      });
    }

    test('welcome', () {
      final w = v['welcome']! as Map<String, Object?>;
      final parsed = Welcome.parse(hex(w['payload']! as String));
      expect(parsed.idleTimeout, Duration(milliseconds: w['idleMs']! as int));
      expect(parsed.serverTime.millisecondsSinceEpoch, w['timeMs']);
      expect(parsed.session, w['session']);
      expect(parsed.encode(), hex(w['payload']! as String));
      // Later versions may append fields.
      final longer = Uint8List.fromList([...hex(w['payload']! as String), 1, 2, 3]);
      expect(Welcome.parse(longer).session, w['session']);
    });

    test('expiry', () {
      final e = v['expiry']! as Map<String, Object?>;
      final t = parseExpiry(hex(e['payload']! as String));
      expect(t!.millisecondsSinceEpoch, e['ms']);
      expect(encodeExpiry(t), hex(e['payload']! as String));
      expect(parseExpiry(hex(e['zero']! as String)), isNull);
      expect(encodeExpiry(null), hex(e['zero']! as String));
    });
  });

  group('malformed', () {
    final good = Frame(
      FrameKind.request,
      command: 1,
      id: 2,
      payload: Uint8List.fromList([1, 2, 3]),
    ).encode();
    test(
      'short',
      () => expect(() => Frame.parse(good.sublist(0, 10)), throwsA(isA<FrameFormatException>())),
    );
    test(
      'length mismatch',
      () => expect(() => Frame.parse(good.sublist(0, 18)), throwsA(isA<FrameFormatException>())),
    );
    test('version', () {
      final bad = Uint8List.fromList(good)..[0] = 2;
      expect(() => Frame.parse(bad), throwsA(isA<FrameFormatException>()));
    });
    test(
      'short welcome',
      () => expect(() => Welcome.parse(Uint8List(13)), throwsA(isA<FrameFormatException>())),
    );
    test(
      'short expiry',
      () => expect(() => parseExpiry(Uint8List(7)), throwsA(isA<FrameFormatException>())),
    );
  });

  test('reader splits and joins chunks', () {
    final frames = [
      for (var i = 1; i <= 5; i++)
        Frame(FrameKind.push, command: i, payload: Uint8List.fromList(List.filled(i * 7, i))),
    ];
    final bytes = [for (final f in frames) ...f.encode()];
    for (final size in [1, 3, 16, 17, 100, bytes.length]) {
      final reader = FrameReader();
      final out = <Frame>[];
      for (var i = 0; i < bytes.length; i += size) {
        out.addAll(reader.add(bytes.sublist(i, i + size > bytes.length ? bytes.length : i + size)));
      }
      expect(out.map((f) => f.command), [1, 2, 3, 4, 5], reason: 'chunk $size');
      expect(out.last.payload.length, 35);
    }
  });

  test('reader refuses oversized payloads', () {
    final f = Frame(FrameKind.push, payload: Uint8List(100)).encode();
    expect(() => FrameReader(maxPayload: 99).add(f), throwsA(isA<FrameFormatException>()));
  });

  test('close text is cut at a UTF-8 boundary', () {
    final p = encodeClose(CloseReason.kicked, 'é' * 100);
    expect(p.length, 2 + 122);
    expect(parseClose(p).$2, 'é' * 61);
  });

  test('reason names and kinds', () {
    expect(CloseReason.sessionEnded.name, 'session-ended');
    expect(CloseReason.sessionEnded.needsSignIn, isTrue);
    expect(CloseReason.userDisabled.shouldReconnect, isFalse);
    expect(const CloseReason(250).shouldReconnect, isTrue);
    expect(const CloseReason(42).name, 'reason(42)');
    expect(FrameKind.of(0), isNull);
    expect(FrameKind.of(9), FrameKind.refresh);
  });
}

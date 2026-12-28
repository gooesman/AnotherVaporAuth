import 'dart:io' show HttpDate;

import 'package:ava/src/services/steam_api_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

Future<Duration?> _retryAfter(List<String>? values) async {
  final dio = Dio()
    ..interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) => handler.resolve(
          Response<String>(
            requestOptions: request,
            statusCode: 429,
            headers: Headers.fromMap({'Retry-After': ?values}),
            data: '{"data":{"eResult":84}}',
          ),
        ),
      ),
    );
  try {
    await SteamApiClient(dio: dio).communityGetJson('/market/actions', {});
  } on SteamApiException catch (error) {
    expect(error.httpStatus, 429);
    expect(error.eresult, 84);
    return error.retryAfter;
  }
  fail('Expected a SteamApiException for HTTP 429');
}

void main() {
  test('Retry-After accepts non-negative decimal seconds', () async {
    expect(await _retryAfter([' 60 ']), const Duration(minutes: 1));
    expect(await _retryAfter(['0']), Duration.zero);
  });

  test('Retry-After converts an HTTP date to the remaining delay', () async {
    final target = DateTime.utc(DateTime.now().toUtc().year + 2);
    final before = target.difference(DateTime.now()).inMicroseconds;
    final delay = await _retryAfter([HttpDate.format(target)]);
    final after = target.difference(DateTime.now()).inMicroseconds;
    expect(delay?.inMicroseconds, inInclusiveRange(after, before));
  });

  test('a past Retry-After date allows immediate retry', () async {
    expect(
      await _retryAfter([HttpDate.format(DateTime.utc(2000))]),
      Duration.zero,
    );
  });

  test('missing Retry-After leaves the delay unknown', () async {
    expect(await _retryAfter(null), isNull);
  });

  test(
    'malformed Retry-After preserves the rate limit without a delay',
    () async {
      for (final value in [
        '',
        '-1',
        '+2',
        '1.5',
        '0xff',
        'later',
        '99999999999999',
      ]) {
        expect(await _retryAfter([value]), isNull, reason: value);
      }
      expect(await _retryAfter(['20', '30']), isNull);
    },
  );
}

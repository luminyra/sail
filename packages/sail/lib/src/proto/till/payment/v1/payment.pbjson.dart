// This is a generated file - do not edit.
//
// Generated from till/payment/v1/payment.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

import 'package:protobuf/well_known_types/google/protobuf/duration.pbjson.dart' as $1;
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pbjson.dart' as $0;

@$core.Deprecated('Use purposeDescriptor instead')
const Purpose$json = {
  '1': 'Purpose',
  '2': [
    {'1': 'PURPOSE_UNSPECIFIED', '2': 0},
    {'1': 'PURPOSE_ORDER', '2': 1},
    {'1': 'PURPOSE_TOP_UP', '2': 2},
    {'1': 'PURPOSE_SUBSCRIPTION', '2': 3},
  ],
};

/// Descriptor for `Purpose`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List purposeDescriptor = $convert
    .base64Decode('CgdQdXJwb3NlEhcKE1BVUlBPU0VfVU5TUEVDSUZJRUQQABIRCg1QVVJQT1NFX09SREVSEAESEg'
        'oOUFVSUE9TRV9UT1BfVVAQAhIYChRQVVJQT1NFX1NVQlNDUklQVElPThAD');

@$core.Deprecated('Use flowDescriptor instead')
const Flow$json = {
  '1': 'Flow',
  '2': [
    {'1': 'FLOW_UNSPECIFIED', '2': 0},
    {'1': 'FLOW_PAYMENT_INTENT', '2': 1},
    {'1': 'FLOW_CHECKOUT', '2': 2},
  ],
};

/// Descriptor for `Flow`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List flowDescriptor = $convert
    .base64Decode('CgRGbG93EhQKEEZMT1dfVU5TUEVDSUZJRUQQABIXChNGTE9XX1BBWU1FTlRfSU5URU5UEAESEQ'
        'oNRkxPV19DSEVDS09VVBAC');

@$core.Deprecated('Use paymentStatusDescriptor instead')
const PaymentStatus$json = {
  '1': 'PaymentStatus',
  '2': [
    {'1': 'PAYMENT_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'PAYMENT_STATUS_PENDING', '2': 1},
    {'1': 'PAYMENT_STATUS_REQUIRES_PAYMENT', '2': 2},
    {'1': 'PAYMENT_STATUS_REQUIRES_ACTION', '2': 3},
    {'1': 'PAYMENT_STATUS_PROCESSING', '2': 4},
    {'1': 'PAYMENT_STATUS_SUCCEEDED', '2': 5},
    {'1': 'PAYMENT_STATUS_CANCELED', '2': 6},
  ],
};

/// Descriptor for `PaymentStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List paymentStatusDescriptor = $convert
    .base64Decode('Cg1QYXltZW50U3RhdHVzEh4KGlBBWU1FTlRfU1RBVFVTX1VOU1BFQ0lGSUVEEAASGgoWUEFZTU'
        'VOVF9TVEFUVVNfUEVORElORxABEiMKH1BBWU1FTlRfU1RBVFVTX1JFUVVJUkVTX1BBWU1FTlQQ'
        'AhIiCh5QQVlNRU5UX1NUQVRVU19SRVFVSVJFU19BQ1RJT04QAxIdChlQQVlNRU5UX1NUQVRVU1'
        '9QUk9DRVNTSU5HEAQSHAoYUEFZTUVOVF9TVEFUVVNfU1VDQ0VFREVEEAUSGwoXUEFZTUVOVF9T'
        'VEFUVVNfQ0FOQ0VMRUQQBg==');

@$core.Deprecated('Use refundStatusDescriptor instead')
const RefundStatus$json = {
  '1': 'RefundStatus',
  '2': [
    {'1': 'REFUND_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'REFUND_STATUS_PENDING', '2': 1},
    {'1': 'REFUND_STATUS_SUCCEEDED', '2': 2},
    {'1': 'REFUND_STATUS_FAILED', '2': 3},
    {'1': 'REFUND_STATUS_CANCELED', '2': 4},
  ],
};

/// Descriptor for `RefundStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List refundStatusDescriptor = $convert
    .base64Decode('CgxSZWZ1bmRTdGF0dXMSHQoZUkVGVU5EX1NUQVRVU19VTlNQRUNJRklFRBAAEhkKFVJFRlVORF'
        '9TVEFUVVNfUEVORElORxABEhsKF1JFRlVORF9TVEFUVVNfU1VDQ0VFREVEEAISGAoUUkVGVU5E'
        'X1NUQVRVU19GQUlMRUQQAxIaChZSRUZVTkRfU1RBVFVTX0NBTkNFTEVEEAQ=');

@$core.Deprecated('Use spendStatusDescriptor instead')
const SpendStatus$json = {
  '1': 'SpendStatus',
  '2': [
    {'1': 'SPEND_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'SPEND_STATUS_POSTED', '2': 1},
    {'1': 'SPEND_STATUS_HELD', '2': 2},
    {'1': 'SPEND_STATUS_CAPTURED', '2': 3},
    {'1': 'SPEND_STATUS_RELEASED', '2': 4},
    {'1': 'SPEND_STATUS_EXPIRED', '2': 5},
  ],
};

/// Descriptor for `SpendStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List spendStatusDescriptor = $convert
    .base64Decode('CgtTcGVuZFN0YXR1cxIcChhTUEVORF9TVEFUVVNfVU5TUEVDSUZJRUQQABIXChNTUEVORF9TVE'
        'FUVVNfUE9TVEVEEAESFQoRU1BFTkRfU1RBVFVTX0hFTEQQAhIZChVTUEVORF9TVEFUVVNfQ0FQ'
        'VFVSRUQQAxIZChVTUEVORF9TVEFUVVNfUkVMRUFTRUQQBBIYChRTUEVORF9TVEFUVVNfRVhQSV'
        'JFRBAF');

@$core.Deprecated('Use intervalDescriptor instead')
const Interval$json = {
  '1': 'Interval',
  '2': [
    {'1': 'INTERVAL_UNSPECIFIED', '2': 0},
    {'1': 'INTERVAL_DAY', '2': 1},
    {'1': 'INTERVAL_WEEK', '2': 2},
    {'1': 'INTERVAL_MONTH', '2': 3},
    {'1': 'INTERVAL_YEAR', '2': 4},
  ],
};

/// Descriptor for `Interval`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List intervalDescriptor = $convert
    .base64Decode('CghJbnRlcnZhbBIYChRJTlRFUlZBTF9VTlNQRUNJRklFRBAAEhAKDElOVEVSVkFMX0RBWRABEh'
        'EKDUlOVEVSVkFMX1dFRUsQAhISCg5JTlRFUlZBTF9NT05USBADEhEKDUlOVEVSVkFMX1lFQVIQ'
        'BA==');

@$core.Deprecated('Use subscriptionStatusDescriptor instead')
const SubscriptionStatus$json = {
  '1': 'SubscriptionStatus',
  '2': [
    {'1': 'SUBSCRIPTION_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'SUBSCRIPTION_STATUS_PENDING', '2': 1},
    {'1': 'SUBSCRIPTION_STATUS_INCOMPLETE', '2': 2},
    {'1': 'SUBSCRIPTION_STATUS_TRIALING', '2': 3},
    {'1': 'SUBSCRIPTION_STATUS_ACTIVE', '2': 4},
    {'1': 'SUBSCRIPTION_STATUS_PAST_DUE', '2': 5},
    {'1': 'SUBSCRIPTION_STATUS_UNPAID', '2': 6},
    {'1': 'SUBSCRIPTION_STATUS_CANCELED', '2': 7},
    {'1': 'SUBSCRIPTION_STATUS_INCOMPLETE_EXPIRED', '2': 8},
  ],
};

/// Descriptor for `SubscriptionStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List subscriptionStatusDescriptor = $convert
    .base64Decode('ChJTdWJzY3JpcHRpb25TdGF0dXMSIwofU1VCU0NSSVBUSU9OX1NUQVRVU19VTlNQRUNJRklFRB'
        'AAEh8KG1NVQlNDUklQVElPTl9TVEFUVVNfUEVORElORxABEiIKHlNVQlNDUklQVElPTl9TVEFU'
        'VVNfSU5DT01QTEVURRACEiAKHFNVQlNDUklQVElPTl9TVEFUVVNfVFJJQUxJTkcQAxIeChpTVU'
        'JTQ1JJUFRJT05fU1RBVFVTX0FDVElWRRAEEiAKHFNVQlNDUklQVElPTl9TVEFUVVNfUEFTVF9E'
        'VUUQBRIeChpTVUJTQ1JJUFRJT05fU1RBVFVTX1VOUEFJRBAGEiAKHFNVQlNDUklQVElPTl9TVE'
        'FUVVNfQ0FOQ0VMRUQQBxIqCiZTVUJTQ1JJUFRJT05fU1RBVFVTX0lOQ09NUExFVEVfRVhQSVJF'
        'RBAI');

@$core.Deprecated('Use invoiceStatusDescriptor instead')
const InvoiceStatus$json = {
  '1': 'InvoiceStatus',
  '2': [
    {'1': 'INVOICE_STATUS_UNSPECIFIED', '2': 0},
    {'1': 'INVOICE_STATUS_OPEN', '2': 1},
    {'1': 'INVOICE_STATUS_PAID', '2': 2},
    {'1': 'INVOICE_STATUS_VOID', '2': 3},
    {'1': 'INVOICE_STATUS_UNCOLLECTIBLE', '2': 4},
  ],
};

/// Descriptor for `InvoiceStatus`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List invoiceStatusDescriptor = $convert
    .base64Decode('Cg1JbnZvaWNlU3RhdHVzEh4KGklOVk9JQ0VfU1RBVFVTX1VOU1BFQ0lGSUVEEAASFwoTSU5WT0'
        'lDRV9TVEFUVVNfT1BFThABEhcKE0lOVk9JQ0VfU1RBVFVTX1BBSUQQAhIXChNJTlZPSUNFX1NU'
        'QVRVU19WT0lEEAMSIAocSU5WT0lDRV9TVEFUVVNfVU5DT0xMRUNUSUJMRRAE');

@$core.Deprecated('Use paymentDescriptor instead')
const Payment$json = {
  '1': 'Payment',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'customer_id', '3': 2, '4': 1, '5': 9, '10': 'customerId'},
    {'1': 'purpose', '3': 3, '4': 1, '5': 14, '6': '.till.payment.v1.Purpose', '10': 'purpose'},
    {'1': 'flow', '3': 4, '4': 1, '5': 14, '6': '.till.payment.v1.Flow', '10': 'flow'},
    {'1': 'amount', '3': 5, '4': 1, '5': 3, '10': 'amount'},
    {'1': 'currency', '3': 6, '4': 1, '5': 9, '10': 'currency'},
    {'1': 'status', '3': 7, '4': 1, '5': 14, '6': '.till.payment.v1.PaymentStatus', '10': 'status'},
    {'1': 'description', '3': 8, '4': 1, '5': 9, '10': 'description'},
    {'1': 'reference', '3': 9, '4': 1, '5': 9, '10': 'reference'},
    {
      '1': 'metadata',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.till.payment.v1.Payment.MetadataEntry',
      '10': 'metadata'
    },
    {'1': 'client_secret', '3': 11, '4': 1, '5': 9, '10': 'clientSecret'},
    {'1': 'checkout_url', '3': 12, '4': 1, '5': 9, '10': 'checkoutUrl'},
    {'1': 'stripe_payment_intent_id', '3': 13, '4': 1, '5': 9, '10': 'stripePaymentIntentId'},
    {'1': 'stripe_checkout_session_id', '3': 14, '4': 1, '5': 9, '10': 'stripeCheckoutSessionId'},
    {'1': 'amount_refunded', '3': 15, '4': 1, '5': 3, '10': 'amountRefunded'},
    {'1': 'fee', '3': 16, '4': 1, '5': 3, '10': 'fee'},
    {'1': 'failure_code', '3': 17, '4': 1, '5': 9, '10': 'failureCode'},
    {'1': 'failure_message', '3': 18, '4': 1, '5': 9, '10': 'failureMessage'},
    {'1': 'disputed', '3': 19, '4': 1, '5': 8, '10': 'disputed'},
    {
      '1': 'create_time',
      '3': 20,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createTime'
    },
    {
      '1': 'update_time',
      '3': 21,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'updateTime'
    },
    {
      '1': 'succeed_time',
      '3': 22,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'succeedTime'
    },
  ],
  '3': [Payment_MetadataEntry$json],
};

@$core.Deprecated('Use paymentDescriptor instead')
const Payment_MetadataEntry$json = {
  '1': 'MetadataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `Payment`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List paymentDescriptor = $convert
    .base64Decode('CgdQYXltZW50Eg4KAmlkGAEgASgJUgJpZBIfCgtjdXN0b21lcl9pZBgCIAEoCVIKY3VzdG9tZX'
        'JJZBIyCgdwdXJwb3NlGAMgASgOMhgudGlsbC5wYXltZW50LnYxLlB1cnBvc2VSB3B1cnBvc2US'
        'KQoEZmxvdxgEIAEoDjIVLnRpbGwucGF5bWVudC52MS5GbG93UgRmbG93EhYKBmFtb3VudBgFIA'
        'EoA1IGYW1vdW50EhoKCGN1cnJlbmN5GAYgASgJUghjdXJyZW5jeRI2CgZzdGF0dXMYByABKA4y'
        'Hi50aWxsLnBheW1lbnQudjEuUGF5bWVudFN0YXR1c1IGc3RhdHVzEiAKC2Rlc2NyaXB0aW9uGA'
        'ggASgJUgtkZXNjcmlwdGlvbhIcCglyZWZlcmVuY2UYCSABKAlSCXJlZmVyZW5jZRJCCghtZXRh'
        'ZGF0YRgKIAMoCzImLnRpbGwucGF5bWVudC52MS5QYXltZW50Lk1ldGFkYXRhRW50cnlSCG1ldG'
        'FkYXRhEiMKDWNsaWVudF9zZWNyZXQYCyABKAlSDGNsaWVudFNlY3JldBIhCgxjaGVja291dF91'
        'cmwYDCABKAlSC2NoZWNrb3V0VXJsEjcKGHN0cmlwZV9wYXltZW50X2ludGVudF9pZBgNIAEoCV'
        'IVc3RyaXBlUGF5bWVudEludGVudElkEjsKGnN0cmlwZV9jaGVja291dF9zZXNzaW9uX2lkGA4g'
        'ASgJUhdzdHJpcGVDaGVja291dFNlc3Npb25JZBInCg9hbW91bnRfcmVmdW5kZWQYDyABKANSDm'
        'Ftb3VudFJlZnVuZGVkEhAKA2ZlZRgQIAEoA1IDZmVlEiEKDGZhaWx1cmVfY29kZRgRIAEoCVIL'
        'ZmFpbHVyZUNvZGUSJwoPZmFpbHVyZV9tZXNzYWdlGBIgASgJUg5mYWlsdXJlTWVzc2FnZRIaCg'
        'hkaXNwdXRlZBgTIAEoCFIIZGlzcHV0ZWQSOwoLY3JlYXRlX3RpbWUYFCABKAsyGi5nb29nbGUu'
        'cHJvdG9idWYuVGltZXN0YW1wUgpjcmVhdGVUaW1lEjsKC3VwZGF0ZV90aW1lGBUgASgLMhouZ2'
        '9vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIKdXBkYXRlVGltZRI9CgxzdWNjZWVkX3RpbWUYFiAB'
        'KAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgtzdWNjZWVkVGltZRo7Cg1NZXRhZGF0YU'
        'VudHJ5EhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGAIgASgJUgV2YWx1ZToCOAE=');

@$core.Deprecated('Use createPaymentRequestDescriptor instead')
const CreatePaymentRequest$json = {
  '1': 'CreatePaymentRequest',
  '2': [
    {'1': 'customer_id', '3': 1, '4': 1, '5': 9, '10': 'customerId'},
    {'1': 'purpose', '3': 2, '4': 1, '5': 14, '6': '.till.payment.v1.Purpose', '10': 'purpose'},
    {'1': 'flow', '3': 3, '4': 1, '5': 14, '6': '.till.payment.v1.Flow', '10': 'flow'},
    {'1': 'amount', '3': 4, '4': 1, '5': 3, '10': 'amount'},
    {'1': 'currency', '3': 5, '4': 1, '5': 9, '10': 'currency'},
    {'1': 'description', '3': 6, '4': 1, '5': 9, '10': 'description'},
    {'1': 'reference', '3': 7, '4': 1, '5': 9, '10': 'reference'},
    {
      '1': 'metadata',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.till.payment.v1.CreatePaymentRequest.MetadataEntry',
      '10': 'metadata'
    },
    {'1': 'idempotency_key', '3': 9, '4': 1, '5': 9, '10': 'idempotencyKey'},
    {'1': 'success_url', '3': 10, '4': 1, '5': 9, '10': 'successUrl'},
    {'1': 'cancel_url', '3': 11, '4': 1, '5': 9, '10': 'cancelUrl'},
    {'1': 'receipt_email', '3': 12, '4': 1, '5': 9, '10': 'receiptEmail'},
  ],
  '3': [CreatePaymentRequest_MetadataEntry$json],
};

@$core.Deprecated('Use createPaymentRequestDescriptor instead')
const CreatePaymentRequest_MetadataEntry$json = {
  '1': 'MetadataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `CreatePaymentRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createPaymentRequestDescriptor = $convert
    .base64Decode('ChRDcmVhdGVQYXltZW50UmVxdWVzdBIfCgtjdXN0b21lcl9pZBgBIAEoCVIKY3VzdG9tZXJJZB'
        'IyCgdwdXJwb3NlGAIgASgOMhgudGlsbC5wYXltZW50LnYxLlB1cnBvc2VSB3B1cnBvc2USKQoE'
        'ZmxvdxgDIAEoDjIVLnRpbGwucGF5bWVudC52MS5GbG93UgRmbG93EhYKBmFtb3VudBgEIAEoA1'
        'IGYW1vdW50EhoKCGN1cnJlbmN5GAUgASgJUghjdXJyZW5jeRIgCgtkZXNjcmlwdGlvbhgGIAEo'
        'CVILZGVzY3JpcHRpb24SHAoJcmVmZXJlbmNlGAcgASgJUglyZWZlcmVuY2USTwoIbWV0YWRhdG'
        'EYCCADKAsyMy50aWxsLnBheW1lbnQudjEuQ3JlYXRlUGF5bWVudFJlcXVlc3QuTWV0YWRhdGFF'
        'bnRyeVIIbWV0YWRhdGESJwoPaWRlbXBvdGVuY3lfa2V5GAkgASgJUg5pZGVtcG90ZW5jeUtleR'
        'IfCgtzdWNjZXNzX3VybBgKIAEoCVIKc3VjY2Vzc1VybBIdCgpjYW5jZWxfdXJsGAsgASgJUglj'
        'YW5jZWxVcmwSIwoNcmVjZWlwdF9lbWFpbBgMIAEoCVIMcmVjZWlwdEVtYWlsGjsKDU1ldGFkYX'
        'RhRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAiABKAlSBXZhbHVlOgI4AQ==');

@$core.Deprecated('Use getPaymentRequestDescriptor instead')
const GetPaymentRequest$json = {
  '1': 'GetPaymentRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
  ],
};

/// Descriptor for `GetPaymentRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getPaymentRequestDescriptor =
    $convert.base64Decode('ChFHZXRQYXltZW50UmVxdWVzdBIOCgJpZBgBIAEoCVICaWQ=');

@$core.Deprecated('Use listPaymentsRequestDescriptor instead')
const ListPaymentsRequest$json = {
  '1': 'ListPaymentsRequest',
  '2': [
    {'1': 'customer_id', '3': 1, '4': 1, '5': 9, '10': 'customerId'},
    {'1': 'status', '3': 2, '4': 1, '5': 14, '6': '.till.payment.v1.PaymentStatus', '10': 'status'},
    {'1': 'page_size', '3': 3, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 4, '4': 1, '5': 9, '10': 'pageToken'},
  ],
};

/// Descriptor for `ListPaymentsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listPaymentsRequestDescriptor = $convert
    .base64Decode('ChNMaXN0UGF5bWVudHNSZXF1ZXN0Eh8KC2N1c3RvbWVyX2lkGAEgASgJUgpjdXN0b21lcklkEj'
        'YKBnN0YXR1cxgCIAEoDjIeLnRpbGwucGF5bWVudC52MS5QYXltZW50U3RhdHVzUgZzdGF0dXMS'
        'GwoJcGFnZV9zaXplGAMgASgFUghwYWdlU2l6ZRIdCgpwYWdlX3Rva2VuGAQgASgJUglwYWdlVG'
        '9rZW4=');

@$core.Deprecated('Use listPaymentsResponseDescriptor instead')
const ListPaymentsResponse$json = {
  '1': 'ListPaymentsResponse',
  '2': [
    {'1': 'payments', '3': 1, '4': 3, '5': 11, '6': '.till.payment.v1.Payment', '10': 'payments'},
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
  ],
};

/// Descriptor for `ListPaymentsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listPaymentsResponseDescriptor = $convert
    .base64Decode('ChRMaXN0UGF5bWVudHNSZXNwb25zZRI0CghwYXltZW50cxgBIAMoCzIYLnRpbGwucGF5bWVudC'
        '52MS5QYXltZW50UghwYXltZW50cxImCg9uZXh0X3BhZ2VfdG9rZW4YAiABKAlSDW5leHRQYWdl'
        'VG9rZW4=');

@$core.Deprecated('Use cancelPaymentRequestDescriptor instead')
const CancelPaymentRequest$json = {
  '1': 'CancelPaymentRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
  ],
};

/// Descriptor for `CancelPaymentRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cancelPaymentRequestDescriptor =
    $convert.base64Decode('ChRDYW5jZWxQYXltZW50UmVxdWVzdBIOCgJpZBgBIAEoCVICaWQ=');

@$core.Deprecated('Use refundDescriptor instead')
const Refund$json = {
  '1': 'Refund',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'payment_id', '3': 2, '4': 1, '5': 9, '10': 'paymentId'},
    {'1': 'amount', '3': 3, '4': 1, '5': 3, '10': 'amount'},
    {'1': 'currency', '3': 4, '4': 1, '5': 9, '10': 'currency'},
    {'1': 'status', '3': 5, '4': 1, '5': 14, '6': '.till.payment.v1.RefundStatus', '10': 'status'},
    {'1': 'reason', '3': 6, '4': 1, '5': 9, '10': 'reason'},
    {'1': 'failure_reason', '3': 7, '4': 1, '5': 9, '10': 'failureReason'},
    {'1': 'stripe_refund_id', '3': 8, '4': 1, '5': 9, '10': 'stripeRefundId'},
    {
      '1': 'create_time',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createTime'
    },
    {
      '1': 'update_time',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'updateTime'
    },
  ],
};

/// Descriptor for `Refund`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List refundDescriptor = $convert
    .base64Decode('CgZSZWZ1bmQSDgoCaWQYASABKAlSAmlkEh0KCnBheW1lbnRfaWQYAiABKAlSCXBheW1lbnRJZB'
        'IWCgZhbW91bnQYAyABKANSBmFtb3VudBIaCghjdXJyZW5jeRgEIAEoCVIIY3VycmVuY3kSNQoG'
        'c3RhdHVzGAUgASgOMh0udGlsbC5wYXltZW50LnYxLlJlZnVuZFN0YXR1c1IGc3RhdHVzEhYKBn'
        'JlYXNvbhgGIAEoCVIGcmVhc29uEiUKDmZhaWx1cmVfcmVhc29uGAcgASgJUg1mYWlsdXJlUmVh'
        'c29uEigKEHN0cmlwZV9yZWZ1bmRfaWQYCCABKAlSDnN0cmlwZVJlZnVuZElkEjsKC2NyZWF0ZV'
        '90aW1lGAkgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIKY3JlYXRlVGltZRI7Cgt1'
        'cGRhdGVfdGltZRgKIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCnVwZGF0ZVRpbW'
        'U=');

@$core.Deprecated('Use refundPaymentRequestDescriptor instead')
const RefundPaymentRequest$json = {
  '1': 'RefundPaymentRequest',
  '2': [
    {'1': 'payment_id', '3': 1, '4': 1, '5': 9, '10': 'paymentId'},
    {'1': 'amount', '3': 2, '4': 1, '5': 3, '10': 'amount'},
    {'1': 'reason', '3': 3, '4': 1, '5': 9, '10': 'reason'},
    {'1': 'idempotency_key', '3': 4, '4': 1, '5': 9, '10': 'idempotencyKey'},
  ],
};

/// Descriptor for `RefundPaymentRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List refundPaymentRequestDescriptor = $convert
    .base64Decode('ChRSZWZ1bmRQYXltZW50UmVxdWVzdBIdCgpwYXltZW50X2lkGAEgASgJUglwYXltZW50SWQSFg'
        'oGYW1vdW50GAIgASgDUgZhbW91bnQSFgoGcmVhc29uGAMgASgJUgZyZWFzb24SJwoPaWRlbXBv'
        'dGVuY3lfa2V5GAQgASgJUg5pZGVtcG90ZW5jeUtleQ==');

@$core.Deprecated('Use listRefundsRequestDescriptor instead')
const ListRefundsRequest$json = {
  '1': 'ListRefundsRequest',
  '2': [
    {'1': 'payment_id', '3': 1, '4': 1, '5': 9, '10': 'paymentId'},
  ],
};

/// Descriptor for `ListRefundsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listRefundsRequestDescriptor =
    $convert.base64Decode('ChJMaXN0UmVmdW5kc1JlcXVlc3QSHQoKcGF5bWVudF9pZBgBIAEoCVIJcGF5bWVudElk');

@$core.Deprecated('Use listRefundsResponseDescriptor instead')
const ListRefundsResponse$json = {
  '1': 'ListRefundsResponse',
  '2': [
    {'1': 'refunds', '3': 1, '4': 3, '5': 11, '6': '.till.payment.v1.Refund', '10': 'refunds'},
  ],
};

/// Descriptor for `ListRefundsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listRefundsResponseDescriptor = $convert
    .base64Decode('ChNMaXN0UmVmdW5kc1Jlc3BvbnNlEjEKB3JlZnVuZHMYASADKAsyFy50aWxsLnBheW1lbnQudj'
        'EuUmVmdW5kUgdyZWZ1bmRz');

@$core.Deprecated('Use balanceDescriptor instead')
const Balance$json = {
  '1': 'Balance',
  '2': [
    {'1': 'customer_id', '3': 1, '4': 1, '5': 9, '10': 'customerId'},
    {'1': 'currency', '3': 2, '4': 1, '5': 9, '10': 'currency'},
    {'1': 'balance', '3': 3, '4': 1, '5': 3, '10': 'balance'},
    {'1': 'available', '3': 4, '4': 1, '5': 3, '10': 'available'},
    {'1': 'held', '3': 5, '4': 1, '5': 3, '10': 'held'},
  ],
};

/// Descriptor for `Balance`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List balanceDescriptor = $convert
    .base64Decode('CgdCYWxhbmNlEh8KC2N1c3RvbWVyX2lkGAEgASgJUgpjdXN0b21lcklkEhoKCGN1cnJlbmN5GA'
        'IgASgJUghjdXJyZW5jeRIYCgdiYWxhbmNlGAMgASgDUgdiYWxhbmNlEhwKCWF2YWlsYWJsZRgE'
        'IAEoA1IJYXZhaWxhYmxlEhIKBGhlbGQYBSABKANSBGhlbGQ=');

@$core.Deprecated('Use getBalanceRequestDescriptor instead')
const GetBalanceRequest$json = {
  '1': 'GetBalanceRequest',
  '2': [
    {'1': 'customer_id', '3': 1, '4': 1, '5': 9, '10': 'customerId'},
    {'1': 'currency', '3': 2, '4': 1, '5': 9, '10': 'currency'},
  ],
};

/// Descriptor for `GetBalanceRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getBalanceRequestDescriptor = $convert
    .base64Decode('ChFHZXRCYWxhbmNlUmVxdWVzdBIfCgtjdXN0b21lcl9pZBgBIAEoCVIKY3VzdG9tZXJJZBIaCg'
        'hjdXJyZW5jeRgCIAEoCVIIY3VycmVuY3k=');

@$core.Deprecated('Use entryDescriptor instead')
const Entry$json = {
  '1': 'Entry',
  '2': [
    {'1': 'seq', '3': 1, '4': 1, '5': 3, '10': 'seq'},
    {'1': 'kind', '3': 2, '4': 1, '5': 9, '10': 'kind'},
    {'1': 'amount', '3': 3, '4': 1, '5': 3, '10': 'amount'},
    {'1': 'balance', '3': 4, '4': 1, '5': 3, '10': 'balance'},
    {'1': 'reference', '3': 5, '4': 1, '5': 9, '10': 'reference'},
    {
      '1': 'create_time',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createTime'
    },
  ],
};

/// Descriptor for `Entry`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List entryDescriptor = $convert
    .base64Decode('CgVFbnRyeRIQCgNzZXEYASABKANSA3NlcRISCgRraW5kGAIgASgJUgRraW5kEhYKBmFtb3VudB'
        'gDIAEoA1IGYW1vdW50EhgKB2JhbGFuY2UYBCABKANSB2JhbGFuY2USHAoJcmVmZXJlbmNlGAUg'
        'ASgJUglyZWZlcmVuY2USOwoLY3JlYXRlX3RpbWUYBiABKAsyGi5nb29nbGUucHJvdG9idWYuVG'
        'ltZXN0YW1wUgpjcmVhdGVUaW1l');

@$core.Deprecated('Use listEntriesRequestDescriptor instead')
const ListEntriesRequest$json = {
  '1': 'ListEntriesRequest',
  '2': [
    {'1': 'customer_id', '3': 1, '4': 1, '5': 9, '10': 'customerId'},
    {'1': 'currency', '3': 2, '4': 1, '5': 9, '10': 'currency'},
    {'1': 'page_size', '3': 3, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 4, '4': 1, '5': 9, '10': 'pageToken'},
  ],
};

/// Descriptor for `ListEntriesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listEntriesRequestDescriptor = $convert
    .base64Decode('ChJMaXN0RW50cmllc1JlcXVlc3QSHwoLY3VzdG9tZXJfaWQYASABKAlSCmN1c3RvbWVySWQSGg'
        'oIY3VycmVuY3kYAiABKAlSCGN1cnJlbmN5EhsKCXBhZ2Vfc2l6ZRgDIAEoBVIIcGFnZVNpemUS'
        'HQoKcGFnZV90b2tlbhgEIAEoCVIJcGFnZVRva2Vu');

@$core.Deprecated('Use listEntriesResponseDescriptor instead')
const ListEntriesResponse$json = {
  '1': 'ListEntriesResponse',
  '2': [
    {'1': 'entries', '3': 1, '4': 3, '5': 11, '6': '.till.payment.v1.Entry', '10': 'entries'},
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
  ],
};

/// Descriptor for `ListEntriesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listEntriesResponseDescriptor = $convert
    .base64Decode('ChNMaXN0RW50cmllc1Jlc3BvbnNlEjAKB2VudHJpZXMYASADKAsyFi50aWxsLnBheW1lbnQudj'
        'EuRW50cnlSB2VudHJpZXMSJgoPbmV4dF9wYWdlX3Rva2VuGAIgASgJUg1uZXh0UGFnZVRva2Vu');

@$core.Deprecated('Use grantCreditRequestDescriptor instead')
const GrantCreditRequest$json = {
  '1': 'GrantCreditRequest',
  '2': [
    {'1': 'customer_id', '3': 1, '4': 1, '5': 9, '10': 'customerId'},
    {'1': 'currency', '3': 2, '4': 1, '5': 9, '10': 'currency'},
    {'1': 'amount', '3': 3, '4': 1, '5': 3, '10': 'amount'},
    {'1': 'idempotency_key', '3': 4, '4': 1, '5': 9, '10': 'idempotencyKey'},
    {'1': 'reason', '3': 5, '4': 1, '5': 9, '10': 'reason'},
  ],
};

/// Descriptor for `GrantCreditRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List grantCreditRequestDescriptor = $convert
    .base64Decode('ChJHcmFudENyZWRpdFJlcXVlc3QSHwoLY3VzdG9tZXJfaWQYASABKAlSCmN1c3RvbWVySWQSGg'
        'oIY3VycmVuY3kYAiABKAlSCGN1cnJlbmN5EhYKBmFtb3VudBgDIAEoA1IGYW1vdW50EicKD2lk'
        'ZW1wb3RlbmN5X2tleRgEIAEoCVIOaWRlbXBvdGVuY3lLZXkSFgoGcmVhc29uGAUgASgJUgZyZW'
        'Fzb24=');

@$core.Deprecated('Use spendDescriptor instead')
const Spend$json = {
  '1': 'Spend',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'customer_id', '3': 2, '4': 1, '5': 9, '10': 'customerId'},
    {'1': 'currency', '3': 3, '4': 1, '5': 9, '10': 'currency'},
    {'1': 'amount', '3': 4, '4': 1, '5': 3, '10': 'amount'},
    {'1': 'captured_amount', '3': 5, '4': 1, '5': 3, '10': 'capturedAmount'},
    {'1': 'status', '3': 6, '4': 1, '5': 14, '6': '.till.payment.v1.SpendStatus', '10': 'status'},
    {'1': 'description', '3': 7, '4': 1, '5': 9, '10': 'description'},
    {
      '1': 'expire_time',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'expireTime'
    },
    {
      '1': 'create_time',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createTime'
    },
  ],
};

/// Descriptor for `Spend`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List spendDescriptor = $convert
    .base64Decode('CgVTcGVuZBIOCgJpZBgBIAEoCVICaWQSHwoLY3VzdG9tZXJfaWQYAiABKAlSCmN1c3RvbWVySW'
        'QSGgoIY3VycmVuY3kYAyABKAlSCGN1cnJlbmN5EhYKBmFtb3VudBgEIAEoA1IGYW1vdW50EicK'
        'D2NhcHR1cmVkX2Ftb3VudBgFIAEoA1IOY2FwdHVyZWRBbW91bnQSNAoGc3RhdHVzGAYgASgOMh'
        'wudGlsbC5wYXltZW50LnYxLlNwZW5kU3RhdHVzUgZzdGF0dXMSIAoLZGVzY3JpcHRpb24YByAB'
        'KAlSC2Rlc2NyaXB0aW9uEjsKC2V4cGlyZV90aW1lGAggASgLMhouZ29vZ2xlLnByb3RvYnVmLl'
        'RpbWVzdGFtcFIKZXhwaXJlVGltZRI7CgtjcmVhdGVfdGltZRgJIAEoCzIaLmdvb2dsZS5wcm90'
        'b2J1Zi5UaW1lc3RhbXBSCmNyZWF0ZVRpbWU=');

@$core.Deprecated('Use spendCreditRequestDescriptor instead')
const SpendCreditRequest$json = {
  '1': 'SpendCreditRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'customer_id', '3': 2, '4': 1, '5': 9, '10': 'customerId'},
    {'1': 'currency', '3': 3, '4': 1, '5': 9, '10': 'currency'},
    {'1': 'amount', '3': 4, '4': 1, '5': 3, '10': 'amount'},
    {'1': 'hold', '3': 5, '4': 1, '5': 8, '10': 'hold'},
    {
      '1': 'hold_timeout',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Duration',
      '10': 'holdTimeout'
    },
    {'1': 'description', '3': 7, '4': 1, '5': 9, '10': 'description'},
  ],
};

/// Descriptor for `SpendCreditRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List spendCreditRequestDescriptor = $convert
    .base64Decode('ChJTcGVuZENyZWRpdFJlcXVlc3QSDgoCaWQYASABKAlSAmlkEh8KC2N1c3RvbWVyX2lkGAIgAS'
        'gJUgpjdXN0b21lcklkEhoKCGN1cnJlbmN5GAMgASgJUghjdXJyZW5jeRIWCgZhbW91bnQYBCAB'
        'KANSBmFtb3VudBISCgRob2xkGAUgASgIUgRob2xkEjwKDGhvbGRfdGltZW91dBgGIAEoCzIZLm'
        'dvb2dsZS5wcm90b2J1Zi5EdXJhdGlvblILaG9sZFRpbWVvdXQSIAoLZGVzY3JpcHRpb24YByAB'
        'KAlSC2Rlc2NyaXB0aW9u');

@$core.Deprecated('Use getSpendRequestDescriptor instead')
const GetSpendRequest$json = {
  '1': 'GetSpendRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
  ],
};

/// Descriptor for `GetSpendRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getSpendRequestDescriptor =
    $convert.base64Decode('Cg9HZXRTcGVuZFJlcXVlc3QSDgoCaWQYASABKAlSAmlk');

@$core.Deprecated('Use captureSpendRequestDescriptor instead')
const CaptureSpendRequest$json = {
  '1': 'CaptureSpendRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'amount', '3': 2, '4': 1, '5': 3, '10': 'amount'},
  ],
};

/// Descriptor for `CaptureSpendRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List captureSpendRequestDescriptor = $convert
    .base64Decode('ChNDYXB0dXJlU3BlbmRSZXF1ZXN0Eg4KAmlkGAEgASgJUgJpZBIWCgZhbW91bnQYAiABKANSBm'
        'Ftb3VudA==');

@$core.Deprecated('Use releaseSpendRequestDescriptor instead')
const ReleaseSpendRequest$json = {
  '1': 'ReleaseSpendRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
  ],
};

/// Descriptor for `ReleaseSpendRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List releaseSpendRequestDescriptor =
    $convert.base64Decode('ChNSZWxlYXNlU3BlbmRSZXF1ZXN0Eg4KAmlkGAEgASgJUgJpZA==');

@$core.Deprecated('Use planDescriptor instead')
const Plan$json = {
  '1': 'Plan',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'amount', '3': 3, '4': 1, '5': 3, '10': 'amount'},
    {'1': 'currency', '3': 4, '4': 1, '5': 9, '10': 'currency'},
    {'1': 'interval', '3': 5, '4': 1, '5': 14, '6': '.till.payment.v1.Interval', '10': 'interval'},
    {'1': 'interval_count', '3': 6, '4': 1, '5': 5, '10': 'intervalCount'},
    {'1': 'trial_days', '3': 7, '4': 1, '5': 5, '10': 'trialDays'},
    {'1': 'user_selectable', '3': 8, '4': 1, '5': 8, '10': 'userSelectable'},
    {'1': 'stripe_price_id', '3': 9, '4': 1, '5': 9, '10': 'stripePriceId'},
  ],
};

/// Descriptor for `Plan`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List planDescriptor = $convert
    .base64Decode('CgRQbGFuEg4KAmlkGAEgASgJUgJpZBISCgRuYW1lGAIgASgJUgRuYW1lEhYKBmFtb3VudBgDIA'
        'EoA1IGYW1vdW50EhoKCGN1cnJlbmN5GAQgASgJUghjdXJyZW5jeRI1CghpbnRlcnZhbBgFIAEo'
        'DjIZLnRpbGwucGF5bWVudC52MS5JbnRlcnZhbFIIaW50ZXJ2YWwSJQoOaW50ZXJ2YWxfY291bn'
        'QYBiABKAVSDWludGVydmFsQ291bnQSHQoKdHJpYWxfZGF5cxgHIAEoBVIJdHJpYWxEYXlzEicK'
        'D3VzZXJfc2VsZWN0YWJsZRgIIAEoCFIOdXNlclNlbGVjdGFibGUSJgoPc3RyaXBlX3ByaWNlX2'
        'lkGAkgASgJUg1zdHJpcGVQcmljZUlk');

@$core.Deprecated('Use listPlansRequestDescriptor instead')
const ListPlansRequest$json = {
  '1': 'ListPlansRequest',
};

/// Descriptor for `ListPlansRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listPlansRequestDescriptor =
    $convert.base64Decode('ChBMaXN0UGxhbnNSZXF1ZXN0');

@$core.Deprecated('Use listPlansResponseDescriptor instead')
const ListPlansResponse$json = {
  '1': 'ListPlansResponse',
  '2': [
    {'1': 'plans', '3': 1, '4': 3, '5': 11, '6': '.till.payment.v1.Plan', '10': 'plans'},
  ],
};

/// Descriptor for `ListPlansResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listPlansResponseDescriptor = $convert
    .base64Decode('ChFMaXN0UGxhbnNSZXNwb25zZRIrCgVwbGFucxgBIAMoCzIVLnRpbGwucGF5bWVudC52MS5QbG'
        'FuUgVwbGFucw==');

@$core.Deprecated('Use subscriptionDescriptor instead')
const Subscription$json = {
  '1': 'Subscription',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'customer_id', '3': 2, '4': 1, '5': 9, '10': 'customerId'},
    {'1': 'plan_id', '3': 3, '4': 1, '5': 9, '10': 'planId'},
    {
      '1': 'status',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.till.payment.v1.SubscriptionStatus',
      '10': 'status'
    },
    {'1': 'reference', '3': 5, '4': 1, '5': 9, '10': 'reference'},
    {
      '1': 'metadata',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.till.payment.v1.Subscription.MetadataEntry',
      '10': 'metadata'
    },
    {
      '1': 'current_period_start',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'currentPeriodStart'
    },
    {
      '1': 'current_period_end',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'currentPeriodEnd'
    },
    {
      '1': 'trial_end',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'trialEnd'
    },
    {'1': 'cancel_at_period_end', '3': 10, '4': 1, '5': 8, '10': 'cancelAtPeriodEnd'},
    {
      '1': 'cancel_time',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'cancelTime'
    },
    {'1': 'client_secret', '3': 12, '4': 1, '5': 9, '10': 'clientSecret'},
    {'1': 'checkout_url', '3': 13, '4': 1, '5': 9, '10': 'checkoutUrl'},
    {'1': 'latest_invoice_id', '3': 14, '4': 1, '5': 9, '10': 'latestInvoiceId'},
    {'1': 'stripe_subscription_id', '3': 15, '4': 1, '5': 9, '10': 'stripeSubscriptionId'},
    {
      '1': 'create_time',
      '3': 16,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createTime'
    },
    {
      '1': 'update_time',
      '3': 17,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'updateTime'
    },
  ],
  '3': [Subscription_MetadataEntry$json],
};

@$core.Deprecated('Use subscriptionDescriptor instead')
const Subscription_MetadataEntry$json = {
  '1': 'MetadataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `Subscription`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List subscriptionDescriptor = $convert
    .base64Decode('CgxTdWJzY3JpcHRpb24SDgoCaWQYASABKAlSAmlkEh8KC2N1c3RvbWVyX2lkGAIgASgJUgpjdX'
        'N0b21lcklkEhcKB3BsYW5faWQYAyABKAlSBnBsYW5JZBI7CgZzdGF0dXMYBCABKA4yIy50aWxs'
        'LnBheW1lbnQudjEuU3Vic2NyaXB0aW9uU3RhdHVzUgZzdGF0dXMSHAoJcmVmZXJlbmNlGAUgAS'
        'gJUglyZWZlcmVuY2USRwoIbWV0YWRhdGEYBiADKAsyKy50aWxsLnBheW1lbnQudjEuU3Vic2Ny'
        'aXB0aW9uLk1ldGFkYXRhRW50cnlSCG1ldGFkYXRhEkwKFGN1cnJlbnRfcGVyaW9kX3N0YXJ0GA'
        'cgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFISY3VycmVudFBlcmlvZFN0YXJ0EkgK'
        'EmN1cnJlbnRfcGVyaW9kX2VuZBgIIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSEG'
        'N1cnJlbnRQZXJpb2RFbmQSNwoJdHJpYWxfZW5kGAkgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRp'
        'bWVzdGFtcFIIdHJpYWxFbmQSLwoUY2FuY2VsX2F0X3BlcmlvZF9lbmQYCiABKAhSEWNhbmNlbE'
        'F0UGVyaW9kRW5kEjsKC2NhbmNlbF90aW1lGAsgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVz'
        'dGFtcFIKY2FuY2VsVGltZRIjCg1jbGllbnRfc2VjcmV0GAwgASgJUgxjbGllbnRTZWNyZXQSIQ'
        'oMY2hlY2tvdXRfdXJsGA0gASgJUgtjaGVja291dFVybBIqChFsYXRlc3RfaW52b2ljZV9pZBgO'
        'IAEoCVIPbGF0ZXN0SW52b2ljZUlkEjQKFnN0cmlwZV9zdWJzY3JpcHRpb25faWQYDyABKAlSFH'
        'N0cmlwZVN1YnNjcmlwdGlvbklkEjsKC2NyZWF0ZV90aW1lGBAgASgLMhouZ29vZ2xlLnByb3Rv'
        'YnVmLlRpbWVzdGFtcFIKY3JlYXRlVGltZRI7Cgt1cGRhdGVfdGltZRgRIAEoCzIaLmdvb2dsZS'
        '5wcm90b2J1Zi5UaW1lc3RhbXBSCnVwZGF0ZVRpbWUaOwoNTWV0YWRhdGFFbnRyeRIQCgNrZXkY'
        'ASABKAlSA2tleRIUCgV2YWx1ZRgCIAEoCVIFdmFsdWU6AjgB');

@$core.Deprecated('Use createSubscriptionRequestDescriptor instead')
const CreateSubscriptionRequest$json = {
  '1': 'CreateSubscriptionRequest',
  '2': [
    {'1': 'customer_id', '3': 1, '4': 1, '5': 9, '10': 'customerId'},
    {'1': 'plan_id', '3': 2, '4': 1, '5': 9, '10': 'planId'},
    {'1': 'flow', '3': 3, '4': 1, '5': 14, '6': '.till.payment.v1.Flow', '10': 'flow'},
    {'1': 'reference', '3': 4, '4': 1, '5': 9, '10': 'reference'},
    {
      '1': 'metadata',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.till.payment.v1.CreateSubscriptionRequest.MetadataEntry',
      '10': 'metadata'
    },
    {'1': 'idempotency_key', '3': 6, '4': 1, '5': 9, '10': 'idempotencyKey'},
    {'1': 'success_url', '3': 7, '4': 1, '5': 9, '10': 'successUrl'},
    {'1': 'cancel_url', '3': 8, '4': 1, '5': 9, '10': 'cancelUrl'},
    {'1': 'trial_days', '3': 9, '4': 1, '5': 5, '10': 'trialDays'},
  ],
  '3': [CreateSubscriptionRequest_MetadataEntry$json],
};

@$core.Deprecated('Use createSubscriptionRequestDescriptor instead')
const CreateSubscriptionRequest_MetadataEntry$json = {
  '1': 'MetadataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `CreateSubscriptionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createSubscriptionRequestDescriptor = $convert
    .base64Decode('ChlDcmVhdGVTdWJzY3JpcHRpb25SZXF1ZXN0Eh8KC2N1c3RvbWVyX2lkGAEgASgJUgpjdXN0b2'
        '1lcklkEhcKB3BsYW5faWQYAiABKAlSBnBsYW5JZBIpCgRmbG93GAMgASgOMhUudGlsbC5wYXlt'
        'ZW50LnYxLkZsb3dSBGZsb3cSHAoJcmVmZXJlbmNlGAQgASgJUglyZWZlcmVuY2USVAoIbWV0YW'
        'RhdGEYBSADKAsyOC50aWxsLnBheW1lbnQudjEuQ3JlYXRlU3Vic2NyaXB0aW9uUmVxdWVzdC5N'
        'ZXRhZGF0YUVudHJ5UghtZXRhZGF0YRInCg9pZGVtcG90ZW5jeV9rZXkYBiABKAlSDmlkZW1wb3'
        'RlbmN5S2V5Eh8KC3N1Y2Nlc3NfdXJsGAcgASgJUgpzdWNjZXNzVXJsEh0KCmNhbmNlbF91cmwY'
        'CCABKAlSCWNhbmNlbFVybBIdCgp0cmlhbF9kYXlzGAkgASgFUgl0cmlhbERheXMaOwoNTWV0YW'
        'RhdGFFbnRyeRIQCgNrZXkYASABKAlSA2tleRIUCgV2YWx1ZRgCIAEoCVIFdmFsdWU6AjgB');

@$core.Deprecated('Use getSubscriptionRequestDescriptor instead')
const GetSubscriptionRequest$json = {
  '1': 'GetSubscriptionRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
  ],
};

/// Descriptor for `GetSubscriptionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getSubscriptionRequestDescriptor =
    $convert.base64Decode('ChZHZXRTdWJzY3JpcHRpb25SZXF1ZXN0Eg4KAmlkGAEgASgJUgJpZA==');

@$core.Deprecated('Use listSubscriptionsRequestDescriptor instead')
const ListSubscriptionsRequest$json = {
  '1': 'ListSubscriptionsRequest',
  '2': [
    {'1': 'customer_id', '3': 1, '4': 1, '5': 9, '10': 'customerId'},
    {
      '1': 'status',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.till.payment.v1.SubscriptionStatus',
      '10': 'status'
    },
    {'1': 'page_size', '3': 3, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 4, '4': 1, '5': 9, '10': 'pageToken'},
  ],
};

/// Descriptor for `ListSubscriptionsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listSubscriptionsRequestDescriptor = $convert
    .base64Decode('ChhMaXN0U3Vic2NyaXB0aW9uc1JlcXVlc3QSHwoLY3VzdG9tZXJfaWQYASABKAlSCmN1c3RvbW'
        'VySWQSOwoGc3RhdHVzGAIgASgOMiMudGlsbC5wYXltZW50LnYxLlN1YnNjcmlwdGlvblN0YXR1'
        'c1IGc3RhdHVzEhsKCXBhZ2Vfc2l6ZRgDIAEoBVIIcGFnZVNpemUSHQoKcGFnZV90b2tlbhgEIA'
        'EoCVIJcGFnZVRva2Vu');

@$core.Deprecated('Use listSubscriptionsResponseDescriptor instead')
const ListSubscriptionsResponse$json = {
  '1': 'ListSubscriptionsResponse',
  '2': [
    {
      '1': 'subscriptions',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.till.payment.v1.Subscription',
      '10': 'subscriptions'
    },
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
  ],
};

/// Descriptor for `ListSubscriptionsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listSubscriptionsResponseDescriptor = $convert
    .base64Decode('ChlMaXN0U3Vic2NyaXB0aW9uc1Jlc3BvbnNlEkMKDXN1YnNjcmlwdGlvbnMYASADKAsyHS50aW'
        'xsLnBheW1lbnQudjEuU3Vic2NyaXB0aW9uUg1zdWJzY3JpcHRpb25zEiYKD25leHRfcGFnZV90'
        'b2tlbhgCIAEoCVINbmV4dFBhZ2VUb2tlbg==');

@$core.Deprecated('Use changeSubscriptionRequestDescriptor instead')
const ChangeSubscriptionRequest$json = {
  '1': 'ChangeSubscriptionRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'plan_id', '3': 2, '4': 1, '5': 9, '10': 'planId'},
    {'1': 'idempotency_key', '3': 3, '4': 1, '5': 9, '10': 'idempotencyKey'},
  ],
};

/// Descriptor for `ChangeSubscriptionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List changeSubscriptionRequestDescriptor = $convert
    .base64Decode('ChlDaGFuZ2VTdWJzY3JpcHRpb25SZXF1ZXN0Eg4KAmlkGAEgASgJUgJpZBIXCgdwbGFuX2lkGA'
        'IgASgJUgZwbGFuSWQSJwoPaWRlbXBvdGVuY3lfa2V5GAMgASgJUg5pZGVtcG90ZW5jeUtleQ==');

@$core.Deprecated('Use cancelSubscriptionRequestDescriptor instead')
const CancelSubscriptionRequest$json = {
  '1': 'CancelSubscriptionRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'at_period_end', '3': 2, '4': 1, '5': 8, '10': 'atPeriodEnd'},
  ],
};

/// Descriptor for `CancelSubscriptionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cancelSubscriptionRequestDescriptor = $convert
    .base64Decode('ChlDYW5jZWxTdWJzY3JpcHRpb25SZXF1ZXN0Eg4KAmlkGAEgASgJUgJpZBIiCg1hdF9wZXJpb2'
        'RfZW5kGAIgASgIUgthdFBlcmlvZEVuZA==');

@$core.Deprecated('Use resumeSubscriptionRequestDescriptor instead')
const ResumeSubscriptionRequest$json = {
  '1': 'ResumeSubscriptionRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
  ],
};

/// Descriptor for `ResumeSubscriptionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resumeSubscriptionRequestDescriptor =
    $convert.base64Decode('ChlSZXN1bWVTdWJzY3JpcHRpb25SZXF1ZXN0Eg4KAmlkGAEgASgJUgJpZA==');

@$core.Deprecated('Use invoiceDescriptor instead')
const Invoice$json = {
  '1': 'Invoice',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'subscription_id', '3': 2, '4': 1, '5': 9, '10': 'subscriptionId'},
    {'1': 'payment_id', '3': 3, '4': 1, '5': 9, '10': 'paymentId'},
    {'1': 'amount_due', '3': 4, '4': 1, '5': 3, '10': 'amountDue'},
    {'1': 'amount_paid', '3': 5, '4': 1, '5': 3, '10': 'amountPaid'},
    {'1': 'currency', '3': 6, '4': 1, '5': 9, '10': 'currency'},
    {'1': 'status', '3': 7, '4': 1, '5': 14, '6': '.till.payment.v1.InvoiceStatus', '10': 'status'},
    {
      '1': 'period_start',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'periodStart'
    },
    {
      '1': 'period_end',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'periodEnd'
    },
    {'1': 'hosted_invoice_url', '3': 10, '4': 1, '5': 9, '10': 'hostedInvoiceUrl'},
    {'1': 'attempt_count', '3': 11, '4': 1, '5': 5, '10': 'attemptCount'},
    {
      '1': 'next_attempt_time',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'nextAttemptTime'
    },
    {'1': 'stripe_invoice_id', '3': 13, '4': 1, '5': 9, '10': 'stripeInvoiceId'},
    {
      '1': 'create_time',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createTime'
    },
    {
      '1': 'paid_time',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'paidTime'
    },
  ],
};

/// Descriptor for `Invoice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List invoiceDescriptor = $convert
    .base64Decode('CgdJbnZvaWNlEg4KAmlkGAEgASgJUgJpZBInCg9zdWJzY3JpcHRpb25faWQYAiABKAlSDnN1Yn'
        'NjcmlwdGlvbklkEh0KCnBheW1lbnRfaWQYAyABKAlSCXBheW1lbnRJZBIdCgphbW91bnRfZHVl'
        'GAQgASgDUglhbW91bnREdWUSHwoLYW1vdW50X3BhaWQYBSABKANSCmFtb3VudFBhaWQSGgoIY3'
        'VycmVuY3kYBiABKAlSCGN1cnJlbmN5EjYKBnN0YXR1cxgHIAEoDjIeLnRpbGwucGF5bWVudC52'
        'MS5JbnZvaWNlU3RhdHVzUgZzdGF0dXMSPQoMcGVyaW9kX3N0YXJ0GAggASgLMhouZ29vZ2xlLn'
        'Byb3RvYnVmLlRpbWVzdGFtcFILcGVyaW9kU3RhcnQSOQoKcGVyaW9kX2VuZBgJIAEoCzIaLmdv'
        'b2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCXBlcmlvZEVuZBIsChJob3N0ZWRfaW52b2ljZV91cm'
        'wYCiABKAlSEGhvc3RlZEludm9pY2VVcmwSIwoNYXR0ZW1wdF9jb3VudBgLIAEoBVIMYXR0ZW1w'
        'dENvdW50EkYKEW5leHRfYXR0ZW1wdF90aW1lGAwgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbW'
        'VzdGFtcFIPbmV4dEF0dGVtcHRUaW1lEioKEXN0cmlwZV9pbnZvaWNlX2lkGA0gASgJUg9zdHJp'
        'cGVJbnZvaWNlSWQSOwoLY3JlYXRlX3RpbWUYDiABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZX'
        'N0YW1wUgpjcmVhdGVUaW1lEjcKCXBhaWRfdGltZRgPIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5U'
        'aW1lc3RhbXBSCHBhaWRUaW1l');

@$core.Deprecated('Use listInvoicesRequestDescriptor instead')
const ListInvoicesRequest$json = {
  '1': 'ListInvoicesRequest',
  '2': [
    {'1': 'subscription_id', '3': 1, '4': 1, '5': 9, '10': 'subscriptionId'},
    {'1': 'page_size', '3': 2, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 3, '4': 1, '5': 9, '10': 'pageToken'},
  ],
};

/// Descriptor for `ListInvoicesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listInvoicesRequestDescriptor = $convert
    .base64Decode('ChNMaXN0SW52b2ljZXNSZXF1ZXN0EicKD3N1YnNjcmlwdGlvbl9pZBgBIAEoCVIOc3Vic2NyaX'
        'B0aW9uSWQSGwoJcGFnZV9zaXplGAIgASgFUghwYWdlU2l6ZRIdCgpwYWdlX3Rva2VuGAMgASgJ'
        'UglwYWdlVG9rZW4=');

@$core.Deprecated('Use listInvoicesResponseDescriptor instead')
const ListInvoicesResponse$json = {
  '1': 'ListInvoicesResponse',
  '2': [
    {'1': 'invoices', '3': 1, '4': 3, '5': 11, '6': '.till.payment.v1.Invoice', '10': 'invoices'},
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
  ],
};

/// Descriptor for `ListInvoicesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listInvoicesResponseDescriptor = $convert
    .base64Decode('ChRMaXN0SW52b2ljZXNSZXNwb25zZRI0CghpbnZvaWNlcxgBIAMoCzIYLnRpbGwucGF5bWVudC'
        '52MS5JbnZvaWNlUghpbnZvaWNlcxImCg9uZXh0X3BhZ2VfdG9rZW4YAiABKAlSDW5leHRQYWdl'
        'VG9rZW4=');

@$core.Deprecated('Use balancePushDescriptor instead')
const BalancePush$json = {
  '1': 'BalancePush',
  '2': [
    {'1': 'balance', '3': 1, '4': 1, '5': 11, '6': '.till.payment.v1.Balance', '10': 'balance'},
    {'1': 'entry', '3': 2, '4': 1, '5': 11, '6': '.till.payment.v1.Entry', '10': 'entry'},
  ],
};

/// Descriptor for `BalancePush`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List balancePushDescriptor = $convert
    .base64Decode('CgtCYWxhbmNlUHVzaBIyCgdiYWxhbmNlGAEgASgLMhgudGlsbC5wYXltZW50LnYxLkJhbGFuY2'
        'VSB2JhbGFuY2USLAoFZW50cnkYAiABKAsyFi50aWxsLnBheW1lbnQudjEuRW50cnlSBWVudHJ5');

@$core.Deprecated('Use paymentPushDescriptor instead')
const PaymentPush$json = {
  '1': 'PaymentPush',
  '2': [
    {'1': 'payment', '3': 1, '4': 1, '5': 11, '6': '.till.payment.v1.Payment', '10': 'payment'},
  ],
};

/// Descriptor for `PaymentPush`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List paymentPushDescriptor = $convert
    .base64Decode('CgtQYXltZW50UHVzaBIyCgdwYXltZW50GAEgASgLMhgudGlsbC5wYXltZW50LnYxLlBheW1lbn'
        'RSB3BheW1lbnQ=');

@$core.Deprecated('Use subscriptionPushDescriptor instead')
const SubscriptionPush$json = {
  '1': 'SubscriptionPush',
  '2': [
    {
      '1': 'subscription',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.till.payment.v1.Subscription',
      '10': 'subscription'
    },
  ],
};

/// Descriptor for `SubscriptionPush`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List subscriptionPushDescriptor = $convert
    .base64Decode('ChBTdWJzY3JpcHRpb25QdXNoEkEKDHN1YnNjcmlwdGlvbhgBIAEoCzIdLnRpbGwucGF5bWVudC'
        '52MS5TdWJzY3JpcHRpb25SDHN1YnNjcmlwdGlvbg==');

const $core.Map<$core.String, $core.dynamic> PaymentServiceBase$json = {
  '1': 'PaymentService',
  '2': [
    {
      '1': 'CreatePayment',
      '2': '.till.payment.v1.CreatePaymentRequest',
      '3': '.till.payment.v1.Payment',
      '4': {}
    },
    {
      '1': 'GetPayment',
      '2': '.till.payment.v1.GetPaymentRequest',
      '3': '.till.payment.v1.Payment',
      '4': {}
    },
    {
      '1': 'ListPayments',
      '2': '.till.payment.v1.ListPaymentsRequest',
      '3': '.till.payment.v1.ListPaymentsResponse',
      '4': {}
    },
    {
      '1': 'CancelPayment',
      '2': '.till.payment.v1.CancelPaymentRequest',
      '3': '.till.payment.v1.Payment',
      '4': {}
    },
    {
      '1': 'RefundPayment',
      '2': '.till.payment.v1.RefundPaymentRequest',
      '3': '.till.payment.v1.Refund',
      '4': {}
    },
    {
      '1': 'ListRefunds',
      '2': '.till.payment.v1.ListRefundsRequest',
      '3': '.till.payment.v1.ListRefundsResponse',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use paymentServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    PaymentServiceBase$messageJson = {
  '.till.payment.v1.CreatePaymentRequest': CreatePaymentRequest$json,
  '.till.payment.v1.CreatePaymentRequest.MetadataEntry': CreatePaymentRequest_MetadataEntry$json,
  '.till.payment.v1.Payment': Payment$json,
  '.till.payment.v1.Payment.MetadataEntry': Payment_MetadataEntry$json,
  '.google.protobuf.Timestamp': $0.Timestamp$json,
  '.till.payment.v1.GetPaymentRequest': GetPaymentRequest$json,
  '.till.payment.v1.ListPaymentsRequest': ListPaymentsRequest$json,
  '.till.payment.v1.ListPaymentsResponse': ListPaymentsResponse$json,
  '.till.payment.v1.CancelPaymentRequest': CancelPaymentRequest$json,
  '.till.payment.v1.RefundPaymentRequest': RefundPaymentRequest$json,
  '.till.payment.v1.Refund': Refund$json,
  '.till.payment.v1.ListRefundsRequest': ListRefundsRequest$json,
  '.till.payment.v1.ListRefundsResponse': ListRefundsResponse$json,
};

/// Descriptor for `PaymentService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List paymentServiceDescriptor = $convert
    .base64Decode('Cg5QYXltZW50U2VydmljZRJtCg1DcmVhdGVQYXltZW50EiUudGlsbC5wYXltZW50LnYxLkNyZW'
        'F0ZVBheW1lbnRSZXF1ZXN0GhgudGlsbC5wYXltZW50LnYxLlBheW1lbnQiG5r/GgCC0+STAhEi'
        'DC92MS9wYXltZW50czoBKhJpCgpHZXRQYXltZW50EiIudGlsbC5wYXltZW50LnYxLkdldFBheW'
        '1lbnRSZXF1ZXN0GhgudGlsbC5wYXltZW50LnYxLlBheW1lbnQiHZr/GgCC0+STAhMSES92MS9w'
        'YXltZW50cy97aWR9EnUKDExpc3RQYXltZW50cxIkLnRpbGwucGF5bWVudC52MS5MaXN0UGF5bW'
        'VudHNSZXF1ZXN0GiUudGlsbC5wYXltZW50LnYxLkxpc3RQYXltZW50c1Jlc3BvbnNlIhia/xoA'
        'gtPkkwIOEgwvdjEvcGF5bWVudHMSeQoNQ2FuY2VsUGF5bWVudBIlLnRpbGwucGF5bWVudC52MS'
        '5DYW5jZWxQYXltZW50UmVxdWVzdBoYLnRpbGwucGF5bWVudC52MS5QYXltZW50Iiea/xoAgtPk'
        'kwIdIhgvdjEvcGF5bWVudHMve2lkfTpjYW5jZWw6ASoSgQEKDVJlZnVuZFBheW1lbnQSJS50aW'
        'xsLnBheW1lbnQudjEuUmVmdW5kUGF5bWVudFJlcXVlc3QaFy50aWxsLnBheW1lbnQudjEuUmVm'
        'dW5kIjCa/xoAgtPkkwImIiEvdjEvcGF5bWVudHMve3BheW1lbnRfaWR9L3JlZnVuZHM6ASoShw'
        'EKC0xpc3RSZWZ1bmRzEiMudGlsbC5wYXltZW50LnYxLkxpc3RSZWZ1bmRzUmVxdWVzdBokLnRp'
        'bGwucGF5bWVudC52MS5MaXN0UmVmdW5kc1Jlc3BvbnNlIi2a/xoAgtPkkwIjEiEvdjEvcGF5bW'
        'VudHMve3BheW1lbnRfaWR9L3JlZnVuZHM=');

const $core.Map<$core.String, $core.dynamic> CreditServiceBase$json = {
  '1': 'CreditService',
  '2': [
    {
      '1': 'GetBalance',
      '2': '.till.payment.v1.GetBalanceRequest',
      '3': '.till.payment.v1.Balance',
      '4': {}
    },
    {
      '1': 'ListEntries',
      '2': '.till.payment.v1.ListEntriesRequest',
      '3': '.till.payment.v1.ListEntriesResponse',
      '4': {}
    },
    {
      '1': 'GrantCredit',
      '2': '.till.payment.v1.GrantCreditRequest',
      '3': '.till.payment.v1.Balance',
      '4': {}
    },
    {
      '1': 'SpendCredit',
      '2': '.till.payment.v1.SpendCreditRequest',
      '3': '.till.payment.v1.Spend',
      '4': {}
    },
    {
      '1': 'GetSpend',
      '2': '.till.payment.v1.GetSpendRequest',
      '3': '.till.payment.v1.Spend',
      '4': {}
    },
    {
      '1': 'CaptureSpend',
      '2': '.till.payment.v1.CaptureSpendRequest',
      '3': '.till.payment.v1.Spend',
      '4': {}
    },
    {
      '1': 'ReleaseSpend',
      '2': '.till.payment.v1.ReleaseSpendRequest',
      '3': '.till.payment.v1.Spend',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use creditServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    CreditServiceBase$messageJson = {
  '.till.payment.v1.GetBalanceRequest': GetBalanceRequest$json,
  '.till.payment.v1.Balance': Balance$json,
  '.till.payment.v1.ListEntriesRequest': ListEntriesRequest$json,
  '.till.payment.v1.ListEntriesResponse': ListEntriesResponse$json,
  '.till.payment.v1.Entry': Entry$json,
  '.google.protobuf.Timestamp': $0.Timestamp$json,
  '.till.payment.v1.GrantCreditRequest': GrantCreditRequest$json,
  '.till.payment.v1.SpendCreditRequest': SpendCreditRequest$json,
  '.google.protobuf.Duration': $1.Duration$json,
  '.till.payment.v1.Spend': Spend$json,
  '.till.payment.v1.GetSpendRequest': GetSpendRequest$json,
  '.till.payment.v1.CaptureSpendRequest': CaptureSpendRequest$json,
  '.till.payment.v1.ReleaseSpendRequest': ReleaseSpendRequest$json,
};

/// Descriptor for `CreditService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List creditServiceDescriptor = $convert
    .base64Decode('Cg1DcmVkaXRTZXJ2aWNlEocBCgpHZXRCYWxhbmNlEiIudGlsbC5wYXltZW50LnYxLkdldEJhbG'
        'FuY2VSZXF1ZXN0GhgudGlsbC5wYXltZW50LnYxLkJhbGFuY2UiO5r/GgCC0+STAjESLy92MS9j'
        'dXN0b21lcnMve2N1c3RvbWVyX2lkfS9iYWxhbmNlcy97Y3VycmVuY3l9Ep0BCgtMaXN0RW50cm'
        'llcxIjLnRpbGwucGF5bWVudC52MS5MaXN0RW50cmllc1JlcXVlc3QaJC50aWxsLnBheW1lbnQu'
        'djEuTGlzdEVudHJpZXNSZXNwb25zZSJDmv8aAILT5JMCORI3L3YxL2N1c3RvbWVycy97Y3VzdG'
        '9tZXJfaWR9L2JhbGFuY2VzL3tjdXJyZW5jeX0vZW50cmllcxKSAQoLR3JhbnRDcmVkaXQSIy50'
        'aWxsLnBheW1lbnQudjEuR3JhbnRDcmVkaXRSZXF1ZXN0GhgudGlsbC5wYXltZW50LnYxLkJhbG'
        'FuY2UiRJr/GgCC0+STAjoiNS92MS9jdXN0b21lcnMve2N1c3RvbWVyX2lkfS9iYWxhbmNlcy97'
        'Y3VycmVuY3l9OmdyYW50OgEqEpABCgtTcGVuZENyZWRpdBIjLnRpbGwucGF5bWVudC52MS5TcG'
        'VuZENyZWRpdFJlcXVlc3QaFi50aWxsLnBheW1lbnQudjEuU3BlbmQiRJr/GgCC0+STAjoiNS92'
        'MS9jdXN0b21lcnMve2N1c3RvbWVyX2lkfS9iYWxhbmNlcy97Y3VycmVuY3l9OnNwZW5kOgEqEm'
        'EKCEdldFNwZW5kEiAudGlsbC5wYXltZW50LnYxLkdldFNwZW5kUmVxdWVzdBoWLnRpbGwucGF5'
        'bWVudC52MS5TcGVuZCIbmv8aAILT5JMCERIPL3YxL3NwZW5kcy97aWR9EnQKDENhcHR1cmVTcG'
        'VuZBIkLnRpbGwucGF5bWVudC52MS5DYXB0dXJlU3BlbmRSZXF1ZXN0GhYudGlsbC5wYXltZW50'
        'LnYxLlNwZW5kIiaa/xoAgtPkkwIcIhcvdjEvc3BlbmRzL3tpZH06Y2FwdHVyZToBKhJ0CgxSZW'
        'xlYXNlU3BlbmQSJC50aWxsLnBheW1lbnQudjEuUmVsZWFzZVNwZW5kUmVxdWVzdBoWLnRpbGwu'
        'cGF5bWVudC52MS5TcGVuZCImmv8aAILT5JMCHCIXL3YxL3NwZW5kcy97aWR9OnJlbGVhc2U6AS'
        'o=');

const $core.Map<$core.String, $core.dynamic> SubscriptionServiceBase$json = {
  '1': 'SubscriptionService',
  '2': [
    {
      '1': 'ListPlans',
      '2': '.till.payment.v1.ListPlansRequest',
      '3': '.till.payment.v1.ListPlansResponse',
      '4': {}
    },
    {
      '1': 'CreateSubscription',
      '2': '.till.payment.v1.CreateSubscriptionRequest',
      '3': '.till.payment.v1.Subscription',
      '4': {}
    },
    {
      '1': 'GetSubscription',
      '2': '.till.payment.v1.GetSubscriptionRequest',
      '3': '.till.payment.v1.Subscription',
      '4': {}
    },
    {
      '1': 'ListSubscriptions',
      '2': '.till.payment.v1.ListSubscriptionsRequest',
      '3': '.till.payment.v1.ListSubscriptionsResponse',
      '4': {}
    },
    {
      '1': 'ChangeSubscription',
      '2': '.till.payment.v1.ChangeSubscriptionRequest',
      '3': '.till.payment.v1.Subscription',
      '4': {}
    },
    {
      '1': 'CancelSubscription',
      '2': '.till.payment.v1.CancelSubscriptionRequest',
      '3': '.till.payment.v1.Subscription',
      '4': {}
    },
    {
      '1': 'ResumeSubscription',
      '2': '.till.payment.v1.ResumeSubscriptionRequest',
      '3': '.till.payment.v1.Subscription',
      '4': {}
    },
    {
      '1': 'ListInvoices',
      '2': '.till.payment.v1.ListInvoicesRequest',
      '3': '.till.payment.v1.ListInvoicesResponse',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use subscriptionServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    SubscriptionServiceBase$messageJson = {
  '.till.payment.v1.ListPlansRequest': ListPlansRequest$json,
  '.till.payment.v1.ListPlansResponse': ListPlansResponse$json,
  '.till.payment.v1.Plan': Plan$json,
  '.till.payment.v1.CreateSubscriptionRequest': CreateSubscriptionRequest$json,
  '.till.payment.v1.CreateSubscriptionRequest.MetadataEntry':
      CreateSubscriptionRequest_MetadataEntry$json,
  '.till.payment.v1.Subscription': Subscription$json,
  '.till.payment.v1.Subscription.MetadataEntry': Subscription_MetadataEntry$json,
  '.google.protobuf.Timestamp': $0.Timestamp$json,
  '.till.payment.v1.GetSubscriptionRequest': GetSubscriptionRequest$json,
  '.till.payment.v1.ListSubscriptionsRequest': ListSubscriptionsRequest$json,
  '.till.payment.v1.ListSubscriptionsResponse': ListSubscriptionsResponse$json,
  '.till.payment.v1.ChangeSubscriptionRequest': ChangeSubscriptionRequest$json,
  '.till.payment.v1.CancelSubscriptionRequest': CancelSubscriptionRequest$json,
  '.till.payment.v1.ResumeSubscriptionRequest': ResumeSubscriptionRequest$json,
  '.till.payment.v1.ListInvoicesRequest': ListInvoicesRequest$json,
  '.till.payment.v1.ListInvoicesResponse': ListInvoicesResponse$json,
  '.till.payment.v1.Invoice': Invoice$json,
};

/// Descriptor for `SubscriptionService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List subscriptionServiceDescriptor = $convert
    .base64Decode('ChNTdWJzY3JpcHRpb25TZXJ2aWNlEmkKCUxpc3RQbGFucxIhLnRpbGwucGF5bWVudC52MS5MaX'
        'N0UGxhbnNSZXF1ZXN0GiIudGlsbC5wYXltZW50LnYxLkxpc3RQbGFuc1Jlc3BvbnNlIhWa/xoA'
        'gtPkkwILEgkvdjEvcGxhbnMSgQEKEkNyZWF0ZVN1YnNjcmlwdGlvbhIqLnRpbGwucGF5bWVudC'
        '52MS5DcmVhdGVTdWJzY3JpcHRpb25SZXF1ZXN0Gh0udGlsbC5wYXltZW50LnYxLlN1YnNjcmlw'
        'dGlvbiIgmv8aAILT5JMCFiIRL3YxL3N1YnNjcmlwdGlvbnM6ASoSfQoPR2V0U3Vic2NyaXB0aW'
        '9uEicudGlsbC5wYXltZW50LnYxLkdldFN1YnNjcmlwdGlvblJlcXVlc3QaHS50aWxsLnBheW1l'
        'bnQudjEuU3Vic2NyaXB0aW9uIiKa/xoAgtPkkwIYEhYvdjEvc3Vic2NyaXB0aW9ucy97aWR9Eo'
        'kBChFMaXN0U3Vic2NyaXB0aW9ucxIpLnRpbGwucGF5bWVudC52MS5MaXN0U3Vic2NyaXB0aW9u'
        'c1JlcXVlc3QaKi50aWxsLnBheW1lbnQudjEuTGlzdFN1YnNjcmlwdGlvbnNSZXNwb25zZSIdmv'
        '8aAILT5JMCExIRL3YxL3N1YnNjcmlwdGlvbnMSjQEKEkNoYW5nZVN1YnNjcmlwdGlvbhIqLnRp'
        'bGwucGF5bWVudC52MS5DaGFuZ2VTdWJzY3JpcHRpb25SZXF1ZXN0Gh0udGlsbC5wYXltZW50Ln'
        'YxLlN1YnNjcmlwdGlvbiIsmv8aAILT5JMCIiIdL3YxL3N1YnNjcmlwdGlvbnMve2lkfTpjaGFu'
        'Z2U6ASoSjQEKEkNhbmNlbFN1YnNjcmlwdGlvbhIqLnRpbGwucGF5bWVudC52MS5DYW5jZWxTdW'
        'JzY3JpcHRpb25SZXF1ZXN0Gh0udGlsbC5wYXltZW50LnYxLlN1YnNjcmlwdGlvbiIsmv8aAILT'
        '5JMCIiIdL3YxL3N1YnNjcmlwdGlvbnMve2lkfTpjYW5jZWw6ASoSjQEKElJlc3VtZVN1YnNjcm'
        'lwdGlvbhIqLnRpbGwucGF5bWVudC52MS5SZXN1bWVTdWJzY3JpcHRpb25SZXF1ZXN0Gh0udGls'
        'bC5wYXltZW50LnYxLlN1YnNjcmlwdGlvbiIsmv8aAILT5JMCIiIdL3YxL3N1YnNjcmlwdGlvbn'
        'Mve2lkfTpyZXN1bWU6ASoSlQEKDExpc3RJbnZvaWNlcxIkLnRpbGwucGF5bWVudC52MS5MaXN0'
        'SW52b2ljZXNSZXF1ZXN0GiUudGlsbC5wYXltZW50LnYxLkxpc3RJbnZvaWNlc1Jlc3BvbnNlIj'
        'ia/xoAgtPkkwIuEiwvdjEvc3Vic2NyaXB0aW9ucy97c3Vic2NyaXB0aW9uX2lkfS9pbnZvaWNl'
        'cw==');

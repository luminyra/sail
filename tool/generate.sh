#!/bin/sh
# Generates the Dart bindings of lark's, till's, bell's, crate's and murmur's
# protocols into packages/sail/lib/src/proto from their .proto files. LARK_API,
# TILL_API, BELL_API, CRATE_API and MURMUR_API name the services' api
# directories, such as ../lark/api in the Luminyra workspace, and TRANS_PROTO
# trans's proto directory, ../trans/proto. ward's and mast's edge API are plain
# JSON in sail, without bindings. Needs protoc, buf (for googleapis) and
# protoc-gen-dart: dart pub global activate protoc_plugin.
set -eu

root=$(cd "$(dirname "$0")/.." && pwd)
lark=${LARK_API:-$root/../lark/api}
till=${TILL_API:-$root/../till/api}
bell=${BELL_API:-$root/../bell/api}
crate=${CRATE_API:-$root/../crate/api}
murmur=${MURMUR_API:-$root/../murmur/api}
trans=${TRANS_PROTO:-$root/../trans/proto}
out=$root/packages/sail/lib/src/proto
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

buf export buf.build/googleapis/googleapis --path google/api -o "$work"
cp -R "$lark/proto/." "$work/"
cp -R "$till/proto/." "$work/"
cp -R "$bell/proto/." "$work/"
cp -R "$crate/proto/." "$work/"
cp -R "$murmur/proto/." "$work/"
mkdir -p "$work/trans/v1"
cp "$trans/trans/v1/access.proto" "$work/trans/v1/"
protoc_include=$(dirname "$(command -v protoc)")/../include
if [ ! -d "$protoc_include/google/protobuf" ]; then protoc_include=$(dirname "$(mise which protoc)")/../include; fi
mkdir -p "$work/google/protobuf"
cp "$protoc_include/google/protobuf/timestamp.proto" "$protoc_include/google/protobuf/duration.proto" \
  "$protoc_include/google/protobuf/descriptor.proto" "$work/google/protobuf/"

rm -rf "$out"
mkdir -p "$out"
PATH="$PATH:${PUB_CACHE:-$HOME/.pub-cache}/bin" "${PROTOC:-protoc}" -I "$work" \
  --dart_out="$out" \
  "$work/lark/chat/v1/resources.proto" \
  "$work/lark/chat/v1/socket.proto" \
  "$work/lark/chat/v1/chat.proto" \
  "$work/till/payment/v1/payment.proto" \
  "$work/bell/v1/resources.proto" \
  "$work/bell/v1/bell.proto" \
  "$work/crate/v1/resources.proto" \
  "$work/crate/v1/crate.proto" \
  "$work/murmur/v1/resources.proto" \
  "$work/murmur/v1/feed.proto"
find "$out" -name "*.pbserver.dart" -delete

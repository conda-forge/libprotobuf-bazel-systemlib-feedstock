#!/bin/bash

set -euxo pipefail

mkdir -p ${PREFIX}/share/bazel/systemlibs
cp -ap ${RECIPE_DIR}/protobuf ${PREFIX}/share/bazel/systemlibs/
cp -ap ${SRC_DIR}/protobuf_version.bzl ${PREFIX}/share/bazel/systemlibs/protobuf/
sed -i "s:PROTOC_VERSION:${PKG_VERSION}:" ${PREFIX}/share/bazel/systemlibs/protobuf/MODULE.bazel


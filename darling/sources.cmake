# Copyright (C) 2026 Lubos Dolezel
#
# The part of TinyUSDZ (the lightusd "next" core: layers, stage, the usda/usdc/usdz readers and the geometry schemas) that
# Darling's ModelIO needs to read USD files. This is the source list of the upstream lightusd_core_c and lightusd_next
# libraries, so that Darling can compile it with its own toolchain, without upstream's CMake and without downloading
# anything. Paths are relative to the root of this repository.
#
# TINYUSDZ_C_SOURCES       C sources
# TINYUSDZ_CXX_SOURCES     C++ sources
# TINYUSDZ_INCLUDE_DIRS    include directories
# TINYUSDZ_DEFINITIONS     preprocessor definitions
# TINYUSDZ_CXX_FORCED_INCLUDE  a header every C++ file needs first: upstream gets it from a precompiled header

set(_tinyusdz_root "${CMAKE_CURRENT_LIST_DIR}/..")

set(TINYUSDZ_C_SOURCES
	${_tinyusdz_root}/src/lz4/lz4.c
	${_tinyusdz_root}/src/next/c/array-parser.c
	${_tinyusdz_root}/src/next/c/chunks.c
	${_tinyusdz_root}/src/next/c/crate-blob.c
	${_tinyusdz_root}/src/next/c/crate-delta-encode.c
	${_tinyusdz_root}/src/next/c/crate-int.c
	${_tinyusdz_root}/src/next/c/crate-typeid.c
	${_tinyusdz_root}/src/next/c/decimal.c
	${_tinyusdz_root}/src/next/c/descriptor.c
	${_tinyusdz_root}/src/next/c/generated-schema-tables.c
	${_tinyusdz_root}/src/next/c/half.c
	${_tinyusdz_root}/src/next/c/identifier.c
	${_tinyusdz_root}/src/next/c/interpolation.c
	${_tinyusdz_root}/src/next/c/lexer.c
	${_tinyusdz_root}/src/next/c/mat4.c
	${_tinyusdz_root}/src/next/c/path-expr.c
	${_tinyusdz_root}/src/next/c/path.c
	${_tinyusdz_root}/src/next/c/simd-scan.c
	${_tinyusdz_root}/src/next/c/spline.c
	${_tinyusdz_root}/src/next/c/storage.c
	${_tinyusdz_root}/src/next/c/strfmt.c
	${_tinyusdz_root}/src/next/c/string-index.c
	${_tinyusdz_root}/src/next/c/type-names.c
	${_tinyusdz_root}/src/next/c/usda-string.c
	${_tinyusdz_root}/src/next/c/validation-tables.c
	${_tinyusdz_root}/src/next/c/value-storage.c
	${_tinyusdz_root}/src/next/c/value.c
	${_tinyusdz_root}/src/unicode-xid-c.c
)

set(TINYUSDZ_CXX_SOURCES
	${_tinyusdz_root}/src/core/color-transform.cc
	${_tinyusdz_root}/src/core/host-services.cc
	${_tinyusdz_root}/src/core/logger.cc
	${_tinyusdz_root}/src/core/minijson.cc
	${_tinyusdz_root}/src/core/mtlx-dom.cc
	${_tinyusdz_root}/src/external/zmij/zmij.cc
	${_tinyusdz_root}/src/mtlx-xml-parser.cc
	${_tinyusdz_root}/src/mtlx-xml-tokenizer.cc
	${_tinyusdz_root}/src/next/composition/composition-merge-helpers.cc
	${_tinyusdz_root}/src/next/composition/composition-merge.cc
	${_tinyusdz_root}/src/next/composition/composition-variants.cc
	${_tinyusdz_root}/src/next/composition/composition.cc
	${_tinyusdz_root}/src/next/composition/expression-variables.cc
	${_tinyusdz_root}/src/next/core/string-index.cc
	${_tinyusdz_root}/src/next/crate/crate-data-source.cc
	${_tinyusdz_root}/src/next/crate/crate-format.cc
	${_tinyusdz_root}/src/next/crate/crate-reader-api.cc
	${_tinyusdz_root}/src/next/crate/crate-reader-arrays.cc
	${_tinyusdz_root}/src/next/crate/crate-reader-decode.cc
	${_tinyusdz_root}/src/next/crate/crate-reader-prim.cc
	${_tinyusdz_root}/src/next/crate/crate-reader-properties.cc
	${_tinyusdz_root}/src/next/crate/crate-reader-sections.cc
	${_tinyusdz_root}/src/next/crate/crate-reader-stage-meta.cc
	${_tinyusdz_root}/src/next/crate/crate-reader-stage.cc
	${_tinyusdz_root}/src/next/crate/crate-reader-unpack.cc
	${_tinyusdz_root}/src/next/crate/crate-reader-vectors.cc
	${_tinyusdz_root}/src/next/crate/crate-reader.cc
	${_tinyusdz_root}/src/next/crate/crate-writer-types.cc
	${_tinyusdz_root}/src/next/crate/crate-writer.cc
	${_tinyusdz_root}/src/next/crate/variant-holders.cc
	${_tinyusdz_root}/src/next/diff/layer-diff-output.cc
	${_tinyusdz_root}/src/next/diff/layer-diff-value.cc
	${_tinyusdz_root}/src/next/diff/layer-diff.cc
	${_tinyusdz_root}/src/next/eval/attribute-eval.cc
	${_tinyusdz_root}/src/next/eval/property-trace.cc
	${_tinyusdz_root}/src/next/eval/value-clip.cc
	${_tinyusdz_root}/src/next/eval/xform-eval.cc
	${_tinyusdz_root}/src/next/execution.cc
	${_tinyusdz_root}/src/next/format-detect.cc
	${_tinyusdz_root}/src/next/layer/array-edit.cc
	${_tinyusdz_root}/src/next/layer/asset-anchor.cc
	${_tinyusdz_root}/src/next/layer/layer.cc
	${_tinyusdz_root}/src/next/layer/prim-spec-storage.cc
	${_tinyusdz_root}/src/next/layer/prim-spec.cc
	${_tinyusdz_root}/src/next/layer/property-index.cc
	${_tinyusdz_root}/src/next/lightusd-next.cc
	${_tinyusdz_root}/src/next/parser/ascii-parser-metadata.cc
	${_tinyusdz_root}/src/next/parser/ascii-parser-prim.cc
	${_tinyusdz_root}/src/next/parser/ascii-parser-timesamples.cc
	${_tinyusdz_root}/src/next/parser/ascii-parser-utils.cc
	${_tinyusdz_root}/src/next/parser/ascii-parser-variants.cc
	${_tinyusdz_root}/src/next/parser/ascii-parser.cc
	${_tinyusdz_root}/src/next/parser/lexer.cc
	${_tinyusdz_root}/src/next/parser/simd-scan.cc
	${_tinyusdz_root}/src/next/parser/value-parser-types.cc
	${_tinyusdz_root}/src/next/parser/value-parser.cc
	${_tinyusdz_root}/src/next/pcp/batched-compose.cc
	${_tinyusdz_root}/src/next/pcp/cache-arcs-process.cc
	${_tinyusdz_root}/src/next/pcp/cache-arcs.cc
	${_tinyusdz_root}/src/next/pcp/cache-layers.cc
	${_tinyusdz_root}/src/next/pcp/cache-opinions.cc
	${_tinyusdz_root}/src/next/pcp/cache-relocates.cc
	${_tinyusdz_root}/src/next/pcp/cache-storage.cc
	${_tinyusdz_root}/src/next/pcp/cache.cc
	${_tinyusdz_root}/src/next/pcp/layer-registry-load.cc
	${_tinyusdz_root}/src/next/pcp/layer-registry.cc
	${_tinyusdz_root}/src/next/pcp/load-rules.cc
	${_tinyusdz_root}/src/next/pipeline/flatten.cc
	${_tinyusdz_root}/src/next/prim/path.cc
	${_tinyusdz_root}/src/next/reader/usda-reader.cc
	${_tinyusdz_root}/src/next/reader/usdc-reader.cc
	${_tinyusdz_root}/src/next/reader/usdz-reader.cc
	${_tinyusdz_root}/src/next/resolver/asset-resolver.cc
	${_tinyusdz_root}/src/next/resolver/dependency-report.cc
	${_tinyusdz_root}/src/next/schema/color-space.cc
	${_tinyusdz_root}/src/next/schema/geom-mesh.cc
	${_tinyusdz_root}/src/next/schema/geom-point-instancer.cc
	${_tinyusdz_root}/src/next/schema/geom-xform.cc
	${_tinyusdz_root}/src/next/schema/physics-api.cc
	${_tinyusdz_root}/src/next/schema/physics-collision.cc
	${_tinyusdz_root}/src/next/schema/physics-joint.cc
	${_tinyusdz_root}/src/next/schema/physics-query.cc
	${_tinyusdz_root}/src/next/schema/physics-scene.cc
	${_tinyusdz_root}/src/next/schema/schema-registry.cc
	${_tinyusdz_root}/src/next/schema/usd-ar.cc
	${_tinyusdz_root}/src/next/schema/usd-geom-camera.cc
	${_tinyusdz_root}/src/next/schema/usd-geom-model.cc
	${_tinyusdz_root}/src/next/schema/usd-lux.cc
	${_tinyusdz_root}/src/next/schema/usd-media.cc
	${_tinyusdz_root}/src/next/schema/usd-mtlx.cc
	${_tinyusdz_root}/src/next/schema/usd-render.cc
	${_tinyusdz_root}/src/next/schema/usd-semantics.cc
	${_tinyusdz_root}/src/next/schema/usd-shade.cc
	${_tinyusdz_root}/src/next/schema/usd-skel.cc
	${_tinyusdz_root}/src/next/schema/usd-vol.cc
	${_tinyusdz_root}/src/next/stage/change-set-diff.cc
	${_tinyusdz_root}/src/next/stage/change-set.cc
	${_tinyusdz_root}/src/next/stage/stage-session.cc
	${_tinyusdz_root}/src/next/stage/stage.cc
	${_tinyusdz_root}/src/next/types/interpolation.cc
	${_tinyusdz_root}/src/next/types/spline.cc
	${_tinyusdz_root}/src/next/types/type-info.cc
	${_tinyusdz_root}/src/next/types/value-constructors.cc
	${_tinyusdz_root}/src/next/types/value-dict.cc
	${_tinyusdz_root}/src/next/types/value-readers.cc
	${_tinyusdz_root}/src/next/types/value-view.cc
	${_tinyusdz_root}/src/next/types/value.cc
	${_tinyusdz_root}/src/next/writer/dtoa.cc
	${_tinyusdz_root}/src/next/writer/escape-string.cc
	${_tinyusdz_root}/src/next/writer/prim-printer.cc
	${_tinyusdz_root}/src/next/writer/usda-writer-print.cc
	${_tinyusdz_root}/src/next/writer/usda-writer.cc
	${_tinyusdz_root}/src/next/writer/usdc-writer.cc
	${_tinyusdz_root}/src/next/writer/usdz-writer.cc
	${_tinyusdz_root}/src/next/writer/value-printer.cc
)

set(TINYUSDZ_INCLUDE_DIRS
	${_tinyusdz_root}/src
	${_tinyusdz_root}/src/lz4
)

set(TINYUSDZ_DEFINITIONS
	LIGHTUSD_NEXT_PIPELINE_PCP_COMPOSE
	# no runtime CPU dispatch: Darling's compiler runtime has no __cpu_model
	LIGHTUSD_DISABLE_SIMD
)

set(TINYUSDZ_CXX_FORCED_INCLUDE ${_tinyusdz_root}/src/next/pch.hh)

unset(_tinyusdz_root)

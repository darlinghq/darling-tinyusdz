# TinyUSDZ for Darling

This is TinyUSDZ (lighttransport/tinyusdz, tag v1.0.0), unchanged, plus `darling/sources.cmake`. The history of the
upstream repository is the history of this one: branch `main` is upstream, `master` has Darling's commit on top.

Darling's ModelIO uses it to read `.usd`, `.usda`, `.usdc` and `.usdz` files. `darling/sources.cmake` lists the sources
of the upstream `lightusd_core_c` and `lightusd_next` libraries, so that Darling compiles them itself. Nothing is
downloaded and the rest of the repository (examples, viewers, tools, Python bindings, texture and audio code) is not built.

Licences of what is compiled: TinyUSDZ itself is Apache-2.0. The files it compiles include LZ4 (BSD-2-Clause), zmij and
the unicode-xid tables (MIT), and, through headers, fast_float (Apache-2.0 / BSL-1.0 / MIT), dragonbox
(BSL-1.0 / Apache-2.0 with LLVM exception), xxHash (BSD-2-Clause) and ghc::filesystem (MIT). All are compatible with the
GPLv3. The full list for the whole repository is in `LICENSE.3rdparty`.

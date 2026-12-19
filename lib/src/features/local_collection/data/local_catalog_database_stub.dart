// Copyright (c) 2026 Contributors to the Suwayomi project
//
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.

import 'package:drift/drift.dart';

/// The local iOS catalogue is intentionally unavailable on web and other
/// non-IO platforms. Keeping the native executor out of this import graph
/// lets the Server collection build and run in a browser.
QueryExecutor createLocalCatalogExecutor(String path) =>
    throw UnsupportedError('The local catalogue is not supported on this platform.');

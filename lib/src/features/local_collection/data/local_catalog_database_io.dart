// Copyright (c) 2026 Contributors to the Suwayomi project
//
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.

import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';

QueryExecutor createLocalCatalogExecutor(String path) =>
    NativeDatabase.createInBackground(
      File(path),
      // Background sync runs in its own isolate: wait for its lock instead
      // of failing a commit.
      setup: (database) => database.execute('PRAGMA busy_timeout = 10000'),
    );

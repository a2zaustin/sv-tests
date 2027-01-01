#!/usr/bin/env python3
# -*- coding: utf-8 -*-
#
# Copyright (C) 2020 The SymbiFlow Authors.
#
# Use of this source code is governed by a ISC-style
# license that can be found in the LICENSE file or at
# https://opensource.org/licenses/ISC
#
# SPDX-License-Identifier: ISC

import json
import os

from BaseRunner import BaseRunner


class lazyverilog(BaseRunner):
    """Checks names and types, but does not build the instance hierarchy"""
    def __init__(self):
        super().__init__(
            "lazyverilog", "lazyverilog-lint", {"parsing", "elaboration"})

        self.submodule = "third_party/tools/lazyverilog"
        self.url = f"https://github.com/lazyverilog/LazyVerilog/tree/{self.get_commit()}"

    def prepare_run_cb(self, tmp_dir, params):
        # It takes macros only from its configuration. The index of the files
        # goes next to that, so no run finds the one of another.
        with open(os.path.join(tmp_dir, 'lazyverilog.toml'), 'w') as f:
            f.write(f"[design]\ndefine = {json.dumps(params['defines'])}\n")

        filelist = os.path.join(tmp_dir, 'files.f')
        with open(filelist, 'w') as f:
            for incdir in params['incdirs']:
                f.write(f'+incdir+{incdir}\n')
            for name in params['files']:
                f.write(f'{name}\n')

        # The linter on its own does not report syntax errors.
        self.cmd = [self.executable, '--compile-only', '-f', filelist]

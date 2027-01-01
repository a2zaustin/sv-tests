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

import os

from BaseRunner import BaseRunner


class astli(BaseRunner):
    def __init__(self):
        super().__init__("astli", "astli", {"parsing", "elaboration"})

        self.submodule = "third_party/tools/astli"
        self.url = f"https://github.com/fischeti/astli/tree/{self.get_commit()}"

    def prepare_run_cb(self, tmp_dir, params):
        filelist = os.path.join(tmp_dir, 'files.f')
        with open(filelist, 'w') as f:
            f.write('\n'.join(params['files']) + '\n')

        if params['mode'] == 'parsing':
            # Without --quiet it prints the syntax tree.
            self.cmd = [self.executable, 'parse', '--expand', '--quiet']
        else:
            # Only a filelist can be a single compilation unit, and only a
            # named top is elaborated.
            self.cmd = [self.executable, 'check', '--single-unit']
            top = self.get_top_module_or_guess(params)
            if top:
                self.cmd += ['--top', top]

        self.cmd += ['--diag', 'short', '--offline']

        for incdir in params['incdirs']:
            self.cmd += ['-I', incdir]

        for define in params['defines']:
            self.cmd += ['-D', define]

        self.cmd += ['-f', filelist]

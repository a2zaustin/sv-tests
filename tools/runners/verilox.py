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

from BaseRunner import BaseRunner


class verilox(BaseRunner):
    """Skips verification code, such as classes, with only a warning"""
    def __init__(self):
        super().__init__(
            "verilox", "verilox", {"preprocessing", "parsing", "elaboration"})

        self.submodule = "third_party/tools/verilox"
        self.url = f"https://github.com/ranaumarnadeem/verilox/tree/{self.get_commit()}"

    def prepare_run_cb(self, tmp_dir, params):
        mode = params['mode']

        self.cmd = [
            self.executable, {
                'preprocessing': 'preprocess',
                'parsing': 'parse',
                'elaboration': 'elab'
            }[mode]
        ]

        if mode == 'elaboration' and params['top_module']:
            self.cmd += ['--top', params['top_module']]

        for incdir in params['incdirs']:
            self.cmd += ['-I', incdir]

        for define in params['defines']:
            self.cmd += ['-D', define]

        self.cmd += params['files']

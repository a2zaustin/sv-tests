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

import shlex

from BaseRunner import BaseRunner


class Xezim(BaseRunner):
    def __init__(self):
        super().__init__(
            "xezim", "xezim",
            {"preprocessing", "parsing", "elaboration", "simulation"})

        self.submodule = "third_party/tools/xezim"
        self.url = f"https://github.com/aionhw/xezim/tree/{self.get_commit()}"

    def prepare_run_cb(self, tmp_dir, params):
        mode = params['mode']

        self.cmd = [
            self.executable, {
                'preprocessing': '--preprocess',
                'parsing': '--parse',
                'elaboration': '--compile',
                'simulation': '--simulate'
            }[mode], '--sv2017', '--no-cache'
        ]

        if mode == 'simulation':
            # Without it, PATHPULSE$ (§30.7) has no effect.
            self.cmd.append('+pathpulse')

        for top in params['top_module'].split():
            self.cmd += ['-s', top]

        for incdir in params['incdirs']:
            self.cmd += ['-I', incdir]

        for define in params['defines']:
            self.cmd += ['-D', define]

        self.cmd += shlex.split(params.get('runner_xezim_flags', ''))
        self.cmd += params['files']

        if mode == 'simulation' and params['simvariants']:
            # One run for each argument; all of them have to succeed.
            command = shlex.join(self.cmd)
            runs = [
                f'{command} {shlex.quote(variant)}'
                for variant in params['simvariants']
            ]
            self.cmd = ['sh', '-c', ' && '.join(runs)]

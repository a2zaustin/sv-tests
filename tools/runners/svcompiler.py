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
import shlex
import subprocess

from BaseRunner import BaseRunner


class svcompiler(BaseRunner):
    def __init__(self):
        super().__init__(
            "svcompiler", "svcompiler",
            {"preprocessing", "parsing", "elaboration"})

        self.submodule = "third_party/tools/svcompiler"
        self.url = f"https://github.com/a2zaustin/sv-compiler/tree/{self.get_commit()}"

    def prepare_run_cb(self, tmp_dir, params):
        mode = params['mode']

        command = {
            'preprocessing': 'preprocess',
            'parsing': 'parse',
            'elaboration': 'elaborate'
        }[mode]
        self.cmd = [self.executable, command]

        if mode == 'elaboration':
            # Only report problems, without printing the hierarchy.
            self.cmd.append('--quiet')
            # Both Accellera libraries use severity in the default for
            # verbosity, outside the enclosing-scope rule of IEEE 1800 §13.5.3.
            if {'uvm', 'uvm-1.2'}.intersection(params['tags'].split()):
                # Older pins accepted this extension without an option.
                option = '--allow-formal-default-references'
                help_text = subprocess.check_output(
                    [self.executable, '--help'], text=True)
                if option in help_text:
                    self.cmd.append(option)

        if mode != 'preprocessing':
            # Many tests start with the same UVM package.
            cache = os.path.join(os.environ['OUT_DIR'], 'cache', 'svcompiler')
            self.cmd += ['--cache', os.path.abspath(cache)]

        top = params['top_module'].strip()
        if mode == 'elaboration' and top:
            self.cmd += ['--top', top]

        for incdir in params['incdirs']:
            self.cmd += ['-I', incdir]

        for define in params['defines']:
            self.cmd += ['-D', define]

        self.cmd += shlex.split(params.get('runner_svcompiler_flags', ''))

        self.cmd += params['files']

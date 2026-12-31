// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2010


/*
:name: exit_outside_program
:description: $exit called outside a program is ignored
:tags: 24.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int after_exit = 0;
  int other = 0;

  initial begin
    #5 $exit;
    #1 after_exit = 1;
  end

  initial #10 other = 1;

  final $display(":assert: ((%0d == 1) and (%0d == 1))", after_exit, other);
endmodule

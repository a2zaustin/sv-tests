// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1923


/*
:name: exit_one_program
:description: $exit ends only the program that calls it
:tags: 24.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
program p1;
  int after_exit = 0;
  int other = 0;

  initial begin
    #5 $exit;
    after_exit = 1;
  end

  initial #7 other = 1;

  final $display(":assert: ((%0d == 0) and (%0d == 0))", after_exit, other);
endprogram

program p2;
  int done = 0;

  initial #10 done = 1;

  final $display(":assert: (%0d == 1)", done);
endprogram

module top;
  p1 a();
  p2 b();
endmodule

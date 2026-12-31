// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/379


/*
:name: for_variable_scope
:description: a for loop variable is local to the loop, also if the loop body waits
:tags: 12.7.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int i = 5;
  int seen;

  initial begin
    for (int i = 0; i < 2; i++) #1;
    seen = i;
    i = 7;
    $display(":assert: (%0d == 5)", seen);
    $display(":assert: (%0d == 7)", top.i);
  end
endmodule

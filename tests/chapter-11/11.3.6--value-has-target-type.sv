// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2026
// Based on https://github.com/aionhw/xezim/issues/1872


/*
:name: assign_in_expr_value_has_target_type
:description: assignment within an expression returns the value converted to the target type
:tags: 11.3.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic [3:0] n;
  bit [7:0] two;
  logic [7:0] u, r1, r2;
  logic less;
  int i;
  real x, r3, r4;

  initial begin
    r1 = (n = 8'hab);
    r2 = (two = 8'h5x);
    less = ((u = -1) < 0);
    r3 = (i = 2.7);
    r4 = ((x = 5) / 2);
    $display(":assert: ('%h' == '0b')", r1);
    $display(":assert: ('%h' == '50')", r2);
    $display(":assert: ('%b' == '0')", less);
    $display(":assert: (%0.1f == 3.0)", r3);
    $display(":assert: (%0.1f == 2.5)", r4);
  end
endmodule

// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_strength_highz.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: gate_highz_strength
:description: a gate with a highz strength outputs z in place of that value
:tags: 28.3.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic a, b;
  wire o1, o2;

  nor (highz1, strong0) g1 (o1, a, b);
  nand (highz0, weak1) g2 (o2, a, b);

  initial begin
    a = 0; b = 0;
    #1;
    $display(":assert: ('%b' == 'z')", o1);
    $display(":assert: ('%v' == 'We1')", o2);
    a = 1; b = 1;
    #1;
    $display(":assert: ('%v' == 'St0')", o1);
    $display(":assert: ('%b' == 'z')", o2);
  end
endmodule

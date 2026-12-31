// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_strength_buf_not.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: pullup_pulldown
:description: strength of pullup and pulldown sources, and drivers that override them
:tags: 28.10
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module driver(inout [3:0] b);
  logic [3:0] v = 4'b1010;
  // the gates in this module meet the pullups of the parent
  buf (strong0, pull1) g0 (b[0], v[0]);
  buf (strong0, pull1) g1 (b[1], v[1]);
  not (strong0, pull1) g2 (b[2], v[2]);
  not (strong0, pull1) g3 (b[3], v[3]);
endmodule

module top;
  wire a, b, c;
  wire [3:0] bus;

  pullup p1 (a);
  pulldown (strong0) p2 (b);
  pullup p3 (c);
  pulldown p4 (c);
  pullup p5[3:0] (bus);
  driver u (bus);

  initial begin
    #1;
    $display(":assert: ('%v' == 'Pu1')", a);
    $display(":assert: ('%v' == 'St0')", b);
    $display(":assert: ('%v' == 'PuX')", c);
    $display(":assert: ('%b' == '0110')", bus);
  end
endmodule

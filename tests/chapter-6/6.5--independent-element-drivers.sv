// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1638
// Based on https://github.com/aionhw/xezim-core/issues/306


/*
:name: independent_element_drivers
:description: members and elements of one variable can each have their own driver
:tags: 6.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module inverter (input logic i, output logic o);
  assign o = ~i;
endmodule

module top;
  struct { logic [3:0] a; logic [3:0] b; logic [3:0] c; } s;
  logic v [2];
  logic [3:0] src = 4'h5;

  // every independent element has exactly one kind of driver
  assign s.a = src;
  always_comb s.b = src + 4'd1;
  initial s.c = 4'hc;

  for (genvar g = 0; g < 2; g++) begin : gen
    inverter u (.i(src[g]), .o(v[g]));
  end

  initial begin
    #1;
    $display(":assert: ('%h%h%h' == '56c')", s.a, s.b, s.c);
    $display(":assert: ('%b%b' == '01')", v[0], v[1]);
  end
endmodule

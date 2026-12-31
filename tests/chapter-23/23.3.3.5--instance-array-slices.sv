// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/342
// Based on https://github.com/aionhw/xezim-core/issues/619
// Based on https://github.com/aionhw/xezim/issues/3101


/*
:name: instance_array_slices
:description: splitting of vector connections across an array of instances
:tags: 23.3.3.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module sub(input logic [1:0] d, output logic [1:0] q);
  assign q = ~d;
endmodule

module top;
  logic [7:0] v;
  logic [1:0] hi, lo;
  wire [3:0] q1, q2, q3;

  // the right-hand index gets the least significant slice
  sub a[1:0](.d(v[7:4]), .q({hi, lo}));
  sub b[0:1](.d(v[7:4]), .q(q1));
  sub c[1:0](.d(~v[7:4]), .q(q2));
  sub e[1:0](.d(v[4 +: 4]), .q(q3));

  initial begin
    v = 8'b1001_0000;
    #1;
    $display(":assert: ((%0d == 2) and (%0d == 1))", a[1].d, a[0].d);
    $display(":assert: ((%0d == 1) and (%0d == 2))", hi, lo);
    $display(":assert: ((%0d == 2) and (%0d == 1))", b[0].d, b[1].d);
    $display(":assert: ('%b' == '0110')", q1);
    $display(":assert: ((%0d == 1) and (%0d == 2))", c[1].d, c[0].d);
    $display(":assert: ('%b' == '1001')", q2);
    $display(":assert: ((%0d == 2) and (%0d == 1))", e[1].d, e[0].d);
    $display(":assert: ('%b' == '0110')", q3);
  end
endmodule

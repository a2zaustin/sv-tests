// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1636
// Based on https://github.com/aionhw/xezim/issues/1319


/*
:name: real_to_integer_rounding
:description: real to integer conversion rounds to nearest with ties away from zero
:tags: 6.12.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  localparam int C0 = int'(0.49999999999999994);
  localparam int C1 = int'(2.5);
  localparam int C2 = int'(-2.5);
  localparam longint C3 = longint'(4503599627370497.0);

  real r = 0.49999999999999994;
  wire logic signed [63:0] w = longint'(r);
  int i;

  initial begin
    $display(":assert: (%0d == 0)", C0);
    $display(":assert: (%0d == 3)", C1);
    $display(":assert: (%0d == -3)", C2);
    $display(":assert: (%0d == 4503599627370497)", C3);
    #1;
    $display(":assert: (%0d == 0)", w);
    r = 2.5;
    i = r;
    #1;
    $display(":assert: (%0d == 3)", w);
    $display(":assert: (%0d == 3)", i);
    r = -2.5;
    i = r;
    #1;
    $display(":assert: (%0d == -3)", w);
    $display(":assert: (%0d == -3)", i);
  end
endmodule

// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/626


/*
:name: showcancelled
:description: showcancelled shows a cancelled negative pulse as x
:tags: 30.7.4.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input a, output yn, output ys);
  buf (yn, a);
  buf (ys, a);
  specify
    noshowcancelled yn;
    showcancelled ys;
    pulsestyle_ondetect ys;
    (a => yn) = (10, 4);
    (a => ys) = (10, 4);
  endspecify
endmodule

module top;
  logic a;
  wire yn, ys;
  int changes = 0;

  cell_t u (a, yn, ys);
  always @(yn) if ($time > 15) changes++;

  initial begin
    a = 0;
    // the rise would arrive at 30, the fall already at 26
    #20 a = 1;
    #2 a = 0;
    #2 $display(":assert: ('%b' == '0x')", {yn, ys});
    #4 $display(":assert: ('%b' == '0x')", {yn, ys});
    #4 $display(":assert: ('%b' == '00')", {yn, ys});
    $display(":assert: (%0d == 0)", changes);
  end
endmodule

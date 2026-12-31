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
:name: pulsestyle_ondetect
:description: on-detect shows the x of a pulse when it is detected, on-event at the output edge
:tags: 30.7.4.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input a, output ye, output yd);
  buf (ye, a);
  buf (yd, a);
  specify
    specparam PATHPULSE$ = (2, 8);
    pulsestyle_onevent ye;
    pulsestyle_ondetect yd;
    (a => ye) = 8;
    (a => yd) = 8;
  endspecify
endmodule

module top;
  logic a;
  wire ye, yd;

  cell_t u (a, ye, yd);

  initial begin
    a = 0;
    // rise at 20, fall at 24: x until 32, from 28 or from 24
    #20 a = 1;
    #3 $display(":assert: ('%b' == '00')", {ye, yd});
    #1 a = 0;
    #2 $display(":assert: ('%b' == '0x')", {ye, yd});
    #4 $display(":assert: ('%b' == 'xx')", {ye, yd});
    #4 $display(":assert: ('%b' == '00')", {ye, yd});
  end
endmodule

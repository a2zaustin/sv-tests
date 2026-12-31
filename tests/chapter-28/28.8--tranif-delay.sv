// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/772


/*
:name: tranif_delay
:description: turn-on and turn-off delays of a pass switch do not delay the data
:tags: 28.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic ctl, d;
  wire a, b;

  assign a = d;
  tranif1 #(5, 3) t (a, b, ctl);

  initial begin
    ctl = 0; d = 1;
    #20 ctl = 1;
    #4 $display(":assert: ('%b' == 'z')", b);
    #2 $display(":assert: ('%b' == '1')", b);
    #4 d = 0;
    #1 $display(":assert: ('%b' == '0')", b);
    #9 ctl = 0;
    #2 $display(":assert: ('%b' == '0')", b);
    #2 $display(":assert: ('%b' == 'z')", b);
  end
endmodule

// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1076


/*
:name: cont_assign_vector_delays
:description: rise, fall and turn-off delay selection for a vector net
:tags: 10.3.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic [3:0] d = 4'h3;
  wire  [3:0] w;
  assign #(2, 5, 9) w = d;

  initial begin
    // nonzero to zero: falling delay
    #20 d = 4'h0;
    #3 $display(":assert: ('%b' == '0011')", w);
    #3 $display(":assert: ('%b' == '0000')", w);
    // zero to nonzero: rising delay
    #14 d = 4'h5;
    #1 $display(":assert: ('%b' == '0000')", w);
    #2 $display(":assert: ('%b' == '0101')", w);
    // nonzero to another nonzero value: rising delay
    #17 d = 4'h9;
    #1 $display(":assert: ('%b' == '0101')", w);
    #2 $display(":assert: ('%b' == '1001')", w);
    // to z: turn-off delay
    #17 d = 4'bzzzz;
    #8 $display(":assert: ('%b' == '1001')", w);
    #2 $display(":assert: ('%b' == 'zzzz')", w);
    // to x: rising delay
    #10 d = 4'bxxxx;
    #1 $display(":assert: ('%b' == 'zzzz')", w);
    #2 $display(":assert: ('%b' == 'xxxx')", w);
  end
endmodule

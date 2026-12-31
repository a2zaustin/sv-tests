// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1873
// Based on https://github.com/aionhw/xezim/issues/2001


/*
:name: proc_assign_concat
:description: procedural continuous assignment to a concatenation of variables
:tags: 10.6.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic [3:0] hi, lo, src;

  initial begin
    src = 4'd3;
    assign {hi, lo} = src + 4'd1;
    #1 $display(":assert: ('%h%h' == '04')", hi, lo);
    // the sum is evaluated at the 8-bit width of the target
    src = 4'd15;
    #1 $display(":assert: ('%h%h' == '10')", hi, lo);
    deassign {hi, lo};
    src = 4'd7;
    #1 $display(":assert: ('%h%h' == '10')", hi, lo);
  end
endmodule

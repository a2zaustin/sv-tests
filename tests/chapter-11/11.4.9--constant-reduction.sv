// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2220


/*
:name: reduction_op_constant_operand
:description: reduction of constants as select index, select width and replication count
:tags: 11.4.9
:type: simulation elaboration parsing
*/
module top;
  logic [7:0] data = 8'b0000_0011;
  logic r_or, r_and, r_nor;
  logic [1:0] part, repl;
  assign r_or = data[|4'b0010];
  assign r_and = data[&4'b1111];
  assign r_nor = data[~|4'b0010];
  assign part = data[0 +: |4'b0010];
  assign repl = {|4'b0010{1'b1}};

  initial begin
    #1;
    $display(":assert: ('%b%b%b' == '111')", r_or, r_and, r_nor);
    $display(":assert: ('%b' == '01')", part);
    $display(":assert: ('%b' == '01')", repl);
  end
endmodule

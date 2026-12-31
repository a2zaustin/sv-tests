// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/086


/*
:name: udp_initial_value
:description: initial value of a sequential udp, from an initial statement and in the header
:tags: 29.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
primitive dff_stmt (q, clk, d);
  output q;
  reg q;
  input clk, d;
  initial q = 1'b1;
  table
    (01) 0 : ? : 0;
    (01) 1 : ? : 1;
    (?0) ? : ? : -;
    ?    * : ? : -;
  endtable
endprimitive

primitive dff_decl (output reg q = 1'b1, input clk, input d);
  table
    (01) 0 : ? : 0;
    (01) 1 : ? : 1;
    (?0) ? : ? : -;
    ?    * : ? : -;
  endtable
endprimitive

module top;
  logic clk, d;
  wire q1, q2;

  dff_stmt u1 (q1, clk, d);
  dff_decl u2 (q2, clk, d);

  initial begin
    #1 $display(":assert: ('%b' == '11')", {q1, q2});
    clk = 0;
    #1 d = 0;
    #1 $display(":assert: ('%b' == '11')", {q1, q2});
    clk = 1;
    #1 $display(":assert: ('%b' == '00')", {q1, q2});
  end
endmodule

// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/68


/*
:name: udp_output_reg_forms
:description: three ways to declare the reg output of a sequential udp
:tags: 29.3.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
primitive latch_body (q, d, en);
  output reg q;
  input d, en;
  table
    1 1 : ? : 1;
    0 1 : ? : 0;
    ? 0 : ? : -;
  endtable
endprimitive

primitive latch_separate (q, d, en);
  output q;
  reg q;
  input d;
  input en;
  table
    1 1 : ? : 1;
    0 1 : ? : 0;
    ? 0 : ? : -;
  endtable
endprimitive

primitive latch_header (output reg q, input d, en);
  table
    1 1 : ? : 1;
    0 1 : ? : 0;
    ? 0 : ? : -;
  endtable
endprimitive

module top;
  logic d, en;
  wire q1, q2, q3;

  latch_body u1 (q1, d, en);
  latch_separate u2 (q2, d, en);
  latch_header u3 (q3, d, en);

  initial begin
    d = 1; en = 1;
    #1 $display(":assert: ('%b' == '111')", {q1, q2, q3});
    en = 0;
    #1 d = 0;
    #1 $display(":assert: ('%b' == '111')", {q1, q2, q3});
    en = 1;
    #1 $display(":assert: ('%b' == '000')", {q1, q2, q3});
  end
endmodule

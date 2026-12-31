// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1158
// Based on https://github.com/aionhw/xezim/issues/384
// Based on https://github.com/aionhw/xezim/issues/2859


/*
:name: expression_unsigned_operand
:description: one unsigned operand makes the whole expression unsigned
:tags: 11.8.1
:type: simulation elaboration parsing
*/
package pkg;
  localparam bit [7:0] K = 8'h80;
endpackage

module top;
  typedef struct { bit [7:0] u; } rec_t;
  byte neg = -1;
  rec_t r = '{8'h80};
  logic signed [7:0] sh = -8'sd4;
  logic [15:0] acc = 16'h0000;
  logic signed [2:0] s3 = -3'sd3;
  logic [3:0] d = 4'd5;
  int m5 = -5;
  longint q;
  logic [15:0] w;
  logic [7:0] b;

  function automatic bit [7:0] id(input bit [7:0] v);
    return v;
  endfunction

  initial begin
    // the signed operand is zero-extended
    q = neg + pkg::K;
    $display(":assert: (%0d == 0x17f)", q);
    q = neg + id(8'h80);
    $display(":assert: (%0d == 0x17f)", q);
    q = neg + r.u;
    $display(":assert: (%0d == 0x17f)", q);
    w = acc + (sh >>> 1);
    $display(":assert: ('%h' == '007e')", w);
    // the results of inside and of a concatenation are unsigned
    b = (d inside {5, 7}) + s3;
    $display(":assert: ('%h' == '06')", b);
    q = {1{m5}};
    $display(":assert: (%0d == 4294967291)", q);
  end
endmodule

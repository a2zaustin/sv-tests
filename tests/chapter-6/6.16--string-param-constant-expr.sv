// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2272
// Based on https://github.com/aionhw/xezim-core/issues/836


/*
:name: string_param_constant_expr
:description: index and comparison of string parameters in constant expressions
:tags: 6.16
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module child #(parameter string A = "", parameter string B = "") (output int o);
  localparam byte SECOND = A[1];
  localparam bit GREATER = B > A;

  if (B > A) begin : gen
    assign o = 1;
  end else begin : gen
    assign o = 2;
  end

  initial begin
    $display(":assert: (%0d == 97)", SECOND);
    $display(":assert: (%0d == 1)", GREATER);
  end
endmodule

module top;
  int o;
  child #(.A("aa"), .B("b")) u (.o(o));

  initial begin
    #1;
    $display(":assert: (%0d == 1)", o);
  end
endmodule

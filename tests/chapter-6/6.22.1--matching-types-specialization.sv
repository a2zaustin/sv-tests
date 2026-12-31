// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/743
// Based on https://github.com/aionhw/xezim/issues/1638


/*
:name: matching_types_specialization
:description: matching types select the same class specialization
:tags: 6.22.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package pkg;
  typedef enum int {A, B, C} mode_e;
endpackage

class store #(type T = int);
  static int n;
endclass

module top;
  import pkg::*;
  typedef bit signed [7:0] my_byte_t;

  initial begin
    store#(pkg::mode_e)::n = 1;
    store#(byte)::n = 2;
    store#(logic [7:0])::n = 3;
    $display(":assert: (%0d == 1)", store#(mode_e)::n);
    $display(":assert: (%0d == 2)", store#(my_byte_t)::n);
    $display(":assert: (%0d == 3)", store#(reg [7:0])::n);
    // these types do not match any of the above
    $display(":assert: (%0d == 0)", store#(int)::n);
    $display(":assert: (%0d == 0)", store#(byte unsigned)::n);
  end
endmodule

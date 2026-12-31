// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/720


/*
:name: cast_type_parameter
:description: a cast to a type parameter uses the type bound by the instance
:tags: 6.24.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module child #(parameter type T = shortint) (output logic [15:0] a, output logic [15:0] b);
  localparam type NIBBLE = logic [3:0];
  logic [15:0] x = 16'h12b4;
  assign a = T'(x);
  assign b = NIBBLE'(x);
endmodule

module top;
  // unrelated types with the same names
  typedef logic [5:0] T;
  typedef logic [6:0] NIBBLE;
  logic [15:0] a0, b0, a1, b1;
  child u0 (a0, b0);
  child #(bit [7:0]) u1 (a1, b1);

  initial begin
    #1;
    $display(":assert: ('%h' == '12b4')", a0);
    $display(":assert: ('%h' == '0004')", b0);
    $display(":assert: ('%h' == '00b4')", a1);
    $display(":assert: ('%h' == '0004')", b1);
  end
endmodule

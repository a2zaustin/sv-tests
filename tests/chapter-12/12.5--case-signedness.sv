// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1355
// Based on https://github.com/aionhw/xezim/issues/2654


/*
:name: case_signedness
:description: case expressions are sign-extended only if all of them are signed
:tags: 12.5
:type: simulation elaboration parsing
*/
module top;
  logic signed [1:0] s;
  int all_signed, mixed, with_casez;

  initial begin
    s = 2'sb11;
    case (s)
      4'sb1111: all_signed = 1;
      default: all_signed = 2;
    endcase
    // one unsigned item makes every expression unsigned
    case (s)
      4'sb1111: mixed = 1;
      4'b0011: mixed = 2;
      default: mixed = 3;
    endcase
    casez (s)
      4'sb0011: with_casez = 1;
      default: with_casez = 2;
    endcase
    $display(":assert: (%0d == 1)", all_signed);
    $display(":assert: (%0d == 2)", mixed);
    $display(":assert: (%0d == 2)", with_casez);
  end
endmodule

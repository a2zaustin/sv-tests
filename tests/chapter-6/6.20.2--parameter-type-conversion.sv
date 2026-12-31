// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1788
// Based on https://github.com/aionhw/xezim/issues/1798


/*
:name: parameter_type_conversion
:description: a value parameter is converted to its declared type in modules and classes
:tags: 6.20.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module child #(
    parameter bit [3:0] V = 8'hf5,
    parameter byte B = 200,
    parameter int unsigned U = -1
) (output int v, output int b, output longint u);
  assign v = V;
  assign b = B;
  assign u = U;
endmodule

class params #(bit F = 0, byte B = 200, int N = 1);
  static function int width ();
    return $bits(F);
  endfunction
  static function int b ();
    return B;
  endfunction
  static function int n ();
    return N;
  endfunction
endclass

module top;
  int v0, b0, v1, b1;
  longint u0, u1;
  child c0 (v0, b0, u0);
  child #(.V(8'h2a), .B(255), .U(7)) c1 (v1, b1, u1);

  initial begin
    #1;
    $display(":assert: (%0d == 5)", v0);
    $display(":assert: (%0d == -56)", b0);
    $display(":assert: (%0d == 4294967295)", u0);
    $display(":assert: (%0d == 10)", v1);
    $display(":assert: (%0d == -1)", b1);
    $display(":assert: (%0d == 7)", u1);
    $display(":assert: (%0d == 1)", params#()::width());
    $display(":assert: (%0d == -56)", params#()::b());
    $display(":assert: (%0d == -5)", params#(.N(-5))::n());
    $display(":assert: (%0d == -1)", params#(.B(8'hff))::b());
  end
endmodule

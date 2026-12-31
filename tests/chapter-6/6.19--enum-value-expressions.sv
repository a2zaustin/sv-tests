// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2882
// Based on https://github.com/aionhw/xezim/issues/2881
// Based on https://github.com/aionhw/xezim-core/issues/839


/*
:name: enum_value_expressions
:description: enum member values from signed, cast and earlier member expressions
:tags: 6.19
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  parameter int BASE = 3;
  localparam int SIZE = 3;

  typedef enum longint {A0 = -4, A1} long_e;
  typedef enum logic signed [7:0] {B0 = 3'(6), B1} signed_e;
  // the cast to the base type discards no bits, so this is in range
  typedef enum logic [2:0] {C0 = SIZE'(4), C1} same_width_e;
  enum {D0 = BASE, D1 = D0 + 1, D2 = D0 * 10} v;

  initial begin
    $display(":assert: (%0d == -4)", A0);
    $display(":assert: (%0d == -3)", A1);
    $display(":assert: (%0d == -2)", B0);
    $display(":assert: (%0d == -1)", B1);
    $display(":assert: (%0d == 4)", C0);
    $display(":assert: (%0d == 5)", C1);
    $display(":assert: (%0d == 4)", D1);
    $display(":assert: (%0d == 30)", D2);
  end
endmodule

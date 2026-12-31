// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1105


/*
:name: random_18_12_no_arguments
:description: std::randomize() without arguments only checks its constraints
:tags: 18.12
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int x;
  int ok;

  initial begin
    x = 9;
    ok = std::randomize() with { x == 9; };
    $display(":assert: (%0d == 1)", ok);
    ok = std::randomize() with { x == 8; };
    $display(":assert: (%0d == 0)", ok);
    $display(":assert: (%0d == 9)", x);
  end
endmodule

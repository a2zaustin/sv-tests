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
:name: random_18_12_no_std_prefix
:description: scope randomize outside a class without the std:: prefix
:tags: 18.12
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit [7:0] x, z;
  int ok;

  function automatic int in_function(output int r);
    int v;
    in_function = randomize(v) with { v == 21; };
    r = v;
  endfunction

  int r;

  initial begin
    ok = randomize(x, z) with { x == 9; z == x + 1; };
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 9)", x);
    $display(":assert: (%0d == 10)", z);
    ok = in_function(r);
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 21)", r);
  end
endmodule

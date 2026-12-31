// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1058


/*
:name: j_urandom_seed_argument
:description: $urandom does not change its seed argument and repeats for the same seed
:tags: 18.13.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int seed = 12345;
  int unsigned a, b, c, d;

  initial begin
    a = $urandom(seed);
    b = $urandom();
    $display(":assert: (%0d == 12345)", seed);
    c = $urandom(seed);
    d = $urandom();
    $display(":assert: (%0d == %0d)", a, c);
    $display(":assert: (%0d == %0d)", b, d);
  end
endmodule

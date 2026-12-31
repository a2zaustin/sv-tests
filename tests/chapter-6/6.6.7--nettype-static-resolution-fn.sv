// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1483


/*
:name: nettype_static_resolution_fn
:description: a resolution function with static lifetime that preserves no state is legal
:tags: 6.6.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  function static real product (input real driver[]);
    product = 1.0;
    foreach (driver[i])
      product *= driver[i];
  endfunction

  nettype real product_net with product;
  product_net n;

  assign n = 2.0;
  assign n = 4.5;

  initial begin
    #1;
    $display(":assert: (%f == 9.0)", n);
  end
endmodule

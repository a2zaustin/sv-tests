// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1535
// Based on https://github.com/aionhw/xezim/issues/521
// Based on https://github.com/aionhw/xezim-core/issues/278


/*
:name: local_dimension_system_function
:description: system functions in the dimensions of block and function variables
:tags: 20.6 20.7 20.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module m #(parameter int P = 16) ();
  logic [7:0] mem [P];

  function automatic int f();
    logic [$clog2(P)-1:0] v;
    v = '1;
    return v;
  endfunction

  initial begin
    logic [$clog2($size(mem))-1:0] idx;
    logic [$bits(idx)+1:0] wide;
    idx = '1;
    wide = '1;
    $display(":assert: (%0d == %0d - 1)", idx, P);
    $display(":assert: (%0d == 4 * %0d - 1)", wide, P);
    $display(":assert: (%0d == %0d - 1)", f(), P);
  end
endmodule

module top;
  m u16();
  m #(.P(256)) u256();
endmodule

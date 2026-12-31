// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/387
// Based on https://github.com/aionhw/xezim-core/issues/389
// Based on https://github.com/aionhw/xezim-core/issues/560


/*
:name: localparam_block_scope
:description: a localparam of a block or function sizes later declarations and can be hidden
:tags: 6.20.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package pkg;
  function automatic logic [63:0] ones ();
    localparam int N = 40;
    bit [N-1:0] x = '1;
    return x;
  endfunction
endpackage

module top;
  int width, inner, outer;

  initial begin
    localparam int N = 5;
    logic [N-1:0] a;
    width = $bits(a);
    begin
      int N;
      N = 2;
      inner = N;
    end
    outer = N;
    $display(":assert: (%0d == 5)", width);
    $display(":assert: (%0d == 2)", inner);
    $display(":assert: (%0d == 5)", outer);
    $display(":assert: ('%h' == '000000ffffffffff')", pkg::ones());
  end
endmodule

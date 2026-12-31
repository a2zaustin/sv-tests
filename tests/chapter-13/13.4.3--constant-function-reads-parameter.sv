// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/821


/*
:name: constant_function_reads_parameter
:description: a constant function can read an element of a two-dimensional parameter
:tags: 13.4.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module child #(parameter int MAP [2][2] = '{'{0, 0}, '{0, 0}}) ();
  function automatic int element(int i, int k);
    return MAP[i][k];
  endfunction

  localparam int E = element(1, 0);
  logic [E-1:0] v;
  logic taken;

  if (E == 5) assign taken = 1'b1;
  else assign taken = 1'b0;

  initial begin
    #1;
    $display(":assert: (%0d == 5)", E);
    $display(":assert: (%0d == 5)", $bits(v));
    $display(":assert: (%0d == 1)", taken);
  end
endmodule

module top;
  child #(.MAP('{'{1, 3}, '{5, 2}})) u ();
endmodule

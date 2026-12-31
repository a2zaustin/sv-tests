// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/894
// Based on https://github.com/aionhw/xezim/issues/788
// Based on https://github.com/aionhw/xezim/issues/555


/*
:name: assignment_context_width
:description: typed parameters, return statements and arguments give their width to the expression
:tags: 10.8
:type: simulation elaboration parsing
*/
module top;
  localparam int A = (8'd128 + 8'd128) >> 8;
  // no declared type: the expression is self-determined
  localparam B = (8'd128 + 8'd128) >> 8;
  logic [A:0] v;
  logic [7:0] x = 8'd200, y = 8'd100;

  function automatic logic [8:0] add(input logic [7:0] p, input logic [7:0] q);
    return p + q;
  endfunction
  function automatic int id(input logic [8:0] p);
    return p;
  endfunction

  initial begin
    $display(":assert: (%0d == 1)", A);
    $display(":assert: (%0d == 0)", B);
    $display(":assert: (%0d == 2)", $bits(v));
    $display(":assert: (%0d == 300)", add(x, y));
    $display(":assert: (%0d == 300)", id(x + y));
  end
endmodule

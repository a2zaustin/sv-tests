// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/614
// Based on https://github.com/aionhw/xezim/issues/3088


/*
:name: type_op_variables
:description: the type operator applied to variables, parameters and unpacked arrays
:tags: 6.23
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  localparam logic [7:0] P = '1;
  int calls;

  function automatic logic [11:0] wide ();
    calls++;
    return '1;
  endfunction

  logic [7:0] v;
  bit [7:0] b;
  logic down [2:0];
  logic up [0:2];
  var type(P) p;
  var type(v) w;
  // the operand is not evaluated
  var type(wide()) x;

  initial begin
    $display(":assert: (%0d == 1)", type(v) == type(logic [7:0]));
    $display(":assert: (%0d == 0)", type(v) == type(logic [3:0]));
    $display(":assert: (%0d == 1)", type(v) != type(b));
    $display(":assert: (%0d == 1)", type(down) != type(up));
    $display(":assert: (%0d == 8)", $bits(p));
    $display(":assert: (%0d == 8)", $bits(w));
    $display(":assert: (%0d == 12)", $bits(x));
    $display(":assert: (%0d == 0)", calls);
  end
endmodule

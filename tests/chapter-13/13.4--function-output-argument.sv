// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c13_more.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: function_output_argument
:description: a function with an output argument can be called inside a procedural expression
:tags: 13.4
:type: simulation elaboration parsing
*/
module top;
  int r, twice;

  function automatic int split(input int a, output int b);
    b = a * 2;
    return a + 1;
  endfunction

  initial begin
    r = split(3, twice) + 10;
    $display(":assert: (%0d == 14)", r);
    $display(":assert: (%0d == 6)", twice);
  end
endmodule

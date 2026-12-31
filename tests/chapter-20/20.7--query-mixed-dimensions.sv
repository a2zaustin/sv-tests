// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c20_util.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: query_mixed_dimensions
:description: array query functions on packed and unpacked dimensions
:tags: 20.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic [7:0][3:0] a [2:5][1:0];
  int dyn [];
  string s;
  int dim;

  initial begin
    $display(":assert: (%0d == 4)", $dimensions(a));
    $display(":assert: (%0d == 2)", $unpacked_dimensions(a));
    $display(":assert: (%0d == 2)", $left(a));
    $display(":assert: (%0d == 5)", $right(a));
    $display(":assert: (%0d == -1)", $increment(a));
    $display(":assert: (%0d == 1)", $increment(a, 2));
    $display(":assert: (%0d == 8)", $size(a, 3));
    $display(":assert: (%0d == 3)", $high(a, 4));

    dyn = new[4];
    $display(":assert: (%0d == 4)", $size(dyn));
    $display(":assert: (%0d == 3)", $right(dyn));
    $display(":assert: (%0d == 1)", $dimensions(s));

    // A dimension that is out of range gives 'x.
    dim = 5;
    $display(":assert: (%0d == 1)", $isunknown($size(a, dim)));
  end
endmodule

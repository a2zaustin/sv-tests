// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/18.17.7_value_production.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: random_18_17_7_repeated_production_values
:description: the values of a production used more than once in a rule form an array that starts at 1
:tags: 18.17.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int r;

  initial begin
    randsequence (main)
      main : inc(3) inc(4) { r = inc[1] * 10 + inc[2]; };
      int inc(int y) : { return y + 1; };
    endsequence
    $display(":assert: (%0d == 45)", r);
  end
endmodule

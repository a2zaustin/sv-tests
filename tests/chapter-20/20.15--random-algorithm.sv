// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c20_util.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: random_algorithm
:description: $random with a seed follows the standard algorithm and updates the seed
:tags: 20.15
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  integer seed;
  integer r;

  initial begin
    seed = 0;
    r = $random(seed);
    $display(":assert: (%0d == 303379748)", r);
    $display(":assert: (%0d == -1844104698)", seed);
    r = $random(seed);
    $display(":assert: (%0d == -1064739199)", r);
    r = $random(seed);
    $display(":assert: (%0d == -2071669239)", r);
  end
endmodule

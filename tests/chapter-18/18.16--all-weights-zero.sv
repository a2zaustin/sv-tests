// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c18_more.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: random_18_16_all_weights_zero
:description: randcase takes no branch when all weights are zero
:tags: 18.16
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int w = 0;
  int taken, after;

  initial begin
    randcase
      0: taken = 1;
      w: taken = 2;
    endcase
    after = 1;
    $display(":assert: (%0d == 0)", taken);
    $display(":assert: (%0d == 1)", after);
  end
endmodule

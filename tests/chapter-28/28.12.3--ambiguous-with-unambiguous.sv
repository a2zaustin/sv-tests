// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c28_gates.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: ambiguous_with_unambiguous_strength
:description: an L or H output combined with a pull source
:tags: 28.12.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic zero, one, ctl;
  wire w1, w2, w3, w4;

  bufif1 g1 (w1, zero, ctl);
  pullup p1 (w1);
  bufif1 g2 (w2, zero, ctl);
  pulldown p2 (w2);
  bufif1 g3 (w3, one, ctl);
  pulldown p3 (w3);
  bufif1 g4 (w4, one, ctl);
  pullup p4 (w4);

  initial begin
    zero = 0; one = 1; ctl = 1'bx;
    #1;
    // strong 0 or z, with pull 1: from strong 0 to pull 1
    $display(":assert: ('%b' == 'x')", w1);
    $display(":assert: ('%v' == '65X')", w1);
    // strong 0 or z, with pull 0: a known 0 from pull to strong
    $display(":assert: ('%b' == '0')", w2);
    $display(":assert: ('%v' == '650')", w2);
    $display(":assert: ('%b' == 'x')", w3);
    $display(":assert: ('%v' == '56X')", w3);
    $display(":assert: ('%b' == '1')", w4);
    $display(":assert: ('%v' == '651')", w4);
  end
endmodule

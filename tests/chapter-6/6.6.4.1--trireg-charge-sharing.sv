// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/gates/trireg_charge_strength.rs
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: l_trireg_charge_sharing
:description: connected trireg nets take the value of the larger charge, or x when equal
:tags: 6.6.4.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic drive, on;
  trireg (large) a;
  trireg (small) b;
  trireg (medium) c, d;

  bufif1 g1 (a, 1'b1, drive);
  bufif1 g2 (b, 1'b0, drive);
  bufif1 g3 (c, 1'b1, drive);
  bufif1 g4 (d, 1'b0, drive);
  tranif1 t1 (a, b, on);
  tranif1 t2 (c, d, on);

  initial begin
    on = 0; drive = 1;
    #1 drive = 0;
    #1 $display(":assert: ('%b' == '1010')", {a, b, c, d});
    on = 1;
    #1 $display(":assert: ('%b' == '11xx')", {a, b, c, d});
    on = 0;
    #1 $display(":assert: ('%b' == '11xx')", {a, b, c, d});
  end
endmodule

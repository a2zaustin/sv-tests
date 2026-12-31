// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c28_trireg.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: trireg_charge_strength
:description: a trireg holds its value at the declared charge strength, medium by default
:tags: 28.15.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic d, en;
  trireg (small) s;
  trireg m;
  trireg (large) l;

  bufif1 g1 (s, d, en);
  bufif1 g2 (m, d, en);
  bufif1 g3 (l, d, en);

  initial begin
    d = 1; en = 1;
    #1;
    $display(":assert: ('%v %v %v' == 'St1 St1 St1')", s, m, l);
    en = 0;
    #1;
    $display(":assert: ('%v %v %v' == 'Sm1 Me1 La1')", s, m, l);
    d = 0; en = 1;
    #1 en = 0;
    #1;
    $display(":assert: ('%v %v %v' == 'Sm0 Me0 La0')", s, m, l);
  end
endmodule

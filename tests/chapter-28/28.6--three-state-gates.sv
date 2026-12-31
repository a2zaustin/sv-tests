// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c28_gates.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: three_state_gates
:description: truth tables of bufif and notif, with L and H for an unknown control
:tags: 28.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic d, c;
  wire b1, b0, n1, n0;
  string s_b1, s_b0, s_n1, s_n0;

  bufif1 g1 (b1, d, c);
  bufif0 g2 (b0, d, c);
  notif1 g3 (n1, d, c);
  notif0 g4 (n0, d, c);

  logic vals[4] = '{1'b0, 1'b1, 1'bx, 1'bz};

  initial begin
    foreach (vals[i]) foreach (vals[j]) begin
      d = vals[i];
      c = vals[j];
      #1;
      s_b1 = {s_b1, $sformatf("%b", b1)};
      s_b0 = {s_b0, $sformatf("%b", b0)};
      s_n1 = {s_n1, $sformatf("%b", n1)};
      s_n0 = {s_n0, $sformatf("%b", n0)};
    end
    $display(":assert: ('%s' == 'z0xxz1xxzxxxzxxx')", s_b1);
    $display(":assert: ('%s' == '0zxx1zxxxzxxxzxx')", s_b0);
    $display(":assert: ('%s' == 'z1xxz0xxzxxxzxxx')", s_n1);
    $display(":assert: ('%s' == '1zxx0zxxxzxxxzxx')", s_n0);

    // L is 0 or z, H is 1 or z
    d = 0; c = 1'bx;
    #1;
    $display(":assert: ('%v' == 'StL')", b1);
    $display(":assert: ('%v' == 'StH')", n0);
    d = 1;
    #1;
    $display(":assert: ('%v' == 'StH')", b0);
    $display(":assert: ('%v' == 'StL')", n1);
  end
endmodule

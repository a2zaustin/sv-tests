// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c28_mos.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: mos_switches
:description: truth tables of nmos and pmos, which pass a z data value
:tags: 28.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic d, g;
  wire n, p, rn, rp;
  string s_n, s_p, s_rn, s_rp;

  nmos  m1 (n, d, g);
  pmos  m2 (p, d, g);
  rnmos m3 (rn, d, g);
  rpmos m4 (rp, d, g);

  logic vals[4] = '{1'b0, 1'b1, 1'bx, 1'bz};

  initial begin
    foreach (vals[i]) foreach (vals[j]) begin
      d = vals[i];
      g = vals[j];
      #1;
      s_n  = {s_n,  $sformatf("%b", n)};
      s_p  = {s_p,  $sformatf("%b", p)};
      s_rn = {s_rn, $sformatf("%b", rn)};
      s_rp = {s_rp, $sformatf("%b", rp)};
    end
    $display(":assert: ('%s' == 'z0xxz1xxzxxxzzzz')", s_n);
    $display(":assert: ('%s' == '0zxx1zxxxzxxzzzz')", s_p);
    $display(":assert: ('%s' == 'z0xxz1xxzxxxzzzz')", s_rn);
    $display(":assert: ('%s' == '0zxx1zxxxzxxzzzz')", s_rp);
  end
endmodule

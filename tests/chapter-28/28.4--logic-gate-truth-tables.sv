// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c28_gates.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: logic_gate_truth_tables
:description: four-state truth tables of the n-input gates
:tags: 28.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic a, b, c;
  wire w_and, w_nand, w_or, w_nor, w_xor, w_xnor;
  wire w_nand3, w_nor3, w_xnor3;
  string s_and, s_nand, s_or, s_nor, s_xor, s_xnor;
  string s_nand3, s_nor3, s_xnor3;

  and  g1 (w_and, a, b);
  nand g2 (w_nand, a, b);
  or   g3 (w_or, a, b);
  nor  g4 (w_nor, a, b);
  xor  g5 (w_xor, a, b);
  xnor g6 (w_xnor, a, b);
  // the inversion applies once, to the function of all inputs
  nand g7 (w_nand3, a, b, c);
  nor  g8 (w_nor3, a, b, c);
  xnor g9 (w_xnor3, a, b, c);

  logic vals[4] = '{1'b0, 1'b1, 1'bx, 1'bz};

  initial begin
    c = 0;
    foreach (vals[i]) foreach (vals[j]) begin
      a = vals[i];
      b = vals[j];
      #1;
      s_and  = {s_and,  $sformatf("%b", w_and)};
      s_nand = {s_nand, $sformatf("%b", w_nand)};
      s_or   = {s_or,   $sformatf("%b", w_or)};
      s_nor  = {s_nor,  $sformatf("%b", w_nor)};
      s_xor  = {s_xor,  $sformatf("%b", w_xor)};
      s_xnor = {s_xnor, $sformatf("%b", w_xnor)};
    end
    for (int k = 0; k < 8; k++) begin
      {a, b, c} = k[2:0];
      #1;
      s_nand3 = {s_nand3, $sformatf("%b", w_nand3)};
      s_nor3  = {s_nor3,  $sformatf("%b", w_nor3)};
      s_xnor3 = {s_xnor3, $sformatf("%b", w_xnor3)};
    end
    $display(":assert: ('%s' == '000001xx0xxx0xxx')", s_and);
    $display(":assert: ('%s' == '111110xx1xxx1xxx')", s_nand);
    $display(":assert: ('%s' == '01xx1111x1xxx1xx')", s_or);
    $display(":assert: ('%s' == '10xx0000x0xxx0xx')", s_nor);
    $display(":assert: ('%s' == '01xx10xxxxxxxxxx')", s_xor);
    $display(":assert: ('%s' == '10xx01xxxxxxxxxx')", s_xnor);
    $display(":assert: ('%s' == '11111110')", s_nand3);
    $display(":assert: ('%s' == '10000000')", s_nor3);
    $display(":assert: ('%s' == '10010110')", s_xnor3);
  end
endmodule

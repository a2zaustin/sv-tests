// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/803
// Based on https://github.com/aionhw/xezim-core/issues/220


/*
:name: case_property
:description: case property with and without a default item
:tags: 16.12.16
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  bit a = 1, b = 0;
  property p_case(logic [1:0] sel);
    case (sel)
      2'd0: a;
      2'd1, 2'd2: b;
    endcase
  endproperty
  property p_default(logic [1:0] sel);
    case (sel)
      2'd0: a;
      default: b;
    endcase
  endproperty

  int f_case = 0, f_default = 0;
  assert property (@(posedge clk) p_case(cyc[1:0])) else f_case++;
  assert property (@(posedge clk) p_default(cyc[1:0])) else f_default++;

  initial begin
    #78;
    $display(":assert: (%0d == 4)", f_case);
    $display(":assert: (%0d == 6)", f_default);
    $finish;
  end
endmodule

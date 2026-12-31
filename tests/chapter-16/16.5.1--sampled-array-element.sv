// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/415
// Based on https://github.com/aionhw/xezim/issues/1501
// Based on https://github.com/aionhw/xezim/issues/3131


/*
:name: sampled_array_element
:description: a concurrent assertion samples unpacked array elements before the clock edge updates them
:tags: 16.5.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  // tick n writes n + 1 to element n % 2
  logic [7:0] m [2] = '{0, 0};
  always @(posedge clk) m[cyc[0]] = 8'(cyc + 1);

  int f_var = 0, f_const = 0, f_set = 0, f_past = 0, passes = 0;
  // written two ticks ago, and one tick ago
  assert property (@(posedge clk)
      cyc < 2 || m[cyc[0]] == cyc - 1 && m[!cyc[0]] == cyc) passes++; else f_var++;
  // written at the odd ticks only
  assert property (@(posedge clk) m[1] == (cyc & ~1)) else f_const++;
  assert property (@(posedge clk) cyc < 2 || 8'(cyc - 1) inside {m}) else f_set++;
  assert property (@(posedge clk) cyc < 1 || $past(m[1]) == ((cyc - 1) & ~1)) else f_past++;

  initial begin
    #78;
    $display(":assert: (%0d == 8)", passes);
    $display(":assert: (%0d == 0)", f_var);
    $display(":assert: (%0d == 0)", f_const);
    $display(":assert: (%0d == 0)", f_set);
    $display(":assert: (%0d == 0)", f_past);
    $finish;
  end
endmodule

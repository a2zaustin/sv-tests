// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1195
// Based on https://github.com/aionhw/xezim/issues/1378
// Based on https://github.com/aionhw/xezim/issues/1103


/*
:name: dumpvars_arguments
:description: $dumpvars with levels, scopes of other tops, generate blocks and variables
:tags: 21.7
:unsynthesizable: 1
*/
module sub(input logic clk);
  logic [3:0] cnt = 0;

  always @(posedge clk) cnt <= cnt + 1;
endmodule

module other;
  logic clk = 0;

  sub u(.clk(clk));

  initial #5 clk = 1;
endmodule

module top;
  logic clk = 0;

  sub u_a(.clk(clk));

  for (genvar i = 0; i < 2; i++) begin : g
    sub u(.clk(clk));
  end

  initial begin
    $dumpfile("sv_tests_dumpvars_arguments.vcd");
    $dumpvars(1, top, top.u_a);
    $dumpvars(0, g[1].u, other.u);
    $dumpvars(0, u_a.cnt, clk);
    #5 clk = 1;
  end
endmodule

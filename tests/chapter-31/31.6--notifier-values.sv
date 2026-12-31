// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/gates/timing_checks_kinds.rs
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: timing_notifier_values
:description: a violation toggles the notifier, sets an x notifier and leaves z
:tags: 31.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input d, input clk);
  reg n0 = 0;
  reg nx = 1'bx;
  reg nz = 1'bz;
  specify
    $setup(d, posedge clk, 3, n0);
    $setup(d, posedge clk, 3, nx);
    $setup(d, posedge clk, 3, nz);
  endspecify
endmodule

module top;
  logic d = 0, clk = 0;

  cell_t u (d, clk);

  initial begin
    #10 d = 1;
    #1 clk = 1;
    #1;
    $display(":assert: ('%b' == '1')", u.n0);
    $display(":assert: ('%b' in ('0', '1'))", u.nx);
    $display(":assert: ('%b' == 'z')", u.nz);
    #5 clk = 0;
    #10 d = 0;
    #1 clk = 1;
    #1;
    $display(":assert: ('%b' == '0')", u.n0);
    $display(":assert: ('%b' == 'z')", u.nz);
  end
endmodule

// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/119
// Based on https://github.com/aionhw/xezim/issues/1484


/*
:name: nettype_resolved_value
:description: a resolution function computes the net value from all its drivers
:tags: 6.6.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  function automatic real sum (input real driver[]);
    sum = 0.0;
    foreach (driver[i])
      sum += driver[i];
  endfunction

  function automatic logic all_ones (input logic driver[]);
    all_ones = 1'b1;
    foreach (driver[i])
      all_ones &= driver[i];
  endfunction

  nettype real real_net with sum;
  nettype logic and_net with all_ones;

  real a = 1.25;
  real_net n;
  and_net l;

  assign n = a;
  assign n = 2.5;
  assign l = 1'b0;
  assign l = 1'b1;

  if (1) begin : gen
    real_net m;
    assign m = 0.5;
    assign m = 10.0;
  end

  initial begin
    #1;
    $display(":assert: (%f == 3.75)", n);
    $display(":assert: (%f == 10.5)", gen.m);
    $display(":assert: ('%b' == '0')", l);
    a = -1.0;
    #1;
    $display(":assert: (%f == 1.5)", n);
  end
endmodule

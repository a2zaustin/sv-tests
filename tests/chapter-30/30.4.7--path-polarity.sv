// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c30_spec.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: path_polarity
:description: polarity operators of simple and edge-sensitive module paths
:tags: 30.4.7
:unsynthesizable: 1
*/
module top(input [1:0] a, input b, input clk, input rst, input d, output [1:0] y, output z, output reg q);
  assign y = a;
  assign z = ~b & a[0];
  always @(posedge clk or negedge rst)
    if (!rst) q <= 0;
    else q <= d;

  specify
    (a + => y) = 2;
    (b -=> z) = (1, 2);
    (a[0] +*> z) = 1;
    if (rst) (posedge clk => (q +: d)) = (2, 3);
    (negedge rst -*> (q -: 1'b1)) = 4;
    if (!rst) (posedge clk +=> (q : d)) = 3;
  endspecify
endmodule

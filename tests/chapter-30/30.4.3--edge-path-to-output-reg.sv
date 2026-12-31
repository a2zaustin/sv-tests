// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/069
// Based on https://github.com/aionhw/xezim/issues/607


/*
:name: edge_path_to_output_reg
:description: an edge-sensitive path delays an output reg and an output driven by a udp
:tags: 30.4.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
primitive dff_udp (output reg q, input clk, d);
  table
    (01) 0 : ? : 0;
    (01) 1 : ? : 1;
    (?0) ? : ? : -;
    ?    * : ? : -;
  endtable
endprimitive

module ff_reg(input clk, input d, output reg q);
  always @(posedge clk) q <= d;
  specify
    (posedge clk => (q +: d)) = (3, 6);
  endspecify
endmodule

module ff_udp(input clk, input d, output q);
  dff_udp u (q, clk, d);
  specify
    (posedge clk => (q +: d)) = (3, 6);
  endspecify
endmodule

module top;
  logic clk, d;
  wire q1, q2;

  ff_reg u1 (clk, d, q1);
  ff_udp u2 (clk, d, q2);

  initial begin
    clk = 0; d = 0;
    #20 clk = 1;
    #20 $display(":assert: ('%b' == '00')", {q1, q2});
    clk = 0; d = 1;
    #20 clk = 1;
    #2 $display(":assert: ('%b' == '00')", {q1, q2});
    #2 $display(":assert: ('%b' == '11')", {q1, q2});
    #16 clk = 0; d = 0;
    #20 clk = 1;
    #5 $display(":assert: ('%b' == '11')", {q1, q2});
    #2 $display(":assert: ('%b' == '00')", {q1, q2});
  end
endmodule

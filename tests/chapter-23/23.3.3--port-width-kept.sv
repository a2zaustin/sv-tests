// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/572


/*
:name: port_width_kept
:description: an input port keeps its declared width with a narrower connection
:tags: 23.3.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module leaf(d, y);
  input [7:0] d;
  output [7:0] y;
  assign y = d;
endmodule

module sub(input [9:0] a, output int w, output [7:0] y);
  assign w = $bits(a);
  leaf u(a[7:0], y);
endmodule

module top;
  logic [7:0] v;
  int w;
  wire [7:0] y;

  sub u(.a(v), .w(w), .y(y));

  initial begin
    v = 8'hc6;
    #1;
    $display(":assert: (%0d == 10)", w);
    $display(":assert: (('%b' == '0011000110') and ('%h' == 'c6'))", u.a, y);
  end
endmodule

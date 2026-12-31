// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/861


/*
:name: ansi_explicit_port_expression
:description: ansi ports with explicit names and part-select port expressions
:tags: 23.2.2.2
:type: simulation elaboration parsing
*/
module sub(output .lo(r[3:0]), .hi(r[7:4]), input .sel(s));
  logic [7:0] r;
  wire s;

  assign r = s ? 8'ha5 : 8'h3c;
endmodule

module top;
  logic [3:0] a, b;
  logic q;

  sub u(.lo(a), .hi(b), .sel(q));

  initial begin
    q = 1;
    #1 $display(":assert: (('%h' == '5') and ('%h' == 'a'))", a, b);
    q = 0;
    #1 $display(":assert: (('%h' == 'c') and ('%h' == '3'))", a, b);
  end
endmodule

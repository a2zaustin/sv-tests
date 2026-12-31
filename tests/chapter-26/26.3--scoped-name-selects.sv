// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2852
// Based on https://github.com/aionhw/xezim/issues/3072
// Based on https://github.com/aionhw/xezim-core/issues/246


/*
:name: package_scoped_name_selects
:description: element and member selects of package items named with the package scope
:tags: 26.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package p;
  typedef struct packed {
    logic [3:0] lo;
    logic [7:0] f;
  } s_t;
  parameter s_t [1:0] P = {12'h0bb, 12'h0cc};
  parameter logic [3:0][7:0] C = 32'ha1b2c3d4;
  s_t a = 12'h0aa;
  s_t b = 12'h000;
endpackage

module sub;
  for (genvar k = 1; k <= 2; k++) begin : g
    logic [7:0] c;
    assign c = p::C[k];
  end
endmodule

module top;
  p::s_t [1:0] P = {12'h011, 12'h022};
  p::s_t a = 12'h055;
  p::s_t b = 12'h000;

  sub u();

  initial begin
    #1;
    $display(":assert: (('%h' == 'bb') and ('%h' == 'aa'))", p::P[1].f, p::a.f);
    $display(":assert: (('%h' == '11') and ('%h' == '55'))", P[1].f, a.f);
    p::b.f = 8'h10;
    $display(":assert: (('%h' == '010') and ('%h' == '000'))", p::b, b);
    $display(":assert: (('%h' == 'c3') and ('%h' == 'b2'))", u.g[1].c, u.g[2].c);
  end
endmodule

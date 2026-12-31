// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1580
// Based on https://github.com/aionhw/xezim-core/issues/295
// Based on https://github.com/aionhw/xezim-core/issues/318


/*
:name: wildcard_import_over_unit_name
:description: a wildcard import hides a compilation-unit enum member only in the importing module
:tags: 26.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
typedef enum logic [3:0] {SMALL = 0, LARGE = 3} group_e;

package p;
  typedef enum int {OTHER = 1, LARGE = 8} size_e;
endpackage

module importer;
  import p::*;

  class model;
    function int value();
      return LARGE;
    endfunction
  endclass

  model m = new;
endmodule

module plain(input group_e g, output logic hit);
  always_comb
    case (g)
      LARGE: hit = 1'b1;
      default: hit = 1'b0;
    endcase
endmodule

module top;
  group_e g;
  logic hit;

  importer u1();
  plain u2(.g(g), .hit(hit));

  initial begin
    g = group_e'(4'd3);
    #1;
    $display(":assert: ((%0d == 1) and (%0d == 3))", hit, LARGE);
    $display(":assert: ((%0d == 8) and (%0d == 8))", u1.m.value(), p::LARGE);
  end
endmodule

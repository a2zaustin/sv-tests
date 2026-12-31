// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/523
// Based on https://github.com/aionhw/xezim-core/issues/239
// Based on https://github.com/aionhw/xezim/issues/1370


/*
:name: parameter_struct_member_width
:description: a member of a structure parameter used as a width through two levels of instances
:tags: 6.20.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package cfg_pkg;
  typedef struct packed { int unsigned width; int unsigned depth; } cfg_t;
  function automatic cfg_t build (int unsigned w);
    cfg_t c;
    c.width = w;
    c.depth = 4;
    return c;
  endfunction
  parameter cfg_t CFG = build(12);
endpackage

module leaf #(
    parameter cfg_pkg::cfg_t C = '0,
    localparam int unsigned W = C.width
) (output int bits, output logic [15:0] cut);
  logic [W-1:0] data;
  logic [15:0] raw = 16'habcd;
  assign bits = $bits(data);
  assign cut = C.width'(raw);
endmodule

module mid #(parameter cfg_pkg::cfg_t C = '0) (output int bits, output logic [15:0] cut);
  leaf #(.C(C)) u (.bits(bits), .cut(cut));
endmodule

module top;
  int bits;
  logic [15:0] cut;
  mid #(.C(cfg_pkg::CFG)) u (.bits(bits), .cut(cut));

  initial begin
    #1;
    $display(":assert: (%0d == 12)", bits);
    $display(":assert: ('%h' == '0bcd')", cut);
  end
endmodule

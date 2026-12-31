// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/813


/*
:name: structure_pattern_packed_array_member
:description: nested patterns for a member that is a packed array of structures
:tags: 10.9.2
:type: simulation elaboration parsing
*/
module top;
  typedef struct packed { logic v; logic [7:0] a; } ent_t;
  typedef struct packed { ent_t [2:0] m; logic z; } tab_t;
  localparam tab_t P = '{m: '{'{1'b1, 8'd9}, '{1'b0, 8'd0}, '{1'b1, 8'd5}}, z: 1'b1};
  tab_t t;

  initial begin
    t = '{z: 1'b0, m: '{'{v: 1'b0, a: 8'h12}, '{a: 8'h34, v: 1'b1}, 9'h1ff}};
    $display(":assert: ('%h %h %h' == '109 000 105')", P.m[2], P.m[1], P.m[0]);
    $display(":assert: ('%b' == '1')", P.z);
    $display(":assert: ('%h %h %h' == '012 134 1ff')", t.m[2], t.m[1], t.m[0]);
    $display(":assert: ('%b' == '0')", t.z);
  end
endmodule

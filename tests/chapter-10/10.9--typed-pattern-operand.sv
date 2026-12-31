// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/96
// Based on https://github.com/aionhw/xezim/issues/813


/*
:name: typed_assignment_pattern_operand
:description: assignment pattern expression with a package-scoped type as an operand
:tags: 10.9
:type: simulation elaboration parsing
*/
package pkg;
  typedef struct packed { logic [3:0] v; logic f; logic [2:0] n; } hdr_t;
endpackage

module top;
  typedef int pair_t[2];
  pair_t p = '{1, 2};
  logic [15:0] w;

  initial begin
    w = {pkg::hdr_t'{4'h2, 1'b1, 3'd5}, 8'h5a};
    $display(":assert: ('%h' == '2d5a')", w);
    $display(":assert: ('%h' == 'd2')", ~pkg::hdr_t'{v: 4'h2, n: 3'd5, default: 1'b1});
    $display(":assert: (%0d == 1)", p == pair_t'{1, 2});
    $display(":assert: (%0d == 0)", p == pair_t'{2, 1});
  end
endmodule

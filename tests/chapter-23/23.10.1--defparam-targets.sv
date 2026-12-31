// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/483
// Based on https://github.com/aionhw/xezim-core/issues/657


/*
:name: defparam_targets
:description: defparam into generate blocks and over an instance parameter value
:tags: 23.10.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module leaf #(parameter int P = 1, parameter int Q = P + 1);
endmodule

module top;
  typedef struct packed {
    int width;
    int depth;
  } cfg_t;

  localparam cfg_t CFG = '{width: 7, depth: 3};

  for (genvar i = 0; i < 2; i++) begin : g
    leaf u();
  end

  leaf #(.P(20)) v();
  leaf w();

  defparam g[1].u.P = 5;
  defparam v.P = 30;
  defparam w.P = CFG.width;

  initial begin
    $display(":assert: ((%0d == 1) and (%0d == 2))", g[0].u.P, g[0].u.Q);
    $display(":assert: ((%0d == 5) and (%0d == 6))", g[1].u.P, g[1].u.Q);
    $display(":assert: ((%0d == 30) and (%0d == 31))", v.P, v.Q);
    $display(":assert: ((%0d == 7) and (%0d == 8))", w.P, w.Q);
  end
endmodule

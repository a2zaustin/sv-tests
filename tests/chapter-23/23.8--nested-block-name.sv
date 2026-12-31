// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/187


/*
:name: nested_generate_block_name
:description: a hierarchical name starts at the nearest generate block of that name
:tags: 23.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic [7:0] y1, y2, y3;

  if (1) begin : h
    localparam int V = 7;
  end

  if (1) begin : g1
    if (1) begin : h
      localparam int V = 2;
      logic [7:0] s = 8'd9;
    end
    assign y1 = h.V + h.s;
  end

  if (1) begin : g2
    if (1) begin : h
      localparam int V = 5;
    end
    assign y2 = h.V;
  end

  if (1) begin : g3
    assign y3 = h.V;
  end

  initial #1 $display(":assert: ((%0d == 11) and (%0d == 5) and (%0d == 7))", y1, y2, y3);
endmodule

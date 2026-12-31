// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1651


/*
:name: generate_named_block_locals
:description: each loop generate instance has its own variables in a named procedural block
:tags: 27.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int seen [3];

  for (genvar i = 0; i < 3; i++) begin : g
    initial begin : blk
      int k;
      #1 k = 100 + i;
      #1 if (i == 0) k = 999;
      #1 seen[i] = k;
    end
  end

  initial begin
    #4;
    $display(":assert: ((%0d == 999) and (%0d == 101) and (%0d == 102))", seen[0], seen[1], seen[2]);
    $display(":assert: ((%0d == 999) and (%0d == 102))", g[0].blk.k, g[2].blk.k);
  end
endmodule

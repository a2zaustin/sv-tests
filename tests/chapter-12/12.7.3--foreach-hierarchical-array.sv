// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2957


/*
:name: j_foreach_hierarchical_array
:description: foreach over an array of an instance in a generate block
:tags: 12.7.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module leaf #(parameter int K = 2) ();
  int arr [K];

  initial foreach (arr[i]) arr[i] = i + 1;
endmodule

module top;
  localparam int IDX = 1;

  for (genvar g = 0; g < 2; g++) begin : blk
    leaf #(.K(3 * (g + 1))) inst();
  end

  int n, sum;

  initial begin
    #1;
    n = 0;
    sum = 0;
    foreach (blk[IDX].inst.arr[k]) begin
      n++;
      sum += blk[IDX].inst.arr[k];
    end
    $display(":assert: ((%0d, %0d) == (6, 21))", n, sum);
  end
endmodule

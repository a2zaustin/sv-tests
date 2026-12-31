// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/854


/*
:name: ref_array_row
:description: a row of a fixed array of dynamic arrays can be passed by reference and resized
:tags: 13.5.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int rows [2][];

  function automatic void fill(ref int r [], input int n);
    r = new[n];
    foreach (r[i]) r[i] = i + 1;
  endfunction

  initial begin
    fill(rows[1], 3);
    $display(":assert: (%0d == 0)", rows[0].size());
    $display(":assert: (%0d == 3)", rows[1].size());
    $display(":assert: (%0d == 3)", rows[1][2]);
  end
endmodule

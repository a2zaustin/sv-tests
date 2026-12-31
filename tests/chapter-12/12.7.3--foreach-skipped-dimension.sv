// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/536


/*
:name: foreach_skipped_dimension
:description: foreach does not iterate over dimensions without a loop variable
:tags: 12.7.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int a [3][4][2];
  int outer_inner, middle, outer;

  initial begin
    foreach (a[i, , k]) outer_inner++;
    foreach (a[, j]) middle++;
    foreach (a[i]) outer++;
    $display(":assert: (%0d == 6)", outer_inner);
    $display(":assert: (%0d == 4)", middle);
    $display(":assert: (%0d == 3)", outer);
  end
endmodule

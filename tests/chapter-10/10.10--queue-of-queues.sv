// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2763
// Based on https://github.com/aionhw/xezim/issues/2098


/*
:name: unpacked_concat_queue_of_queues
:description: unpacked array concatenation of rows assigned to a queue of queues
:tags: 10.10
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef int row_t[$];
  row_t rows[$];
  row_t r1, r2;

  initial begin
    r1 = {7, 8};
    r2 = {9};
    rows = {r1, r2};
    $display(":assert: (%0d == 2)", rows.size());
    $display(":assert: ([%0d, %0d] == [2, 1])", rows[0].size(), rows[1].size());
    $display(":assert: ([%0d, %0d, %0d] == [7, 8, 9])", rows[0][0], rows[0][1], rows[1][0]);
    rows = {rows, r1};
    $display(":assert: (%0d == 3)", rows.size());
    $display(":assert: ([%0d, %0d, %0d] == [9, 7, 8])", rows[1][0], rows[2][0], rows[2][1]);
  end
endmodule

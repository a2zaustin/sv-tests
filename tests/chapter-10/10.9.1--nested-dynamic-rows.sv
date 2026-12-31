// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1531


/*
:name: array_pattern_nested_dynamic_rows
:description: nested patterns create the rows of dynamic arrays and queues
:tags: 10.9.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef int row_t[$];
  int m[][];
  row_t j[$];

  initial begin
    m = '{'{4, 5}, '{6}};
    $display(":assert: ([%0d, %0d, %0d] == [2, 2, 1])", m.size(), m[0].size(), m[1].size());
    $display(":assert: ([%0d, %0d, %0d] == [4, 5, 6])", m[0][0], m[0][1], m[1][0]);
    j = '{ {7}, row_t'{8, 9, 10}, {11, 12} };
    $display(":assert: ([%0d, %0d, %0d, %0d] == [3, 1, 3, 2])", j.size(), j[0].size(), j[1].size(), j[2].size());
    $display(":assert: ([%0d, %0d, %0d] == [7, 10, 12])", j[0][0], j[1][2], j[2][1]);
  end
endmodule

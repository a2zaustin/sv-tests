// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2005


/*
:name: inc_dec_operand_index_once
:description: index of the operand of an increment operator is evaluated once
:tags: 11.4.2
:type: simulation elaboration parsing
*/
module top;
  int x[4] = '{10, 20, 30, 40};
  int calls = 0;
  int y;

  function automatic int next();
    next = calls;
    calls++;
  endfunction

  initial begin
    y = x[next()]++;
    $display(":assert: ([%0d, %0d, %0d] == [1, 10, 11])", calls, y, x[0]);
    y = --x[next()];
    $display(":assert: ([%0d, %0d, %0d] == [2, 19, 19])", calls, y, x[1]);
    x[next()]++;
    $display(":assert: ([%0d, %0d, %0d] == [3, 31, 40])", calls, x[2], x[3]);
  end
endmodule

// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2615


/*
:name: priority_if_evaluation_order
:description: priority-if evaluates its conditions in order, once, up to the first true one
:tags: 12.4.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int n, a;

  function automatic bit check(bit v);
    n++;
    return v;
  endfunction

  initial begin
    n = 0;
    priority if (check(0)) a = 1;
    else if (check(1)) a = 2;
    else if (check(1)) a = 3;
    $display(":assert: (%0d == 2)", n);
    $display(":assert: (%0d == 2)", a);
  end
endmodule

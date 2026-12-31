// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3223
// Based on https://github.com/aionhw/xezim/issues/2152


/*
:name: array_of_queues_by_value
:description: an array of queues passed by value is copied with all its elements
:tags: 13.5.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int q [2][$];
  int total;

  function automatic int count(int a [2][$]);
    a[0].push_back(9);
    return a[0].size() + a[1].size();
  endfunction

  initial begin
    q[0] = '{1, 2};
    q[1] = '{3};
    total = count(q);
    $display(":assert: (%0d == 4)", total);
    // the caller's queue is not changed
    $display(":assert: (%0d == 2)", q[0].size());
  end
endmodule

// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/349
// Based on https://github.com/aionhw/xezim/issues/355
// Based on https://github.com/aionhw/xezim/issues/1760


/*
:name: static_initializer_once
:description: initializers of static local variables run once, before any procedure starts
:tags: 6.21
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int calls;

  function automatic int start ();
    calls++;
    return 40;
  endfunction

  function automatic int count ();
    static int n = start();
    n++;
    return n;
  endfunction

  function automatic int count_array ();
    static int m [2] = '{5, 6};
    static int q [$];
    m[1]++;
    q.push_back(m[1]);
    return m[1] * 10 + q.size();
  endfunction

  int first, r0, r1, a0, a1;

  initial begin
    first = calls;
    r0 = count();
    r1 = count();
    a0 = count_array();
    a1 = count_array();
    $display(":assert: (%0d == 1)", first);
    $display(":assert: (%0d == 41)", r0);
    $display(":assert: (%0d == 42)", r1);
    $display(":assert: (%0d == 1)", calls);
    $display(":assert: (%0d == 71)", a0);
    $display(":assert: (%0d == 82)", a1);
  end
endmodule

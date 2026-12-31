// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2616


/*
:name: case_pattern_guard_order
:description: a pattern case evaluates no guard after the first matching item
:tags: 12.6.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef union tagged {
    int A;
    int B;
  } u_t;

  u_t v;
  int first, second, taken;

  function automatic bit guard1(int n);
    first++;
    return n == 5;
  endfunction

  function automatic bit guard2(int n);
    second++;
    return n == 5;
  endfunction

  initial begin
    v = tagged A 5;
    case (v) matches
      tagged B .n &&& guard2(n): taken = 1;
      tagged A .n &&& guard1(n): taken = 2;
      tagged A .n &&& guard2(n): taken = 3;
      default: taken = 4;
    endcase
    $display(":assert: (%0d == 1)", first);
    $display(":assert: (%0d == 0)", second);
    $display(":assert: (%0d == 2)", taken);
  end
endmodule

// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2850
// Based on https://github.com/aionhw/xezim/issues/3073


/*
:name: result_variable_use
:description: the result variable starts at the default value of its type and can be read and written by member
:tags: 13.4.1
:type: simulation elaboration parsing
*/
module top;
  typedef int unsigned uint_t;
  typedef struct packed {
    bit [3:0] a;
    bit [3:0] b;
  } pair_t;

  function automatic uint_t fifteen();
    repeat (3) fifteen += 5;
  endfunction

  function automatic pair_t swap(pair_t x);
    swap.a = x.b;
    swap.b = x.a;
  endfunction

  function automatic pair_t double_a(pair_t x);
    double_a = x;
    double_a.a = double_a.a + double_a.a;
  endfunction

  initial begin
    $display(":assert: (%0d == 15)", fifteen());
    $display(":assert: (%0d == 15)", fifteen());
    $display(":assert: ('%h' == '53')", swap(8'h35));
    $display(":assert: ('%h' == '65')", double_a(8'h35));
  end
endmodule

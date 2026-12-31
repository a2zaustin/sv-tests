// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2197
// Based on https://github.com/aionhw/xezim/issues/3002


/*
:name: return_multidimensional_array
:description: functions and methods can return a multidimensional unpacked array
:tags: 13.4.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef int table_t [2][3];

  function automatic table_t make(int base);
    foreach (make[i, j]) make[i][j] = base + i * 10 + j;
  endfunction

  function automatic int last(table_t t);
    return t[1][2];
  endfunction

  class C;
    function table_t get();
      table_t r;
      foreach (r[i, j]) r[i][j] = i * 10 + j;
      return r;
    endfunction
  endclass

  C c = new;
  table_t a, b;

  initial begin
    a = make(100);
    b = c.get();
    $display(":assert: (%0d == 102)", a[0][2]);
    $display(":assert: (%0d == 111)", a[1][1]);
    $display(":assert: (%0d == 12)", b[1][2]);
    $display(":assert: (%0d == 212)", last(make(200)));
  end
endmodule

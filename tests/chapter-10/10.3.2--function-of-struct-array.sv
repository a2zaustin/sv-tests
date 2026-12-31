// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1090


/*
:name: cont_assign_function_of_struct_array
:description: continuous assignment re-evaluated when a member of a function argument changes
:tags: 10.3.2
:type: simulation elaboration parsing
*/
module top;
  typedef struct { int n; logic [7:0] k; } item_t;
  item_t items[3];
  int total;

  function automatic int sum(input item_t v[3]);
    sum = 0;
    foreach (v[i]) sum += v[i].n;
  endfunction

  assign total = sum(items);

  initial begin
    items[0].n = 1;
    items[1].n = 2;
    items[2].n = 4;
    #1 $display(":assert: (%0d == 7)", total);
    items[1].n = 20;
    #1 $display(":assert: (%0d == 25)", total);
  end
endmodule

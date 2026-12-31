// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2633


/*
:name: case_linear_search
:description: the case expression is evaluated once and the search ends at the first matching item
:tags: 12.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int selects, items, taken;

  function automatic int sel(int v);
    selects++;
    return v;
  endfunction

  function automatic int item(int v);
    items++;
    return v;
  endfunction

  initial begin
    case (sel(6))
      item(5): taken = 1;
      item(6): taken = 2;
      item(6): taken = 3;
      item(7): taken = 4;
      default: taken = 5;
    endcase
    $display(":assert: (%0d == 1)", selects);
    $display(":assert: (%0d == 2)", items);
    $display(":assert: (%0d == 2)", taken);
  end
endmodule

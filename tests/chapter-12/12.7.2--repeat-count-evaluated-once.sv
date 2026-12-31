// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1833


/*
:name: repeat_count_evaluated_once
:description: the repeat count is evaluated once, before the loop starts
:tags: 12.7.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int calls, passes, n, shrinking;

  function automatic int count();
    calls++;
    return calls + 2;
  endfunction

  initial begin
    repeat (count()) passes++;
    n = 4;
    repeat (n) begin
      n = 0;
      shrinking++;
    end
    $display(":assert: (%0d == 1)", calls);
    $display(":assert: (%0d == 3)", passes);
    $display(":assert: (%0d == 4)", shrinking);
  end
endmodule

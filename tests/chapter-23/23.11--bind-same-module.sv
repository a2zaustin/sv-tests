// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/452


/*
:name: bind_same_module
:description: bind of a module to single instances of the same module
:tags: 23.11
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module sub;
  int count = 0;
  initial count++;
endmodule

module top;
  sub one ();
  sub arr [4] ();

  initial begin
    #1;
    $display(":assert: (%0d == 1)", one.u_bound.count);
    $display(":assert: (%0d == 1)", arr[1].u_bound.count);
    $finish;
  end
endmodule

// Only the named instances get u_bound, so this does not repeat endlessly.
bind top.one sub u_bound ();
bind top.arr[1] sub u_bound ();

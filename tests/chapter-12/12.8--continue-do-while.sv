// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_do_while_jumps.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: continue_do_while
:description: continue in a do-while loop goes on to evaluate the loop condition
:tags: 12.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int n, tail;

  initial begin
    n = 0;
    tail = 0;
    do begin
      n++;
      if (n < 4) continue;
      tail++;
    end while (n < 6);
    $display(":assert: (%0d == 6)", n);
    $display(":assert: (%0d == 3)", tail);
  end
endmodule

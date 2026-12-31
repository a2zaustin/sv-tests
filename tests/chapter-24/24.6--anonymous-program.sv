// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_program_anonymous.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: anonymous_program
:description: task, function and class declared in an anonymous program
:tags: 24.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
program;
  class counter;
    static int start = 10;
    static int last = 0;
  endclass

  task save(input int i);
    counter::last = i;
  endtask

  function int next(input int i);
    return i + 1;
  endfunction
endprogram

program test;
  initial begin
    save(next(counter::start));
    $display(":assert: (%0d == 11)", counter::last);
  end
endprogram

module top;
  test t();
endmodule

// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from LazyVerilog (https://github.com/lazyverilog/LazyVerilog), tests/test_name_resolution.cpp
// Copyright (c) 2025 LazyVerilog Contributors, MIT license, see tests/LICENSE.lazyverilog


/*
:name: lazy_path_into_subroutine
:description: hierarchical names of static variables and formals inside a task and a function
:tags: 23.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module leaf;
  task bump(input int by);
    static int total = 0;
    total += by;
  endtask

  function int twice(input int arg);
    int loc;
    loc = arg * 2;
    return loc;
  endfunction
endmodule

module top;
  leaf u ();

  initial begin
    int r;
    u.bump(4);
    u.bump(5);
    r = u.twice(6);
    $display(":assert: (%0d == 9)", u.bump.total);
    $display(":assert: (%0d == 12)", u.twice.loc);
    $display(":assert: (%0d == 6)", u.twice.arg);
    $display(":assert: (%0d == 12)", r);
  end
endmodule

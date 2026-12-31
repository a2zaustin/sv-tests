// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from slang (https://github.com/MikePopoloski/slang), tests/unittests/ast/TypeTests.cpp
// Copyright (c) 2015-2026 Michael Popoloski, MIT license, see tests/LICENSE.slang


/*
:name: virtual_interface_clocking
:description: virtual interface with a clocking block
:tags: 25.9.1
:unsynthesizable: 1
*/
interface SyncBus(input logic clk);
  wire a, b, c;
  clocking sb @(posedge clk);
    input a;
    output b;
    inout c;
  endclocking
endinterface

typedef virtual SyncBus VI;

module top;
  logic clk;
  SyncBus b1(clk);
  SyncBus b2(clk);

  task automatic do_it(VI v);
    if (v.sb.a == 1)
      v.sb.b <= 0;
    else
      v.sb.c <= ##1 1;
  endtask

  initial begin
    static VI v[2] = '{ b1, b2 };
    repeat (20)
      do_it(v[$urandom_range(0, 1)]);
  end
endmodule

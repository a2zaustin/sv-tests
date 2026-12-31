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
:name: lazy_local_this
:description: this in an in-line constraint is the randomized object, local::this is the calling object
:tags: 18.7.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  rand int addr;
endclass

class seq;
  int addr = 77;
  function int go(item it);
    return it.randomize() with { this.addr == local::this.addr + 1; };
  endfunction
endclass

module top;
  initial begin
    item it;
    seq s;
    int ok;
    it = new;
    s = new;
    ok = s.go(it);
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 78)", it.addr);
    $display(":assert: (%0d == 77)", s.addr);
  end
endmodule

// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from LazyVerilog (https://github.com/lazyverilog/LazyVerilog), tests/test_rename_complete.cpp
// Copyright (c) 2025 LazyVerilog Contributors, MIT license, see tests/LICENSE.lazyverilog


/*
:name: lazy_inherited_member_hides_package
:description: an inherited method hides the package function of the same name inside the class
:tags: 8.13
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package p;
  function automatic int size();
    return 1;
  endfunction

  class base;
    function int size();
      return 2;
    endfunction
  endclass

  class kid extends base;
    function int inherited();
      return size();
    endfunction
    function int qualified();
      return p::size();
    endfunction
  endclass

  class user;
    function int plain();
      return size();
    endfunction
  endclass
endpackage

module top;
  initial begin
    p::kid k;
    p::user u;
    k = new;
    u = new;
    $display(":assert: (%0d == 2)", k.inherited());
    $display(":assert: (%0d == 1)", k.qualified());
    $display(":assert: (%0d == 1)", u.plain());
  end
endmodule

// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from slang (https://github.com/MikePopoloski/slang), tests/unittests/ast/ExpressionTests.cpp
// Copyright (c) 2015-2026 Michael Popoloski, MIT license, see tests/LICENSE.slang


/*
:name: virtual_interface
:description: virtual interface variables
:tags: 25.9
:unsynthesizable: 1
*/
interface Foo;
  logic i;
  modport m(output i);
endinterface

module top;
  Foo f();
  Foo farray[3]();

  virtual interface Foo a = null;
  virtual Foo.m b;

  function automatic void set(virtual Foo v);
    if (v != null)
      v.i = 1;
  endfunction

  initial begin
    a = f;
    b = f;
    a.i = 1;
    b.i = 0;
    set(a);
    set(farray[1]);
  end
endmodule

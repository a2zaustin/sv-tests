// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/952
// Based on https://github.com/aionhw/xezim/issues/897


/*
:name: upward_function_call
:description: function found in the enclosing module of the instance that calls it
:tags: 23.8.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module child;
  int r;
  initial #1 r = pick(3);
endmodule

module pa;
  function automatic int pick(int x);
    return x + 10;
  endfunction
  child c();
endmodule

module pb;
  function automatic int pick(int x);
    return x + 20;
  endfunction
  child c();
endmodule

module top;
  pa a();
  pb b();

  initial begin
    #2;
    $display(":assert: (%0d == 13)", a.c.r);
    $display(":assert: (%0d == 23)", b.c.r);
  end
endmodule

// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/lazyverilog/LazyVerilog/issues/64
// Based on https://github.com/lazyverilog/LazyVerilog/issues/51


/*
:name: lazy_chained_method_calls
:description: method called on the handle another method returns
:tags: 8.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class adder;
  int sum = 0;
  function adder add(int n);
    sum += n;
    return this;
  endfunction
  function int total();
    return sum;
  endfunction
endclass

module top;
  initial begin
    adder a;
    int t;
    a = new;
    t = a.add(2).add(5).total();
    $display(":assert: (%0d == 7)", t);
  end
endmodule

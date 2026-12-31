// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/842


/*
:name: class_nested_class_out_of_block_method
:description: out-of-block declaration of a nested class method inside the outer class
:tags: 8.24
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class outer;
    int count = 100;

    class inner;
      int count = 1;

      extern function int bump(int step);
    endclass

    function int inner::bump(int step);
      count += step;
      return count;
    endfunction

    extern function int bump(int step);
  endclass

  function int outer::bump(int step);
    count -= step;
    return count;
  endfunction

  outer o;
  outer::inner i;
  int ro, ri;

  initial begin
    o = new;
    i = new;
    ri = i.bump(5);
    ro = o.bump(5);
    $display(":assert: (%0d == 6)", ri);
    $display(":assert: (%0d == 95)", ro);
  end
endmodule

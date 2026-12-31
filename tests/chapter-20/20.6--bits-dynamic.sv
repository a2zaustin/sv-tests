// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/787


/*
:name: bits_dynamic
:description: $bits of dynamically sized variables returns the current size
:tags: 20.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class holder;
  int q[$];

  function int qbits();
    return $bits(q);
  endfunction
endclass

module top;
  int q[$];
  shortint da[];
  string s;
  holder h;

  initial begin
    $display(":assert: (%0d == 0)", $bits(q));
    $display(":assert: (%0d == 0)", $bits(da));
    $display(":assert: (%0d == 0)", $bits(s));

    q = '{1, 2, 3};
    da = new[5];
    s = "hello";
    $display(":assert: (%0d == 96)", $bits(q));
    $display(":assert: (%0d == 80)", $bits(da));
    $display(":assert: (%0d == 40)", $bits(s));

    h = new;
    h.q = '{7, 8};
    $display(":assert: (%0d == 64)", $bits(h.q));
    $display(":assert: (%0d == 64)", h.qbits());
  end
endmodule

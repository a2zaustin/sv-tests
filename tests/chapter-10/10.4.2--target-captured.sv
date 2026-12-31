// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1872
// Based on https://github.com/aionhw/xezim/issues/569


/*
:name: nonblocking_target_captured
:description: nonblocking assignment target is determined when the statement executes
:tags: 10.4.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class box;
    int v = 0;
  endclass

  logic [3:0] a[4] = '{default: 0};
  logic [3:0] b[4] = '{default: 0};
  int i, j;
  box h, first;

  initial begin
    i = 0;
    j = 1;
    {a[i], b[j]} <= 8'hc5;
    i = 2;
    j = 3;

    h = new;
    first = h;
    h.v <= 7;
    h = new;

    #1;
    $display(":assert: ('%h %h' == 'c 0')", a[0], a[2]);
    $display(":assert: ('%h %h' == '5 0')", b[1], b[3]);
    $display(":assert: (%0d == 7)", first.v);
    $display(":assert: (%0d == 0)", h.v);
  end
endmodule

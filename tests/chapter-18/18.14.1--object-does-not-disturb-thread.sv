// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2538
// Based on https://github.com/aionhw/xezim/issues/3193


/*
:name: random_18_14_1_object_does_not_disturb_thread
:description: randomizing an object draws nothing from the generator of the calling thread
:tags: 18.14.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  rand int v;
endclass

module top;
  item o = new;
  process p;
  int unsigned x1, x2, y1, y2;
  int ok;

  initial begin
    p = process::self();
    p.srandom(9);
    x1 = $urandom;
    x2 = $urandom;
    p.srandom(9);
    y1 = $urandom;
    repeat (3) ok += o.randomize();
    y2 = $urandom;
    $display(":assert: (%0d == 3)", ok);
    $display(":assert: (%0d == %0d)", x1, y1);
    $display(":assert: (%0d == %0d)", x2, y2);
  end
endmodule

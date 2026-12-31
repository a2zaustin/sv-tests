// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3106


/*
:name: random_18_5_13_guarded_linked_list
:description: a null guard ends the constraints of a sorted linked list
:tags: 18.5.13
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class node;
  rand bit [1:0] v;
  rand node next;
  constraint sorted { if (next != null) v < next.v; }
endclass

module top;
  node n[4];
  int ok;

  initial begin
    foreach (n[i]) n[i] = new;
    for (int i = 0; i < 3; i++) n[i].next = n[i+1];
    ok = n[0].randomize();
    // four increasing 2-bit values
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 0)", n[0].v);
    $display(":assert: (%0d == 1)", n[1].v);
    $display(":assert: (%0d == 2)", n[2].v);
    $display(":assert: (%0d == 3)", n[3].v);
  end
endmodule

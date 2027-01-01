// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/382


/*
:name: trigger_class_specialization
:description: trigger of a static event wakes only the waiters of the same class specialization
:tags: 15.5.1 8.25
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class events #(int TAG = 0);
  static event first;
endclass

module top;
  int t1 = -1;
  int t2 = -1;
  int t3 = -1;

  initial @(events#(1)::first) t1 = $time;
  initial @(events#(2)::first) t2 = $time;
  initial @(events#(3)::first) t3 = $time;

  initial begin
    #2 -> events#(1)::first;
    #3 ->> events#(2)::first;
    #5;
    $display(":assert: (%0d == 2)", t1);
    $display(":assert: (%0d == 5)", t2);
    $display(":assert: (%0d == -1)", t3);
    $finish;
  end
endmodule

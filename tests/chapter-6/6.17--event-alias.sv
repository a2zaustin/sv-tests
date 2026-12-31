// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2166


/*
:name: event_alias
:description: an event initialized with another event refers to the same object
:tags: 6.17
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  event ack;
  event done = ack;
  event nothing = null;
  int on_ack;
  int on_done;

  always @(ack) on_ack++;
  always @(done) on_done++;

  initial begin
    #1 -> ack;
    #1 -> done;
    #1 -> nothing;
    #1;
    $display(":assert: (%0d == 2)", on_ack);
    $display(":assert: (%0d == 2)", on_done);
    $display(":assert: (%0d == 1)", ack == done);
    $display(":assert: (%0d == 1)", nothing == null);
    $display(":assert: (%0d == 0)", ack == null);
  end
endmodule

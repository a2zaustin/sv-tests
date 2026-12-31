// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2105


/*
:name: random_18_13_4_get_randstate_is_passive
:description: get_randstate() does not disturb the generator and its result replays the same values
:tags: 18.13.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  rand bit [15:0] v;
  constraint c { v dist {[0:9] := 1, [10:65535] :/ 1}; }
endclass

module top;
  item a = new, control = new, replay = new;
  string state;
  int ok, diff_a, diff_replay;

  initial begin
    a.srandom(71);
    control.srandom(71);
    ok += a.randomize();
    ok += control.randomize();
    // from here on, a and control differ only in this call
    state = a.get_randstate();
    replay.set_randstate(state);
    repeat (8) begin
      ok += a.randomize();
      ok += control.randomize();
      ok += replay.randomize();
      if (a.v != control.v) diff_a++;
      if (replay.v != control.v) diff_replay++;
    end
    $display(":assert: (%0d == 26)", ok);
    $display(":assert: (%0d == 0)", diff_a);
    $display(":assert: (%0d == 0)", diff_replay);
  end
endmodule

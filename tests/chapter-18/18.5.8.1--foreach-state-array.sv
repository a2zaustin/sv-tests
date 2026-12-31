// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/689
// Based on https://github.com/aionhw/xezim/issues/691


/*
:name: random_18_5_8_1_foreach_state_array
:description: foreach and size() over a dynamic array of a non-random object use its current elements
:tags: 18.5.8.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class config_t;
  int skip[];
endclass

class item;
  config_t cfg = new;
  rand int v, idx;
  constraint c_v { v inside {[1:4]}; foreach (cfg.skip[i]) v != cfg.skip[i]; }
  constraint c_idx { idx >= 0; idx < cfg.skip.size(); idx > cfg.skip.size() - 2; }
endclass

module top;
  item o = new;
  int ok, v, idx, ok_none;

  initial begin
    o.cfg.skip = '{1, 2, 4};
    ok = o.randomize();
    v = o.v;
    idx = o.idx;
    o.cfg.skip = '{1, 2, 3, 4};
    ok_none = o.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 3)", v);
    $display(":assert: (%0d == 2)", idx);
    $display(":assert: (%0d == 0)", ok_none);
  end
endmodule

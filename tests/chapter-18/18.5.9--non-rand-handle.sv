// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/685


/*
:name: random_18_5_9_non_rand_handle
:description: members reached through a non-random handle are state variables
:tags: 18.5.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class config_t;
  rand int line = 64;
endclass

class packet;
  config_t cfg = new;
  rand int len, size;
  constraint c {
    len inside {1, 2, 4, 8, 16};
    size inside {[0:3]};
    (len << size) == cfg.line;
  }
endclass

module top;
  packet o = new;
  int ok;

  initial begin
    ok = o.randomize() with { size == 3; };
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 8)", o.len);
    $display(":assert: (%0d == 64)", o.cfg.line);
    o.cfg.line = 48;
    ok = o.randomize();
    $display(":assert: (%0d == 0)", ok);
    $display(":assert: (%0d == 48)", o.cfg.line);
  end
endmodule

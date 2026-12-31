// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2899


/*
:name: auto_bins_enum
:description: automatic bins of an enum coverpoint are its named constants, whatever auto_bin_max is
:tags: 19.5.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef enum { RED = 1, GREEN = 2, BLUE = 4, WHITE = 7 } color_t;
  color_t v;
  covergroup cg;
    option.auto_bin_max = 2;
    coverpoint v;
  endgroup
  cg c = new;

  initial begin
    v = RED;
    c.sample();
    $display(":assert: (%0d == 25)", int'(c.get_inst_coverage()));
    v = GREEN;
    c.sample();
    $display(":assert: (%0d == 50)", int'(c.get_inst_coverage()));
    v = BLUE;
    c.sample();
    v = WHITE;
    c.sample();
    $display(":assert: (%0d == 100)", int'(c.get_inst_coverage()));
    $finish;
  end
endmodule

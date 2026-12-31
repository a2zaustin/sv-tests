// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2702


/*
:name: ignore_transition_bins
:description: ignored transitions are removed from the other transition bins
:tags: 19.5.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit [1:0] v;
  covergroup cg;
    // t12 has no transition left and is not a bin
    empty: coverpoint v {
      bins t01 = (0 => 1);
      bins t12 = (1 => 2);
      ignore_bins ig = (1 => 2);
    }
    // only 0 => 2 is left
    rest: coverpoint v {
      bins t = (0, 1 => 2);
      ignore_bins ig = (1 => 2);
    }
  endgroup
  cg c = new;

  initial begin
    v = 0;
    c.sample();
    $display(":assert: (%0d == 0)", int'(c.empty.get_inst_coverage()));
    v = 1;
    c.sample();
    $display(":assert: (%0d == 100)", int'(c.empty.get_inst_coverage()));
    v = 2;
    c.sample();
    $display(":assert: (%0d == 0)", int'(c.rest.get_inst_coverage()));
    v = 0;
    c.sample();
    v = 2;
    c.sample();
    $display(":assert: (%0d == 100)", int'(c.rest.get_inst_coverage()));
    $finish;
  end
endmodule

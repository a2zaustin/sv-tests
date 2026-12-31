// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3014


/*
:name: merge_instances
:description: type coverage with and without merged instances
:tags: 19.11.3 19.7.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int v;
  covergroup cg_merge(int lo, hi);
    type_option.merge_instances = 1;
    coverpoint v { bins b[] = {[lo:hi]}; }
  endgroup
  covergroup cg_average(int lo, hi);
    type_option.merge_instances = 0;
    coverpoint v { bins b[] = {[lo:hi]}; }
  endgroup
  cg_merge m1 = new(0, 1);
  cg_merge m2 = new(1, 2);
  cg_average a1 = new(0, 1);
  cg_average a2 = new(1, 2);

  initial begin
    v = 0;
    m1.sample();
    a1.sample();
    v = 1;
    m1.sample();
    m2.sample();
    a1.sample();
    a2.sample();
    // b[0] and b[1] of b[0], b[1] and b[2]
    $display(":assert: (%0d == 67)", int'(cg_merge::get_coverage()));
    // average of 100 and 50
    $display(":assert: (%0d == 75)", int'(cg_average::get_coverage()));
    $finish;
  end
endmodule

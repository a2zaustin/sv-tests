// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/733
// Based on https://github.com/aionhw/xezim/issues/3016


/*
:name: bins_set_expression
:description: bins given by an array are determined when the covergroup is constructed
:tags: 19.5.1.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int v;
  int a [4] = '{0, 1, 2, 3};
  int q [$] = '{0, 2, 2};
  covergroup cg;
    arr: coverpoint v { bins b[] = a; }
    uniq: coverpoint v { bins b[] = q.unique(); }
  endgroup
  cg c;

  initial begin
    c = new;
    a[3] = 9;
    v = 2;
    c.sample();
    $display(":assert: (%0d == 25)", int'(c.arr.get_inst_coverage()));
    $display(":assert: (%0d == 50)", int'(c.uniq.get_inst_coverage()));
    v = 9;
    c.sample();
    $display(":assert: (%0d == 25)", int'(c.arr.get_inst_coverage()));
    v = 3;
    c.sample();
    $display(":assert: (%0d == 50)", int'(c.arr.get_inst_coverage()));
    $finish;
  end
endmodule

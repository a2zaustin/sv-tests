// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/863


/*
:name: cross_bin_function_coverage
:description: coverage of a cross bin computed by a function
:tags: 19.6.1.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int a, b;
  covergroup cg;
    ca: coverpoint a { bins v[] = {[0:1]}; }
    cb: coverpoint b { bins v[] = {[0:1]}; }
    x: cross ca, cb {
      function CrossQueueType diagonal(int lim);
        for (int i = 0; i < lim; i++) diagonal.push_back('{i, i});
      endfunction
      bins diag = diagonal(2);  // <0,0> and <1,1>, the others get automatic bins
    }
  endgroup
  cg c = new;

  initial begin
    a = 1;
    b = 1;
    c.sample();
    $display(":assert: (%0d == 33)", int'(c.x.get_inst_coverage()));
    a = 0;
    b = 0;
    c.sample();
    $display(":assert: (%0d == 33)", int'(c.x.get_inst_coverage()));
    b = 1;
    c.sample();
    $display(":assert: (%0d == 67)", int'(c.x.get_inst_coverage()));
    a = 1;
    b = 0;
    c.sample();
    $display(":assert: (%0d == 100)", int'(c.x.get_inst_coverage()));
    $finish;
  end
endmodule

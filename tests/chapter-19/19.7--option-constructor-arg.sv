// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1617


/*
:name: option_constructor_arg
:description: covergroup option set from a constructor argument
:tags: 19.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int v;
  covergroup cg(int n);
    option.per_instance = 1;
    option.at_least = n;
    coverpoint v { bins b[] = {0, 1}; }
  endgroup
  cg c1 = new(1);
  cg c2 = new(2);

  initial begin
    $display(":assert: (%0d == 1)", c1.option.at_least);
    $display(":assert: (%0d == 2)", c2.option.at_least);
    c1.sample();
    c2.sample();
    $display(":assert: (%0d == 50)", int'(c1.get_inst_coverage()));
    $display(":assert: (%0d == 0)", int'(c2.get_inst_coverage()));
    c2.sample();
    $display(":assert: (%0d == 50)", int'(c2.get_inst_coverage()));
    $finish;
  end
endmodule

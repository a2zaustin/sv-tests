// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1572


/*
:name: class_super_method_chain
:description: super selects the method of the parent class without dynamic dispatch
:tags: 8.15
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module child(output int trace);
  class base;
    int log;

    virtual task run();
      log = log * 10 + 1;
    endtask
  endclass

  class mid extends base;
    virtual task run();
      super.run();
      log = log * 10 + 2;
    endtask
  endclass

  class leaf extends mid;
    virtual task run();
      super.run();
      log = log * 10 + 3;
    endtask
  endclass

  initial begin
    automatic leaf l = new;
    automatic base b = l;
    b.run();
    trace = l.log;
  end
endmodule

module top;
  int trace;

  child u(.trace(trace));

  initial begin
    #1;
    $display(":assert: (%0d == 123)", trace);
  end
endmodule

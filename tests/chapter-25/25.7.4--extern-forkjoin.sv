// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/518


/*
:name: extern_forkjoin_task
:description: extern forkjoin task defined by several modules
:tags: 25.7.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
interface bus_if;
  int sum = 0;
  extern forkjoin task add();
  modport target(ref sum, export add);
endinterface

module target #(parameter int ID = 0)(bus_if.target t);
  task t.add();
    #ID t.sum += ID;
  endtask
endmodule

module top;
  bus_if b();

  target #(1) u1(b);
  target #(4) u2(b);

  initial begin
    b.add();
    // both definitions have completed
    $display(":assert: ((%0d == 5) and (%0d == 4))", b.sum, $time);
  end
endmodule

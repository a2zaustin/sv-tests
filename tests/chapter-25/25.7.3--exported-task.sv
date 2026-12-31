// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/514
// Based on https://github.com/aionhw/xezim/issues/1237


/*
:name: modport_exported_task
:description: task defined in a module and exported through a modport
:tags: 25.7.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
interface bus_if;
  logic [7:0] r;
  extern task put(input logic [7:0] v);
  modport target(output r, export task put(input logic [7:0] v));
  modport initiator(input r, import task put(input logic [7:0] v));
endinterface

module target(bus_if.target t);
  task t.put(input logic [7:0] v);
    #1 t.r = v + 8'd1;
  endtask
endmodule

module initiator(bus_if.initiator i);
  initial i.put(8'd41);
endmodule

module top;
  bus_if b();

  target u1(b);
  initiator u2(b);

  initial #2 $display(":assert: (%0d == 42)", b.r);
endmodule

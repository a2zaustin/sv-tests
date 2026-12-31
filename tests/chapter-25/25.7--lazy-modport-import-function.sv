// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/lazyverilog/LazyVerilog/issues/107
// Based on https://github.com/lazyverilog/LazyVerilog/issues/91


/*
:name: lazy_modport_import_function
:description: interface function called through a modport that imports it
:tags: 25.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
interface bus_if;
  logic [7:0] base;
  logic gnt;
  function automatic int scaled(input int x);
    return x * 2 + int'(base);
  endfunction
  modport slave(input base, output gnt, import scaled);
endinterface

module target (
  bus_if.slave bus,
  output int   result
);
  assign bus.gnt = 1'b1;
  initial begin
    #1;
    result = bus.scaled(3);
  end
endmodule

module top;
  bus_if bus ();
  int result;
  target u_target (.bus(bus), .result(result));

  initial begin
    bus.base = 8'd1;
    #2;
    $display(":assert: (%0d == 7)", result);
    $display(":assert: (%0d == 1)", bus.gnt);
  end
endmodule

// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/lazyverilog/LazyVerilog/issues/103


/*
:name: lazy_parameterized_virtual_interface_methods
:description: subroutines and signals reached through a handle to a parameterized virtual interface
:tags: 25.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
interface bus_if #(
  parameter int W = 8
);
  logic req;
  logic [W-1:0] addr;
  function automatic void drive(input logic [W-1:0] a);
    req = 1'b1;
    addr = a;
  endfunction
  function automatic logic is_busy();
    return req;
  endfunction
endinterface

class driver;
  virtual bus_if #(.W(12)) vif;
  function void run();
    vif.drive(12'habc);
  endfunction
endclass

module top;
  bus_if #(.W(12)) bus ();

  initial begin
    driver d;
    d = new;
    d.vif = bus;
    d.run();
    $display(":assert: ('%h' == 'abc')", bus.addr);
    $display(":assert: (%0d == 1)", d.vif.is_busy());
  end
endmodule

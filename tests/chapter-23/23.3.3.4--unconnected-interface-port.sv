// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1541


/*
:name: unconnected_interface_port
:description: interface port left out of the connection list
:tags: 23.3.3.4
:should_fail_because: an interface port shall always be connected
*/
interface bus_if;
  logic [7:0] data;
endinterface

module sub(input logic clk, bus_if bus);
endmodule

module top;
  logic clk;

  sub u(.clk(clk));
endmodule

// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_interface_generic.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: generic_interface_port
:description: generic interface ports connected to different interfaces
:tags: 25.3.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
interface ifa;
  int v;
endinterface

interface ifb;
  logic [7:0] k;
endinterface

module sub(interface a, interface b);
  assign b.k = a.v + 2;
endmodule

module top;
  ifa a();
  ifb b();

  sub u(.a(a), .b(b));

  initial begin
    a.v = 7;
    #1 $display(":assert: (%0d == 9)", b.k);
  end
endmodule

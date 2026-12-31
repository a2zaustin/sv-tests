// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_interface_modport_expr.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: modport_expression
:description: modport items with explicit names for part-selects
:tags: 25.5.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
interface bus_if;
  logic [7:0] r;
  logic [3:0] plain;
  modport lo(input .nib(r[3:0]), output .res(plain));
  modport hi(output .nib(r[7:4]), input plain);
endinterface

module mlo(bus_if.lo p);
  assign p.res = p.nib + 4'd1;
endmodule

module mhi(bus_if.hi p);
  assign p.nib = p.plain + 4'd1;
endmodule

module top;
  bus_if b();

  mlo u1(b);
  mhi u2(b);

  assign b.r[3:0] = 4'd5;

  initial begin
    #1;
    $display(":assert: (%0d == 6)", b.plain);
    $display(":assert: ('%h' == '75')", b.r);
  end
endmodule

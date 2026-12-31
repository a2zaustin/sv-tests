// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/54


/*
:name: parameterized_interface
:description: interface instances with different value and type parameters
:tags: 25.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
interface bus_if #(parameter int W = 4, parameter type T = logic [W-1:0]);
  T data;
endinterface

module sub(bus_if b);
  assign b.data = '1;
endmodule

class holder;
  virtual interface bus_if #(.W(12)) vif;
endclass

module top;
  bus_if b1();
  bus_if #(.W(12)) b2();
  bus_if #(.T(byte)) b3();

  sub u1(b1);
  sub u2(b2);
  sub u3(b3);

  holder h;

  initial begin
    #1;
    $display(":assert: ((%0d == 4) and (%0d == 15))", $bits(b1.data), b1.data);
    $display(":assert: ((%0d == 12) and (%0d == 4095))", $bits(b2.data), b2.data);
    $display(":assert: ((%0d == 8) and (%0d == -1))", $bits(b3.data), b3.data);
    h = new;
    h.vif = b2;
    $display(":assert: ((%0d == 12) and (%0d == 4095))", $bits(h.vif.data), h.vif.data);
  end
endmodule

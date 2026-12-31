// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/389
// Based on https://github.com/aionhw/xezim/issues/638
// Based on https://github.com/aionhw/xezim/issues/3225


/*
:name: d_virtual_interface_type_parameter
:description: a virtual interface type bound to a class type parameter, in inherited and static properties
:tags: 25.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
interface bus_if;
  logic clk = 0;
  int id = 0;
endinterface

module top;
  class monitor #(type V = int);
    static V last;
    V vif;
    int seen;

    function new(V v);
      vif = v;
      last = v;
    endfunction

    task sample();
      @(posedge vif.clk);
      seen = vif.id;
    endtask
  endclass

  class sub_monitor #(type W = virtual bus_if) extends monitor #(W);
    function new(W v);
      super.new(v);
    endfunction
  endclass

  bus_if b0();
  bus_if b1();
  sub_monitor #() m;

  initial begin
    m = new(b1);
    m.sample();
  end

  initial begin
    b0.id = 3;
    b1.id = 4;
    #5 b0.clk = 1;
    #5 b1.clk = 1;
    #5;
    $display(":assert: (%0d == 4)", m.seen);
    $display(":assert: (%0d == 1)", monitor #(virtual bus_if)::last == m.vif);
    $display(":assert: (%0d == 4)", monitor #(virtual bus_if)::last.id);
  end
endmodule

// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/285
// Based on https://github.com/aionhw/xezim/issues/3155


/*
:name: virtual_interface_default_null
:description: unassigned virtual interfaces are null, whatever interface instances are named
:tags: 25.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
interface bus_if;
  logic [3:0] data = 4'd9;
endinterface

typedef virtual bus_if vif_t;

class agent;
  virtual bus_if spare;
endclass

module top;
  bus_if spare();
  vif_t v;
  agent a;

  initial begin
    a = new;
    $display(":assert: ((%0d == 1) and (%0d == 1))", v == null, a.spare == null);
    v = spare;
    a.spare = v;
    #1;
    $display(":assert: ((%0d == 0) and (%0d == 9))", v == null, a.spare.data);
    v = null;
    $display(":assert: ((%0d == 1) and (%0d == 0))", v == null, a.spare == null);
  end
endmodule

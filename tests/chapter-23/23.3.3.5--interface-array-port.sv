// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1402


/*
:name: interface_array_port_ranges
:description: interface array port with a different range is matched left index to left index
:tags: 23.3.3.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
interface bus_if;
  int data;
endinterface

module sub(bus_if p[3:2]);
  initial begin
    p[3].data = 33;
    p[2].data = 22;
  end
endmodule

module top;
  bus_if a[0:1]();

  sub u(.p(a));

  initial #1 $display(":assert: ((%0d == 33) and (%0d == 22))", a[0].data, a[1].data);
endmodule

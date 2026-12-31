// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1759


/*
:name: modport_hidden_member
:description: access to a signal that the modport does not list
:tags: 25.5
:should_fail_because: the signal is not listed in the modport of the port
*/
interface bus_if;
  logic hidden;
  logic [7:0] data;
  modport mp(input data);
endinterface

module sub(bus_if.mp b, output logic x);
  assign x = b.hidden;
endmodule

module top(output logic x);
  bus_if b();
  sub u(.b(b), .x(x));
endmodule

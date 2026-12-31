// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1280


/*
:name: variable_to_nettype_port
:description: a variable connected to an input port of a user-defined nettype is a driver of the port net
:tags: 23.3.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package p;
  function automatic real biased(input real driver[]);
    biased = 10.0;
    foreach (driver[i])
      biased += driver[i];
  endfunction

  nettype real biased_net with biased;
endpackage

module sink import p::*; (input biased_net x, output real y);
  assign y = x;
endmodule

module top;
  real v, y;

  sink u(.x(v), .y(y));

  initial begin
    v = 1.25;
    #1 $display(":assert: ((%f == 1.25) and (%f == 11.25))", v, y);
    v = 2.0;
    #1 $display(":assert: ((%f == 2.0) and (%f == 12.0))", v, y);
  end
endmodule
